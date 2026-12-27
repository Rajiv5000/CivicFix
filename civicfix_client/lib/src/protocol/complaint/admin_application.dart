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

abstract class AdminApplication
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminApplication._({
    this.id,
    required this.fullName,
    required this.email,
    this.phone,
    required this.reason,
    required this.status,
    required this.createdAt,
    this.reviewedAt,
    this.reviewedBy,
  });

  factory AdminApplication({
    int? id,
    required String fullName,
    required String email,
    String? phone,
    required String reason,
    required String status,
    required DateTime createdAt,
    DateTime? reviewedAt,
    String? reviewedBy,
  }) = _AdminApplicationImpl;

  factory AdminApplication.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminApplication(
      id: jsonSerialization['id'] as int?,
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String?,
      reason: jsonSerialization['reason'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reviewedAt'],
            ),
      reviewedBy: jsonSerialization['reviewedBy'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String fullName;

  String email;

  String? phone;

  String reason;

  String status;

  DateTime createdAt;

  DateTime? reviewedAt;

  String? reviewedBy;

  /// Returns a shallow copy of this [AdminApplication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminApplication copyWith({
    int? id,
    String? fullName,
    String? email,
    String? phone,
    String? reason,
    String? status,
    DateTime? createdAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
    String? reviewedBy,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminApplication',
      if (id != null) 'id': id,
      'fullName': fullName,
      'email': email,
      if (phone != null) 'phone': phone,
      'reason': reason,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      if (reviewedBy != null) 'reviewedBy': reviewedBy,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminApplication',
      if (id != null) 'id': id,
      'fullName': fullName,
      'email': email,
      if (phone != null) 'phone': phone,
      'reason': reason,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      if (reviewedBy != null) 'reviewedBy': reviewedBy,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminApplicationImpl extends AdminApplication {
  _AdminApplicationImpl({
    int? id,
    required String fullName,
    required String email,
    String? phone,
    required String reason,
    required String status,
    required DateTime createdAt,
    DateTime? reviewedAt,
    String? reviewedBy,
  }) : super._(
         id: id,
         fullName: fullName,
         email: email,
         phone: phone,
         reason: reason,
         status: status,
         createdAt: createdAt,
         reviewedAt: reviewedAt,
         reviewedBy: reviewedBy,
       );

  /// Returns a shallow copy of this [AdminApplication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminApplication copyWith({
    Object? id = _Undefined,
    String? fullName,
    String? email,
    Object? phone = _Undefined,
    String? reason,
    String? status,
    DateTime? createdAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
    Object? reviewedBy = _Undefined,
  }) {
    return AdminApplication(
      id: id is int? ? id : this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone is String? ? phone : this.phone,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      reviewedAt: reviewedAt is _isc.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
      reviewedBy: reviewedBy is String? ? reviewedBy : this.reviewedBy,
    );
  }
}
