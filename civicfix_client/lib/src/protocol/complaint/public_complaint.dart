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

abstract class PublicComplaint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PublicComplaint._({
    required this.complaintId,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.location,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PublicComplaint({
    required int complaintId,
    required String title,
    required String description,
    required String category,
    required String priority,
    required String status,
    required String location,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PublicComplaintImpl;

  factory PublicComplaint.fromJson(Map<String, dynamic> jsonSerialization) {
    return PublicComplaint(
      complaintId: jsonSerialization['complaintId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: jsonSerialization['category'] as String,
      priority: jsonSerialization['priority'] as String,
      status: jsonSerialization['status'] as String,
      location: jsonSerialization['location'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  int complaintId;

  String title;

  String description;

  String category;

  String priority;

  String status;

  String location;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [PublicComplaint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PublicComplaint copyWith({
    int? complaintId,
    String? title,
    String? description,
    String? category,
    String? priority,
    String? status,
    String? location,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PublicComplaint',
      'complaintId': complaintId,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'status': status,
      'location': location,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PublicComplaint',
      'complaintId': complaintId,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'status': status,
      'location': location,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PublicComplaintImpl extends PublicComplaint {
  _PublicComplaintImpl({
    required int complaintId,
    required String title,
    required String description,
    required String category,
    required String priority,
    required String status,
    required String location,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         complaintId: complaintId,
         title: title,
         description: description,
         category: category,
         priority: priority,
         status: status,
         location: location,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PublicComplaint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PublicComplaint copyWith({
    int? complaintId,
    String? title,
    String? description,
    String? category,
    String? priority,
    String? status,
    String? location,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PublicComplaint(
      complaintId: complaintId ?? this.complaintId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
