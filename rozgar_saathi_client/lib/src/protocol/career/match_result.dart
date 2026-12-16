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

/// Result of matching a resume against a job description.
abstract class MatchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchResult._({
    required this.score,
    required this.matchedSkills,
    required this.missingSkills,
    required this.strengths,
    required this.improvements,
    required this.improvedSummary,
    required this.engine,
  });

  factory MatchResult({
    required int score,
    required List<String> matchedSkills,
    required List<String> missingSkills,
    required List<String> strengths,
    required List<String> improvements,
    required String improvedSummary,
    required String engine,
  }) = _MatchResultImpl;

  factory MatchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchResult(
      score: jsonSerialization['score'] as int,
      matchedSkills: _i9m85rsr.Protocol().deserialize<List<String>>(
        jsonSerialization['matchedSkills'],
      ),
      missingSkills: _i9m85rsr.Protocol().deserialize<List<String>>(
        jsonSerialization['missingSkills'],
      ),
      strengths: _i9m85rsr.Protocol().deserialize<List<String>>(
        jsonSerialization['strengths'],
      ),
      improvements: _i9m85rsr.Protocol().deserialize<List<String>>(
        jsonSerialization['improvements'],
      ),
      improvedSummary: jsonSerialization['improvedSummary'] as String,
      engine: jsonSerialization['engine'] as String,
    );
  }

  /// Overall match score from 0 to 100.
  int score;

  /// Skills found in both the resume and the job description.
  List<String> matchedSkills;

  /// Skills the job asks for that are missing from the resume.
  List<String> missingSkills;

  /// What already looks strong in the resume for this role.
  List<String> strengths;

  /// Concrete fixes to make the resume stronger for this job.
  List<String> improvements;

  /// A rewritten professional summary tailored to this job.
  String improvedSummary;

  /// Which engine produced it: "gemini" or "offline".
  String engine;

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchResult copyWith({
    int? score,
    List<String>? matchedSkills,
    List<String>? missingSkills,
    List<String>? strengths,
    List<String>? improvements,
    String? improvedSummary,
    String? engine,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchResult',
      'score': score,
      'matchedSkills': matchedSkills.toJson(),
      'missingSkills': missingSkills.toJson(),
      'strengths': strengths.toJson(),
      'improvements': improvements.toJson(),
      'improvedSummary': improvedSummary,
      'engine': engine,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchResult',
      'score': score,
      'matchedSkills': matchedSkills.toJson(),
      'missingSkills': missingSkills.toJson(),
      'strengths': strengths.toJson(),
      'improvements': improvements.toJson(),
      'improvedSummary': improvedSummary,
      'engine': engine,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchResultImpl extends MatchResult {
  _MatchResultImpl({
    required int score,
    required List<String> matchedSkills,
    required List<String> missingSkills,
    required List<String> strengths,
    required List<String> improvements,
    required String improvedSummary,
    required String engine,
  }) : super._(
         score: score,
         matchedSkills: matchedSkills,
         missingSkills: missingSkills,
         strengths: strengths,
         improvements: improvements,
         improvedSummary: improvedSummary,
         engine: engine,
       );

  /// Returns a shallow copy of this [MatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchResult copyWith({
    int? score,
    List<String>? matchedSkills,
    List<String>? missingSkills,
    List<String>? strengths,
    List<String>? improvements,
    String? improvedSummary,
    String? engine,
  }) {
    return MatchResult(
      score: score ?? this.score,
      matchedSkills:
          matchedSkills ?? this.matchedSkills.map((e0) => e0).toList(),
      missingSkills:
          missingSkills ?? this.missingSkills.map((e0) => e0).toList(),
      strengths: strengths ?? this.strengths.map((e0) => e0).toList(),
      improvements: improvements ?? this.improvements.map((e0) => e0).toList(),
      improvedSummary: improvedSummary ?? this.improvedSummary,
      engine: engine ?? this.engine,
    );
  }
}
