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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class AdminApplication
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['reviewedAt']),
      reviewedBy: jsonSerialization['reviewedBy'] as String?,
    );
  }

  static final t = AdminApplicationTable();

  static const db = AdminApplicationRepository._();

  @override
  int? id;

  String fullName;

  String email;

  String? phone;

  String reason;

  String status;

  DateTime createdAt;

  DateTime? reviewedAt;

  String? reviewedBy;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AdminApplication]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AdminApplication copyWith({
    int? id,
    String? fullName,
    String? email,
    String? phone,
    String? reason,
    String? status,
    DateTime? createdAt,
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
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

  static AdminApplicationInclude include() {
    return AdminApplicationInclude._();
  }

  static AdminApplicationIncludeList includeList({
    _is.WhereExpressionBuilder<AdminApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminApplicationTable>? orderBy,
    _is.OrderByListBuilder<AdminApplicationTable>? orderByList,
    AdminApplicationInclude? include,
  }) {
    return AdminApplicationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminApplication.t),
      orderByList: orderByList?.call(AdminApplication.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  AdminApplication copyWith({
    Object? id = _Undefined,
    String? fullName,
    String? email,
    Object? phone = _Undefined,
    String? reason,
    String? status,
    DateTime? createdAt,
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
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
      reviewedAt: reviewedAt is _is.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
      reviewedBy: reviewedBy is String? ? reviewedBy : this.reviewedBy,
    );
  }
}

class AdminApplicationUpdateTable
    extends _is.UpdateTable<AdminApplicationTable> {
  AdminApplicationUpdateTable(super.table);

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> email(String value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> phone(String? value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> reviewedAt(DateTime? value) =>
      _is.ColumnValue(
        table.reviewedAt,
        value,
      );

  _is.ColumnValue<String, String> reviewedBy(String? value) => _is.ColumnValue(
    table.reviewedBy,
    value,
  );
}

class AdminApplicationTable extends _is.Table<int?> {
  AdminApplicationTable({super.tableRelation})
    : super(tableName: 'civic_admin_applications') {
    updateTable = AdminApplicationUpdateTable(this);
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    reviewedAt = _is.ColumnDateTime(
      'reviewedAt',
      this,
    );
    reviewedBy = _is.ColumnString(
      'reviewedBy',
      this,
    );
  }

  late final AdminApplicationUpdateTable updateTable;

  late final _is.ColumnString fullName;

  late final _is.ColumnString email;

  late final _is.ColumnString phone;

  late final _is.ColumnString reason;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime reviewedAt;

  late final _is.ColumnString reviewedBy;

  @override
  List<_is.Column> get columns => [
    id,
    fullName,
    email,
    phone,
    reason,
    status,
    createdAt,
    reviewedAt,
    reviewedBy,
  ];
}

class AdminApplicationInclude extends _is.IncludeObject {
  AdminApplicationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AdminApplication.t;
}

class AdminApplicationIncludeList extends _is.IncludeList {
  AdminApplicationIncludeList._({
    _is.WhereExpressionBuilder<AdminApplicationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AdminApplication.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AdminApplication.t;
}

class AdminApplicationRepository {
  const AdminApplicationRepository._();

  /// Returns a list of [AdminApplication]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<AdminApplication>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminApplicationTable>? orderBy,
    _is.OrderByListBuilder<AdminApplicationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AdminApplication>(
      where: where?.call(AdminApplication.t),
      orderBy: orderBy?.call(AdminApplication.t),
      orderByList: orderByList?.call(AdminApplication.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AdminApplication]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `AdminApplication.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<AdminApplication>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminApplicationTable>? orderBy,
    _is.OrderByListBuilder<AdminApplicationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AdminApplication>(
      where: where?.call(AdminApplication.t),
      orderBy: orderBy?.call(AdminApplication.t),
      orderByList: orderByList?.call(AdminApplication.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AdminApplication] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<AdminApplication?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminApplicationTable>? where,
    int? offset,
    _is.OrderByBuilder<AdminApplicationTable>? orderBy,
    _is.OrderByListBuilder<AdminApplicationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AdminApplication>(
      where: where?.call(AdminApplication.t),
      orderBy: orderBy?.call(AdminApplication.t),
      orderByList: orderByList?.call(AdminApplication.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AdminApplication] by its [id] or null if no such row exists.
  Future<AdminApplication?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AdminApplication>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AdminApplication]s in the list and returns the inserted rows.
  ///
  /// The returned [AdminApplication]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminApplication>> insert(
    _is.DatabaseSession session,
    List<AdminApplication> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AdminApplication>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AdminApplication] and returns the inserted row.
  ///
  /// The returned [AdminApplication] will have its `id` field set.
  Future<AdminApplication> insertRow(
    _is.DatabaseSession session,
    AdminApplication row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AdminApplication>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AdminApplication]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [AdminApplication]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminApplication>> upsert(
    _is.DatabaseSession session,
    List<AdminApplication> rows, {
    required _is.ColumnSelections<AdminApplicationTable> conflictColumns,
    _is.ColumnSelections<AdminApplicationTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminApplicationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AdminApplication>(
      rows,
      conflictColumns: conflictColumns(AdminApplication.t),
      updateColumns: updateColumns?.call(AdminApplication.t),
      updateWhere: updateWhere?.call(AdminApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AdminApplication] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [AdminApplication] will have its `id` field set.
  Future<AdminApplication?> upsertRow(
    _is.DatabaseSession session,
    AdminApplication row, {
    required _is.ColumnSelections<AdminApplicationTable> conflictColumns,
    _is.ColumnSelections<AdminApplicationTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminApplicationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AdminApplication>(
      row,
      conflictColumns: conflictColumns(AdminApplication.t),
      updateColumns: updateColumns?.call(AdminApplication.t),
      updateWhere: updateWhere?.call(AdminApplication.t),
      transaction: transaction,
    );
  }

  /// Updates all [AdminApplication]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminApplication>> update(
    _is.DatabaseSession session,
    List<AdminApplication> rows, {
    _is.ColumnSelections<AdminApplicationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AdminApplication>(
      rows,
      columns: columns?.call(AdminApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AdminApplication]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AdminApplication> updateRow(
    _is.DatabaseSession session,
    AdminApplication row, {
    _is.ColumnSelections<AdminApplicationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AdminApplication>(
      row,
      columns: columns?.call(AdminApplication.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AdminApplication] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AdminApplication?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AdminApplicationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AdminApplication>(
      id,
      columnValues: columnValues(AdminApplication.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AdminApplication]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminApplication>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AdminApplicationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AdminApplicationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminApplicationTable>? orderBy,
    _is.OrderByListBuilder<AdminApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AdminApplication>(
      columnValues: columnValues(AdminApplication.t.updateTable),
      where: where(AdminApplication.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminApplication.t),
      orderByList: orderByList?.call(AdminApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AdminApplication]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminApplication>> delete(
    _is.DatabaseSession session,
    List<AdminApplication> rows, {
    _is.OrderByBuilder<AdminApplicationTable>? orderBy,
    _is.OrderByListBuilder<AdminApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AdminApplication>(
      rows,
      orderBy: orderBy?.call(AdminApplication.t),
      orderByList: orderByList?.call(AdminApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AdminApplication].
  Future<AdminApplication> deleteRow(
    _is.DatabaseSession session,
    AdminApplication row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AdminApplication>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminApplication>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminApplicationTable> where,
    _is.OrderByBuilder<AdminApplicationTable>? orderBy,
    _is.OrderByListBuilder<AdminApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AdminApplication>(
      where: where(AdminApplication.t),
      orderBy: orderBy?.call(AdminApplication.t),
      orderByList: orderByList?.call(AdminApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminApplicationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AdminApplication>(
      where: where?.call(AdminApplication.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AdminApplication] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminApplicationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AdminApplication>(
      where: where(AdminApplication.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
