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

/// A job application the student is tracking, stored in PostgreSQL.
abstract class JobApplication
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  JobApplication._({
    this.id,
    required this.company,
    required this.role,
    required this.status,
    this.link,
    this.notes,
    required this.createdAt,
  });

  factory JobApplication({
    int? id,
    required String company,
    required String role,
    required String status,
    String? link,
    String? notes,
    required DateTime createdAt,
  }) = _JobApplicationImpl;

  factory JobApplication.fromJson(Map<String, dynamic> jsonSerialization) {
    return JobApplication(
      id: jsonSerialization['id'] as int?,
      company: jsonSerialization['company'] as String,
      role: jsonSerialization['role'] as String,
      status: jsonSerialization['status'] as String,
      link: jsonSerialization['link'] as String?,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = JobApplicationTable();

  static const db = JobApplicationRepository._();

  @override
  int? id;

  /// Company name.
  String company;

  /// Role applied for.
  String role;

  /// Status: Applied, Interview, Offer, Rejected or Saved.
  String status;

  /// Optional link to the job posting.
  String? link;

  /// Optional personal notes.
  String? notes;

  /// When the application was added.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [JobApplication]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  JobApplication copyWith({
    int? id,
    String? company,
    String? role,
    String? status,
    String? link,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JobApplication',
      if (id != null) 'id': id,
      'company': company,
      'role': role,
      'status': status,
      if (link != null) 'link': link,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JobApplication',
      if (id != null) 'id': id,
      'company': company,
      'role': role,
      'status': status,
      if (link != null) 'link': link,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static JobApplicationInclude include() {
    return JobApplicationInclude._();
  }

  static JobApplicationIncludeList includeList({
    _is.WhereExpressionBuilder<JobApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobApplicationTable>? orderBy,
    _is.OrderByListBuilder<JobApplicationTable>? orderByList,
    JobApplicationInclude? include,
  }) {
    return JobApplicationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JobApplication.t),
      orderByList: orderByList?.call(JobApplication.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JobApplicationImpl extends JobApplication {
  _JobApplicationImpl({
    int? id,
    required String company,
    required String role,
    required String status,
    String? link,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         company: company,
         role: role,
         status: status,
         link: link,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [JobApplication]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  JobApplication copyWith({
    Object? id = _Undefined,
    String? company,
    String? role,
    String? status,
    Object? link = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return JobApplication(
      id: id is int? ? id : this.id,
      company: company ?? this.company,
      role: role ?? this.role,
      status: status ?? this.status,
      link: link is String? ? link : this.link,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class JobApplicationUpdateTable extends _is.UpdateTable<JobApplicationTable> {
  JobApplicationUpdateTable(super.table);

  _is.ColumnValue<String, String> company(String value) => _is.ColumnValue(
    table.company,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> link(String? value) => _is.ColumnValue(
    table.link,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class JobApplicationTable extends _is.Table<int?> {
  JobApplicationTable({super.tableRelation})
    : super(tableName: 'job_application') {
    updateTable = JobApplicationUpdateTable(this);
    company = _is.ColumnString(
      'company',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    link = _is.ColumnString(
      'link',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final JobApplicationUpdateTable updateTable;

  /// Company name.
  late final _is.ColumnString company;

  /// Role applied for.
  late final _is.ColumnString role;

  /// Status: Applied, Interview, Offer, Rejected or Saved.
  late final _is.ColumnString status;

  /// Optional link to the job posting.
  late final _is.ColumnString link;

  /// Optional personal notes.
  late final _is.ColumnString notes;

  /// When the application was added.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    company,
    role,
    status,
    link,
    notes,
    createdAt,
  ];
}

class JobApplicationInclude extends _is.IncludeObject {
  JobApplicationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => JobApplication.t;
}

class JobApplicationIncludeList extends _is.IncludeList {
  JobApplicationIncludeList._({
    _is.WhereExpressionBuilder<JobApplicationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(JobApplication.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => JobApplication.t;
}

class JobApplicationRepository {
  const JobApplicationRepository._();

  /// Returns a list of [JobApplication]s matching the given query parameters.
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
  Future<List<JobApplication>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobApplicationTable>? orderBy,
    _is.OrderByListBuilder<JobApplicationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<JobApplication>(
      where: where?.call(JobApplication.t),
      orderBy: orderBy?.call(JobApplication.t),
      orderByList: orderByList?.call(JobApplication.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [JobApplication]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `JobApplication.t`.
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
  _ida.Stream<List<JobApplication>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobApplicationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobApplicationTable>? orderBy,
    _is.OrderByListBuilder<JobApplicationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<JobApplication>(
      where: where?.call(JobApplication.t),
      orderBy: orderBy?.call(JobApplication.t),
      orderByList: orderByList?.call(JobApplication.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [JobApplication] matching the given query parameters.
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
  Future<JobApplication?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobApplicationTable>? where,
    int? offset,
    _is.OrderByBuilder<JobApplicationTable>? orderBy,
    _is.OrderByListBuilder<JobApplicationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<JobApplication>(
      where: where?.call(JobApplication.t),
      orderBy: orderBy?.call(JobApplication.t),
      orderByList: orderByList?.call(JobApplication.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [JobApplication] by its [id] or null if no such row exists.
  Future<JobApplication?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<JobApplication>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [JobApplication]s in the list and returns the inserted rows.
  ///
  /// The returned [JobApplication]s will have their `id` fields set.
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
  Future<List<JobApplication>> insert(
    _is.DatabaseSession session,
    List<JobApplication> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<JobApplication>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [JobApplication] and returns the inserted row.
  ///
  /// The returned [JobApplication] will have its `id` field set.
  Future<JobApplication> insertRow(
    _is.DatabaseSession session,
    JobApplication row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<JobApplication>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [JobApplication]s in the list and returns the resulting rows.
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
  /// The returned [JobApplication]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobApplication>> upsert(
    _is.DatabaseSession session,
    List<JobApplication> rows, {
    required _is.ColumnSelections<JobApplicationTable> conflictColumns,
    _is.ColumnSelections<JobApplicationTable>? updateColumns,
    _is.WhereExpressionBuilder<JobApplicationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<JobApplication>(
      rows,
      conflictColumns: conflictColumns(JobApplication.t),
      updateColumns: updateColumns?.call(JobApplication.t),
      updateWhere: updateWhere?.call(JobApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [JobApplication] and returns the resulting row.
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
  /// The returned [JobApplication] will have its `id` field set.
  Future<JobApplication?> upsertRow(
    _is.DatabaseSession session,
    JobApplication row, {
    required _is.ColumnSelections<JobApplicationTable> conflictColumns,
    _is.ColumnSelections<JobApplicationTable>? updateColumns,
    _is.WhereExpressionBuilder<JobApplicationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<JobApplication>(
      row,
      conflictColumns: conflictColumns(JobApplication.t),
      updateColumns: updateColumns?.call(JobApplication.t),
      updateWhere: updateWhere?.call(JobApplication.t),
      transaction: transaction,
    );
  }

  /// Updates all [JobApplication]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobApplication>> update(
    _is.DatabaseSession session,
    List<JobApplication> rows, {
    _is.ColumnSelections<JobApplicationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<JobApplication>(
      rows,
      columns: columns?.call(JobApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [JobApplication]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<JobApplication> updateRow(
    _is.DatabaseSession session,
    JobApplication row, {
    _is.ColumnSelections<JobApplicationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<JobApplication>(
      row,
      columns: columns?.call(JobApplication.t),
      transaction: transaction,
    );
  }

  /// Updates a single [JobApplication] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<JobApplication?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<JobApplicationUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<JobApplication>(
      id,
      columnValues: columnValues(JobApplication.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [JobApplication]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JobApplication>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<JobApplicationUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<JobApplicationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JobApplicationTable>? orderBy,
    _is.OrderByListBuilder<JobApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<JobApplication>(
      columnValues: columnValues(JobApplication.t.updateTable),
      where: where(JobApplication.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JobApplication.t),
      orderByList: orderByList?.call(JobApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [JobApplication]s in the list and returns the deleted rows.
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
  Future<List<JobApplication>> delete(
    _is.DatabaseSession session,
    List<JobApplication> rows, {
    _is.OrderByBuilder<JobApplicationTable>? orderBy,
    _is.OrderByListBuilder<JobApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<JobApplication>(
      rows,
      orderBy: orderBy?.call(JobApplication.t),
      orderByList: orderByList?.call(JobApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [JobApplication].
  Future<JobApplication> deleteRow(
    _is.DatabaseSession session,
    JobApplication row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<JobApplication>(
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
  Future<List<JobApplication>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobApplicationTable> where,
    _is.OrderByBuilder<JobApplicationTable>? orderBy,
    _is.OrderByListBuilder<JobApplicationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<JobApplication>(
      where: where(JobApplication.t),
      orderBy: orderBy?.call(JobApplication.t),
      orderByList: orderByList?.call(JobApplication.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JobApplicationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<JobApplication>(
      where: where?.call(JobApplication.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [JobApplication] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JobApplicationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<JobApplication>(
      where: where(JobApplication.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
