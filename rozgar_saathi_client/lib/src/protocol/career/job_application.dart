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

/// A job application the student is tracking, stored in PostgreSQL.
abstract class JobApplication
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [JobApplication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
