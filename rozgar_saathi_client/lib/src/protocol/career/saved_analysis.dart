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

/// A resume-JD match analysis kept in the student's history.
abstract class SavedAnalysis
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [SavedAnalysis]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
