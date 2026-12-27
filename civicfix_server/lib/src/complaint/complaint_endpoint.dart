import 'package:serverpod/serverpod.dart';
import 'package:civicfix_server/src/generated/protocol.dart';

import '../auth/civicfix_scopes.dart';

/// Server-side complaint workflow.
class ComplaintEndpoint extends Endpoint {
  static const _allowedStatuses = {'Open', 'In Progress', 'Resolved'};
  static const _allowedPriorities = {'Low', 'Medium', 'High'};

  void _requireCitizen(Session session) {
    if (session.authenticated == null) {
      throw NotAuthorizedException(
        reason: AuthenticationFailureReason.unauthenticated,
        message: 'Please sign in before submitting a complaint.',
      );
    }
  }

  void _requireAdmin(Session session) {
    if (session.authenticated == null) {
      throw NotAuthorizedException(
        reason: AuthenticationFailureReason.unauthenticated,
      );
    }

    if (!session.authenticated!.scopes.contains(CivicFixScope.admin)) {
      throw NotAuthorizedException(
        reason: AuthenticationFailureReason.insufficientAccess,
        message: 'Administrator permission is required.',
      );
    }
  }

  PublicComplaint _toPublicComplaint(Complaint complaint) {
    return PublicComplaint(
      complaintId: complaint.id!,
      title: complaint.title,
      description: complaint.description,
      category: complaint.category,
      priority: complaint.priority,
      status: complaint.status,
      location: complaint.location,
      createdAt: complaint.createdAt,
      updatedAt: complaint.updatedAt,
    );
  }

  Future<PublicComplaint> createComplaint(
    Session session, {
    required String title,
    required String description,
    required String location,
    required String reporterName,
  }) async {
    _requireCitizen(session);

    final cleanTitle = title.trim();
    final cleanDescription = description.trim();
    final cleanLocation = location.trim();
    final cleanReporter = reporterName.trim();

    if (cleanTitle.length < 5 || cleanTitle.length > 100) {
      throw ArgumentError('Title must be between 5 and 100 characters.');
    }
    if (cleanDescription.length < 15 || cleanDescription.length > 1500) {
      throw ArgumentError(
        'Description must be between 15 and 1500 characters.',
      );
    }
    if (cleanLocation.isEmpty || cleanLocation.length > 160) {
      throw ArgumentError('Enter a valid location (max 160 characters).');
    }
    if (cleanReporter.isEmpty || cleanReporter.length > 60) {
      throw ArgumentError('Enter a reporter name (max 60 characters).');
    }

    final category = _categorize('$cleanTitle $cleanDescription');
    final priority = _scorePriority(
      category: category,
      text: '$cleanTitle $cleanDescription',
    );
    final now = DateTime.now().toUtc();
    final duplicateKey = _normalize('$cleanTitle $cleanLocation');

    final recent = await Complaint.db.find(
      session,
      where: (t) =>
          t.duplicateKey.equals(duplicateKey) &
          (t.createdAt > now.subtract(const Duration(hours: 24))),
      limit: 1,
    );

    if (recent.isNotEmpty) {
      throw DuplicateComplaintException(
        message:
            'A similar complaint was submitted recently. Please check the existing report.',
      );
    }

    final complaint = Complaint(
      title: cleanTitle,
      description: cleanDescription,
      category: category,
      priority: priority,
      status: 'Open',
      location: cleanLocation,
      reporterName: cleanReporter,
      reporterUserId: session.authenticated!.userIdentifier,
      createdAt: now,
      updatedAt: now,
      duplicateKey: duplicateKey,
    );

    final saved = await Complaint.db.insertRow(session, complaint);
    return _toPublicComplaint(saved);
  }

  Future<List<PublicComplaint>> listComplaints(
    Session session, {
    String? status,
    String? category,
  }) async {
    final complaints = await Complaint.db.find(
      session,
      where: (t) {
        var condition = t.id.notEquals(0);
        if (status != null && status.trim().isNotEmpty) {
          condition = condition & t.status.equals(status.trim());
        }
        if (category != null && category.trim().isNotEmpty) {
          condition = condition & t.category.equals(category.trim());
        }
        return condition;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: 100,
    );

    return complaints.map(_toPublicComplaint).toList();
  }

  Future<PublicComplaint> updateStatus(
    Session session, {
    required int complaintId,
    required String status,
  }) async {
    _requireAdmin(session);

    if (!_allowedStatuses.contains(status)) {
      throw ArgumentError('Status must be Open, In Progress, or Resolved.');
    }

    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw StateError('Complaint not found.');
    }

    final updated = complaint.copyWith(
      status: status,
      updatedAt: DateTime.now().toUtc(),
    );

    final saved = await Complaint.db.updateRow(session, updated);
    return _toPublicComplaint(saved);
  }

  Future<PublicComplaint> updatePriority(
    Session session, {
    required int complaintId,
    required String priority,
  }) async {
    _requireAdmin(session);

    if (!_allowedPriorities.contains(priority)) {
      throw ArgumentError('Priority must be Low, Medium, or High.');
    }

    final complaint = await Complaint.db.findById(session, complaintId);
    if (complaint == null) {
      throw StateError('Complaint not found.');
    }

    final updated = complaint.copyWith(
      priority: priority,
      updatedAt: DateTime.now().toUtc(),
    );

    final saved = await Complaint.db.updateRow(session, updated);
    return _toPublicComplaint(saved);
  }

  Future<Map<String, int>> dashboardStats(Session session) async {
    final all = await Complaint.db.find(session, limit: 500);
    return {
      'total': all.length,
      'open': all.where((c) => c.status == 'Open').length,
      'inProgress': all.where((c) => c.status == 'In Progress').length,
      'resolved': all.where((c) => c.status == 'Resolved').length,
      'highPriority': all.where((c) => c.priority == 'High').length,
    };
  }

  String _categorize(String text) {
    final value = text.toLowerCase();
    if (_hasAny(value, ['garbage', 'waste', 'dump', 'smell', 'rubbish'])) {
      return 'Sanitation';
    }
    if (_hasAny(value, [
      'pothole',
      'road',
      'footpath',
      'sidewalk',
      'manhole',
    ])) {
      return 'Roads';
    }
    if (_hasAny(value, ['streetlight', 'light', 'lamp', 'dark'])) {
      return 'Streetlight';
    }
    if (_hasAny(value, ['water', 'leak', 'drain', 'sewage', 'pipe'])) {
      return 'Water & Drainage';
    }
    if (_hasAny(value, ['electric', 'wire', 'power', 'transformer'])) {
      return 'Electrical';
    }
    return 'Other';
  }

  String _scorePriority({required String category, required String text}) {
    final value = text.toLowerCase();
    const urgent = [
      'accident',
      'injury',
      'fire',
      'open manhole',
      'live wire',
      'electric shock',
      'flood',
      'collapsed',
      'dangerous',
    ];
    const elevated = [
      'overflow',
      'blocked',
      'broken',
      'severe',
      'no water',
      'sparking',
      'school',
      'hospital',
    ];

    if (_hasAny(value, urgent)) return 'High';
    if (_hasAny(value, elevated)) return 'Medium';
    if (category == 'Electrical' || category == 'Water & Drainage') {
      return 'Medium';
    }
    return 'Low';
  }

  bool _hasAny(String value, List<String> words) =>
      words.any((word) => value.contains(word));

  String _normalize(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9 ]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
