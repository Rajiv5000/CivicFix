/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Complaint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Complaint._({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.location,
    required this.reporterName,
    this.reporterUserId,
    required this.createdAt,
    required this.updatedAt,
    required this.duplicateKey,
  });

  factory Complaint({
    int? id,
    required String title,
    required String description,
    required String category,
    required String priority,
    required String status,
    required String location,
    required String reporterName,
    String? reporterUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String duplicateKey,
  }) = _ComplaintImpl;

  factory Complaint.fromJson(Map<String, dynamic> jsonSerialization) {
    return Complaint(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      priority: jsonSerialization['priority'] as String,
      status: jsonSerialization['status'] as String,
      location: jsonSerialization['location'] as String,
      reporterName: jsonSerialization['reporterName'] as String,
      reporterUserId: jsonSerialization['reporterUserId'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
      duplicateKey: jsonSerialization['duplicateKey'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String description;

  String category;

  String priority;

  String status;

  String location;

  String reporterName;

  String? reporterUserId;

  DateTime createdAt;

  DateTime updatedAt;

  String duplicateKey;

  /// Returns a shallow copy of this [Complaint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Complaint copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    String? priority,
    String? status,
    String? location,
    String? reporterName,
    String? reporterUserId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? duplicateKey,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Complaint',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'status': status,
      'location': location,
      'reporterName': reporterName,
      if (reporterUserId != null) 'reporterUserId': reporterUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'duplicateKey': duplicateKey,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Complaint',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'status': status,
      'location': location,
      'reporterName': reporterName,
      if (reporterUserId != null) 'reporterUserId': reporterUserId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      'duplicateKey': duplicateKey,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComplaintImpl extends Complaint {
  _ComplaintImpl({
    int? id,
    required String title,
    required String description,
    required String category,
    required String priority,
    required String status,
    required String location,
    required String reporterName,
    String? reporterUserId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String duplicateKey,
  }) : super._(
         id: id,
         title: title,
         description: description,
         category: category,
         priority: priority,
         status: status,
         location: location,
         reporterName: reporterName,
         reporterUserId: reporterUserId,
         createdAt: createdAt,
         updatedAt: updatedAt,
         duplicateKey: duplicateKey,
       );

  /// Returns a shallow copy of this [Complaint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Complaint copyWith({
    Object? id = _Undefined,
    String? title,
    String? description,
    String? category,
    String? priority,
    String? status,
    String? location,
    String? reporterName,
    Object? reporterUserId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? duplicateKey,
  }) {
    return Complaint(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      location: location ?? this.location,
      reporterName: reporterName ?? this.reporterName,
      reporterUserId: reporterUserId is String?
          ? reporterUserId
          : this.reporterUserId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      duplicateKey: duplicateKey ?? this.duplicateKey,
    );
  }
}
