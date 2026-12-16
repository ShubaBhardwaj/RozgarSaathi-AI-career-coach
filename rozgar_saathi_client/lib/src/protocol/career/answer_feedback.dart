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

/// Feedback on a student's practice interview answer.
abstract class AnswerFeedback
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnswerFeedback._({
    required this.score,
    required this.strengths,
    required this.gaps,
    required this.improvedAnswer,
    required this.engine,
  });

  factory AnswerFeedback({
    required int score,
    required List<String> strengths,
    required List<String> gaps,
    required String improvedAnswer,
    required String engine,
  }) = _AnswerFeedbackImpl;

  factory AnswerFeedback.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnswerFeedback(
      score: jsonSerialization['score'] as int,
      strengths: _i9m85rsr.Protocol().deserialize<List<String>>(
        jsonSerialization['strengths'],
      ),
      gaps: _i9m85rsr.Protocol().deserialize<List<String>>(
        jsonSerialization['gaps'],
      ),
      improvedAnswer: jsonSerialization['improvedAnswer'] as String,
      engine: jsonSerialization['engine'] as String,
    );
  }

  /// Score from 0 to 100.
  int score;

  /// What the answer did well.
  List<String> strengths;

  /// What was missing or weak.
  List<String> gaps;

  /// A stronger version of the answer to learn from.
  String improvedAnswer;

  /// Which engine produced it: "gemini" or "offline".
  String engine;

  /// Returns a shallow copy of this [AnswerFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AnswerFeedback copyWith({
    int? score,
    List<String>? strengths,
    List<String>? gaps,
    String? improvedAnswer,
    String? engine,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnswerFeedback',
      'score': score,
      'strengths': strengths.toJson(),
      'gaps': gaps.toJson(),
      'improvedAnswer': improvedAnswer,
      'engine': engine,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnswerFeedback',
      'score': score,
      'strengths': strengths.toJson(),
      'gaps': gaps.toJson(),
      'improvedAnswer': improvedAnswer,
      'engine': engine,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AnswerFeedbackImpl extends AnswerFeedback {
  _AnswerFeedbackImpl({
    required int score,
    required List<String> strengths,
    required List<String> gaps,
    required String improvedAnswer,
    required String engine,
  }) : super._(
         score: score,
         strengths: strengths,
         gaps: gaps,
         improvedAnswer: improvedAnswer,
         engine: engine,
       );

  /// Returns a shallow copy of this [AnswerFeedback]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnswerFeedback copyWith({
    int? score,
    List<String>? strengths,
    List<String>? gaps,
    String? improvedAnswer,
    String? engine,
  }) {
    return AnswerFeedback(
      score: score ?? this.score,
      strengths: strengths ?? this.strengths.map((e0) => e0).toList(),
      gaps: gaps ?? this.gaps.map((e0) => e0).toList(),
      improvedAnswer: improvedAnswer ?? this.improvedAnswer,
      engine: engine ?? this.engine,
    );
  }
}
