/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:rozgar_saathi_server/src/generated/career/interview_question.dart'
    as _ijgluom7;
import 'package:rozgar_saathi_server/src/generated/career/job_application.dart'
    as _imaw7i0z;
import 'package:rozgar_saathi_server/src/generated/career/saved_analysis.dart'
    as _i49b8b1b;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'career/answer_feedback.dart' as _ipvuyrtx;
import 'career/interview_question.dart' as _iho854s8;
import 'career/job_application.dart' as _i2eiocj5;
import 'career/match_result.dart' as _ikxsp7f7;
import 'career/saved_analysis.dart' as _i3q20cm3;
import 'career/tracker_stats.dart' as _i21hjcqe;
export 'career/answer_feedback.dart';
export 'career/interview_question.dart';
export 'career/job_application.dart';
export 'career/match_result.dart';
export 'career/saved_analysis.dart';
export 'career/tracker_stats.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ipvuyrtx.AnswerFeedback>,
          _is.getType<_iho854s8.InterviewQuestion>,
          _is.getType<_i2eiocj5.JobApplication>,
          _is.getType<_ikxsp7f7.MatchResult>,
          _is.getType<_i3q20cm3.SavedAnalysis>,
          _is.getType<_i21hjcqe.TrackerStats>,
          _is.getType<_ipvuyrtx.AnswerFeedback?>,
          _is.getType<_iho854s8.InterviewQuestion?>,
          _is.getType<_i2eiocj5.JobApplication?>,
          _is.getType<_ikxsp7f7.MatchResult?>,
          _is.getType<_i3q20cm3.SavedAnalysis?>,
          _is.getType<_i21hjcqe.TrackerStats?>,
          _is.getType<List<String>>,
          _is.getType<List<_ijgluom7.InterviewQuestion>>,
          _is.getType<List<String>>,
          _is.getType<List<_i49b8b1b.SavedAnalysis>>,
          _is.getType<List<_imaw7i0z.JobApplication>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'AnswerFeedback',
          'InterviewQuestion',
          'JobApplication',
          'MatchResult',
          'SavedAnalysis',
          'TrackerStats',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'job_application',
      dartName: 'JobApplication',
      schema: 'public',
      module: 'rozgar_saathi',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'company',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'link',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'saved_analysis',
      dartName: 'SavedAnalysis',
      schema: 'public',
      module: 'rozgar_saathi',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'matchedSkills',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'missingSkills',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ipvuyrtx.AnswerFeedback) {
      return _ipvuyrtx.AnswerFeedback.fromJson(data) as T;
    }
    if (t == _iho854s8.InterviewQuestion) {
      return _iho854s8.InterviewQuestion.fromJson(data) as T;
    }
    if (t == _i2eiocj5.JobApplication) {
      return _i2eiocj5.JobApplication.fromJson(data) as T;
    }
    if (t == _ikxsp7f7.MatchResult) {
      return _ikxsp7f7.MatchResult.fromJson(data) as T;
    }
    if (t == _i3q20cm3.SavedAnalysis) {
      return _i3q20cm3.SavedAnalysis.fromJson(data) as T;
    }
    if (t == _i21hjcqe.TrackerStats) {
      return _i21hjcqe.TrackerStats.fromJson(data) as T;
    }
    if (t == _is.getType<_ipvuyrtx.AnswerFeedback?>()) {
      return (data != null ? _ipvuyrtx.AnswerFeedback.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iho854s8.InterviewQuestion?>()) {
      return (data != null ? _iho854s8.InterviewQuestion.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2eiocj5.JobApplication?>()) {
      return (data != null ? _i2eiocj5.JobApplication.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikxsp7f7.MatchResult?>()) {
      return (data != null ? _ikxsp7f7.MatchResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3q20cm3.SavedAnalysis?>()) {
      return (data != null ? _i3q20cm3.SavedAnalysis.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i21hjcqe.TrackerStats?>()) {
      return (data != null ? _i21hjcqe.TrackerStats.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ijgluom7.InterviewQuestion>) {
      return (data as List)
              .map((e) => deserialize<_ijgluom7.InterviewQuestion>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i49b8b1b.SavedAnalysis>) {
      return (data as List)
              .map((e) => deserialize<_i49b8b1b.SavedAnalysis>(e))
              .toList()
          as T;
    }
    if (t == List<_imaw7i0z.JobApplication>) {
      return (data as List)
              .map((e) => deserialize<_imaw7i0z.JobApplication>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ipvuyrtx.AnswerFeedback => 'AnswerFeedback',
      _iho854s8.InterviewQuestion => 'InterviewQuestion',
      _i2eiocj5.JobApplication => 'JobApplication',
      _ikxsp7f7.MatchResult => 'MatchResult',
      _i3q20cm3.SavedAnalysis => 'SavedAnalysis',
      _i21hjcqe.TrackerStats => 'TrackerStats',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'rozgar_saathi.',
        '',
      );
    }

    switch (data) {
      case _ipvuyrtx.AnswerFeedback():
        return 'AnswerFeedback';
      case _iho854s8.InterviewQuestion():
        return 'InterviewQuestion';
      case _i2eiocj5.JobApplication():
        return 'JobApplication';
      case _ikxsp7f7.MatchResult():
        return 'MatchResult';
      case _i3q20cm3.SavedAnalysis():
        return 'SavedAnalysis';
      case _i21hjcqe.TrackerStats():
        return 'TrackerStats';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AnswerFeedback') {
      return deserialize<_ipvuyrtx.AnswerFeedback>(data['data']);
    }
    if (dataClassName == 'InterviewQuestion') {
      return deserialize<_iho854s8.InterviewQuestion>(data['data']);
    }
    if (dataClassName == 'JobApplication') {
      return deserialize<_i2eiocj5.JobApplication>(data['data']);
    }
    if (dataClassName == 'MatchResult') {
      return deserialize<_ikxsp7f7.MatchResult>(data['data']);
    }
    if (dataClassName == 'SavedAnalysis') {
      return deserialize<_i3q20cm3.SavedAnalysis>(data['data']);
    }
    if (dataClassName == 'TrackerStats') {
      return deserialize<_i21hjcqe.TrackerStats>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i2eiocj5.JobApplication:
        return _i2eiocj5.JobApplication.t;
      case _i3q20cm3.SavedAnalysis:
        return _i3q20cm3.SavedAnalysis.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'rozgar_saathi';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
