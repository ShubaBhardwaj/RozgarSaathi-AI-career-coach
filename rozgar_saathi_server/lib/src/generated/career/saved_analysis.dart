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

/// A resume-JD match analysis kept in the student's history.
abstract class SavedAnalysis
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SavedAnalysis._({
    this.id,
    required this.role,
    required this.score,
    required this.matchedSkills,
    required this.missingSkills,
    required this.createdAt,
  });

  factory SavedAnalysis({
    int? id,
    required String role,
    required int score,
    required String matchedSkills,
    required String missingSkills,
    required DateTime createdAt,
  }) = _SavedAnalysisImpl;

  factory SavedAnalysis.fromJson(Map<String, dynamic> jsonSerialization) {
    return SavedAnalysis(
      id: jsonSerialization['id'] as int?,
      role: jsonSerialization['role'] as String,
      score: jsonSerialization['score'] as int,
      matchedSkills: jsonSerialization['matchedSkills'] as String,
      missingSkills: jsonSerialization['missingSkills'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = SavedAnalysisTable();

  static const db = SavedAnalysisRepository._();

  @override
  int? id;

  /// Role the resume was matched against.
  String role;

  /// Match score from 0 to 100.
  int score;

  /// Skills present in both resume and job description.
  String matchedSkills;

  /// Skills the job asks for that the resume does not show.
  String missingSkills;

  /// When the analysis was run.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SavedAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SavedAnalysis copyWith({
    int? id,
    String? role,
    int? score,
    String? matchedSkills,
    String? missingSkills,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SavedAnalysis',
      if (id != null) 'id': id,
      'role': role,
      'score': score,
      'matchedSkills': matchedSkills,
      'missingSkills': missingSkills,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SavedAnalysis',
      if (id != null) 'id': id,
      'role': role,
      'score': score,
      'matchedSkills': matchedSkills,
      'missingSkills': missingSkills,
      'createdAt': createdAt.toJson(),
    };
  }

  static SavedAnalysisInclude include() {
    return SavedAnalysisInclude._();
  }

  static SavedAnalysisIncludeList includeList({
    _is.WhereExpressionBuilder<SavedAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedAnalysisTable>? orderBy,
    _is.OrderByListBuilder<SavedAnalysisTable>? orderByList,
    SavedAnalysisInclude? include,
  }) {
    return SavedAnalysisIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedAnalysis.t),
      orderByList: orderByList?.call(SavedAnalysis.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SavedAnalysisImpl extends SavedAnalysis {
  _SavedAnalysisImpl({
    int? id,
    required String role,
    required int score,
    required String matchedSkills,
    required String missingSkills,
    required DateTime createdAt,
  }) : super._(
         id: id,
         role: role,
         score: score,
         matchedSkills: matchedSkills,
         missingSkills: missingSkills,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SavedAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SavedAnalysis copyWith({
    Object? id = _Undefined,
    String? role,
    int? score,
    String? matchedSkills,
    String? missingSkills,
    DateTime? createdAt,
  }) {
    return SavedAnalysis(
      id: id is int? ? id : this.id,
      role: role ?? this.role,
      score: score ?? this.score,
      matchedSkills: matchedSkills ?? this.matchedSkills,
      missingSkills: missingSkills ?? this.missingSkills,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SavedAnalysisUpdateTable extends _is.UpdateTable<SavedAnalysisTable> {
  SavedAnalysisUpdateTable(super.table);

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<int, int> score(int value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<String, String> matchedSkills(String value) =>
      _is.ColumnValue(
        table.matchedSkills,
        value,
      );

  _is.ColumnValue<String, String> missingSkills(String value) =>
      _is.ColumnValue(
        table.missingSkills,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SavedAnalysisTable extends _is.Table<int?> {
  SavedAnalysisTable({super.tableRelation})
    : super(tableName: 'saved_analysis') {
    updateTable = SavedAnalysisUpdateTable(this);
    role = _is.ColumnString(
      'role',
      this,
    );
    score = _is.ColumnInt(
      'score',
      this,
    );
    matchedSkills = _is.ColumnString(
      'matchedSkills',
      this,
    );
    missingSkills = _is.ColumnString(
      'missingSkills',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final SavedAnalysisUpdateTable updateTable;

  /// Role the resume was matched against.
  late final _is.ColumnString role;

  /// Match score from 0 to 100.
  late final _is.ColumnInt score;

  /// Skills present in both resume and job description.
  late final _is.ColumnString matchedSkills;

  /// Skills the job asks for that the resume does not show.
  late final _is.ColumnString missingSkills;

  /// When the analysis was run.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    role,
    score,
    matchedSkills,
    missingSkills,
    createdAt,
  ];
}

class SavedAnalysisInclude extends _is.IncludeObject {
  SavedAnalysisInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SavedAnalysis.t;
}

class SavedAnalysisIncludeList extends _is.IncludeList {
  SavedAnalysisIncludeList._({
    _is.WhereExpressionBuilder<SavedAnalysisTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SavedAnalysis.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SavedAnalysis.t;
}

class SavedAnalysisRepository {
  const SavedAnalysisRepository._();

  /// Returns a list of [SavedAnalysis]s matching the given query parameters.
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
  Future<List<SavedAnalysis>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedAnalysisTable>? orderBy,
    _is.OrderByListBuilder<SavedAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SavedAnalysis>(
      where: where?.call(SavedAnalysis.t),
      orderBy: orderBy?.call(SavedAnalysis.t),
      orderByList: orderByList?.call(SavedAnalysis.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SavedAnalysis]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SavedAnalysis.t`.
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
  _ida.Stream<List<SavedAnalysis>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedAnalysisTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedAnalysisTable>? orderBy,
    _is.OrderByListBuilder<SavedAnalysisTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SavedAnalysis>(
      where: where?.call(SavedAnalysis.t),
      orderBy: orderBy?.call(SavedAnalysis.t),
      orderByList: orderByList?.call(SavedAnalysis.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SavedAnalysis] matching the given query parameters.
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
  Future<SavedAnalysis?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedAnalysisTable>? where,
    int? offset,
    _is.OrderByBuilder<SavedAnalysisTable>? orderBy,
    _is.OrderByListBuilder<SavedAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SavedAnalysis>(
      where: where?.call(SavedAnalysis.t),
      orderBy: orderBy?.call(SavedAnalysis.t),
      orderByList: orderByList?.call(SavedAnalysis.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SavedAnalysis] by its [id] or null if no such row exists.
  Future<SavedAnalysis?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SavedAnalysis>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SavedAnalysis]s in the list and returns the inserted rows.
  ///
  /// The returned [SavedAnalysis]s will have their `id` fields set.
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
  Future<List<SavedAnalysis>> insert(
    _is.DatabaseSession session,
    List<SavedAnalysis> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SavedAnalysis>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SavedAnalysis] and returns the inserted row.
  ///
  /// The returned [SavedAnalysis] will have its `id` field set.
  Future<SavedAnalysis> insertRow(
    _is.DatabaseSession session,
    SavedAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SavedAnalysis>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SavedAnalysis]s in the list and returns the resulting rows.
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
  /// The returned [SavedAnalysis]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedAnalysis>> upsert(
    _is.DatabaseSession session,
    List<SavedAnalysis> rows, {
    required _is.ColumnSelections<SavedAnalysisTable> conflictColumns,
    _is.ColumnSelections<SavedAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SavedAnalysis>(
      rows,
      conflictColumns: conflictColumns(SavedAnalysis.t),
      updateColumns: updateColumns?.call(SavedAnalysis.t),
      updateWhere: updateWhere?.call(SavedAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SavedAnalysis] and returns the resulting row.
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
  /// The returned [SavedAnalysis] will have its `id` field set.
  Future<SavedAnalysis?> upsertRow(
    _is.DatabaseSession session,
    SavedAnalysis row, {
    required _is.ColumnSelections<SavedAnalysisTable> conflictColumns,
    _is.ColumnSelections<SavedAnalysisTable>? updateColumns,
    _is.WhereExpressionBuilder<SavedAnalysisTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SavedAnalysis>(
      row,
      conflictColumns: conflictColumns(SavedAnalysis.t),
      updateColumns: updateColumns?.call(SavedAnalysis.t),
      updateWhere: updateWhere?.call(SavedAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates all [SavedAnalysis]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedAnalysis>> update(
    _is.DatabaseSession session,
    List<SavedAnalysis> rows, {
    _is.ColumnSelections<SavedAnalysisTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SavedAnalysis>(
      rows,
      columns: columns?.call(SavedAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SavedAnalysis]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SavedAnalysis> updateRow(
    _is.DatabaseSession session,
    SavedAnalysis row, {
    _is.ColumnSelections<SavedAnalysisTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SavedAnalysis>(
      row,
      columns: columns?.call(SavedAnalysis.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SavedAnalysis] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SavedAnalysis?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SavedAnalysisUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SavedAnalysis>(
      id,
      columnValues: columnValues(SavedAnalysis.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SavedAnalysis]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SavedAnalysis>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SavedAnalysisUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SavedAnalysisTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SavedAnalysisTable>? orderBy,
    _is.OrderByListBuilder<SavedAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SavedAnalysis>(
      columnValues: columnValues(SavedAnalysis.t.updateTable),
      where: where(SavedAnalysis.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SavedAnalysis.t),
      orderByList: orderByList?.call(SavedAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SavedAnalysis]s in the list and returns the deleted rows.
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
  Future<List<SavedAnalysis>> delete(
    _is.DatabaseSession session,
    List<SavedAnalysis> rows, {
    _is.OrderByBuilder<SavedAnalysisTable>? orderBy,
    _is.OrderByListBuilder<SavedAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SavedAnalysis>(
      rows,
      orderBy: orderBy?.call(SavedAnalysis.t),
      orderByList: orderByList?.call(SavedAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SavedAnalysis].
  Future<SavedAnalysis> deleteRow(
    _is.DatabaseSession session,
    SavedAnalysis row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SavedAnalysis>(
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
  Future<List<SavedAnalysis>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedAnalysisTable> where,
    _is.OrderByBuilder<SavedAnalysisTable>? orderBy,
    _is.OrderByListBuilder<SavedAnalysisTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SavedAnalysis>(
      where: where(SavedAnalysis.t),
      orderBy: orderBy?.call(SavedAnalysis.t),
      orderByList: orderByList?.call(SavedAnalysis.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SavedAnalysisTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SavedAnalysis>(
      where: where?.call(SavedAnalysis.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SavedAnalysis] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SavedAnalysisTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SavedAnalysis>(
      where: where(SavedAnalysis.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
