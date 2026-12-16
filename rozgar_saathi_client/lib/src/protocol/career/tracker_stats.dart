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

/// Application counts by status for the tracker header.
abstract class TrackerStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrackerStats._({
    required this.total,
    required this.applied,
    required this.interview,
    required this.offer,
    required this.rejected,
  });

  factory TrackerStats({
    required int total,
    required int applied,
    required int interview,
    required int offer,
    required int rejected,
  }) = _TrackerStatsImpl;

  factory TrackerStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrackerStats(
      total: jsonSerialization['total'] as int,
      applied: jsonSerialization['applied'] as int,
      interview: jsonSerialization['interview'] as int,
      offer: jsonSerialization['offer'] as int,
      rejected: jsonSerialization['rejected'] as int,
    );
  }

  int total;

  int applied;

  int interview;

  int offer;

  int rejected;

  /// Returns a shallow copy of this [TrackerStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrackerStats copyWith({
    int? total,
    int? applied,
    int? interview,
    int? offer,
    int? rejected,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrackerStats',
      'total': total,
      'applied': applied,
      'interview': interview,
      'offer': offer,
      'rejected': rejected,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrackerStats',
      'total': total,
      'applied': applied,
      'interview': interview,
      'offer': offer,
      'rejected': rejected,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TrackerStatsImpl extends TrackerStats {
  _TrackerStatsImpl({
    required int total,
    required int applied,
    required int interview,
    required int offer,
    required int rejected,
  }) : super._(
         total: total,
         applied: applied,
         interview: interview,
         offer: offer,
         rejected: rejected,
       );

  /// Returns a shallow copy of this [TrackerStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrackerStats copyWith({
    int? total,
    int? applied,
    int? interview,
    int? offer,
    int? rejected,
  }) {
    return TrackerStats(
      total: total ?? this.total,
      applied: applied ?? this.applied,
      interview: interview ?? this.interview,
      offer: offer ?? this.offer,
      rejected: rejected ?? this.rejected,
    );
  }
}
