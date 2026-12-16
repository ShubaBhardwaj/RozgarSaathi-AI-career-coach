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
import 'package:rozgar_saathi_client/src/protocol/protocol.dart' as _i9m85rsr;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// One interview practice question.
abstract class InterviewQuestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InterviewQuestion._({
    required this.question,
    required this.category,
    required this.hint,
    required this.idealPoints,
  });

  factory InterviewQuestion({
    required String question,
    required String category,
    required String hint,
    required List<String> idealPoints,
  }) = _InterviewQuestionImpl;

  factory InterviewQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return InterviewQuestion(
      question: jsonSerialization['question'] as String,
      category: jsonSerialization['category'] as String,
      hint: jsonSerialization['hint'] as String,
      idealPoints: _i9m85rsr.Protocol().deserialize<List<String>>(
        jsonSerialization['idealPoints'],
      ),
    );
  }

  /// The question text.
  String question;

  /// Category such as Technical, Project or HR.
  String category;

  /// A small hint on how to approach the answer.
  String hint;

  /// Points a strong answer should cover.
  List<String> idealPoints;

  /// Returns a shallow copy of this [InterviewQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InterviewQuestion copyWith({
    String? question,
    String? category,
    String? hint,
    List<String>? idealPoints,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InterviewQuestion',
      'question': question,
      'category': category,
      'hint': hint,
      'idealPoints': idealPoints.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InterviewQuestion',
      'question': question,
      'category': category,
      'hint': hint,
      'idealPoints': idealPoints.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _InterviewQuestionImpl extends InterviewQuestion {
  _InterviewQuestionImpl({
    required String question,
    required String category,
    required String hint,
    required List<String> idealPoints,
  }) : super._(
         question: question,
         category: category,
         hint: hint,
         idealPoints: idealPoints,
       );

  /// Returns a shallow copy of this [InterviewQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InterviewQuestion copyWith({
    String? question,
    String? category,
    String? hint,
    List<String>? idealPoints,
  }) {
    return InterviewQuestion(
      question: question ?? this.question,
      category: category ?? this.category,
      hint: hint ?? this.hint,
      idealPoints: idealPoints ?? this.idealPoints.map((e0) => e0).toList(),
    );
  }
}
