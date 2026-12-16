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
import 'package:http/http.dart' as _i85jenna;
import 'package:rozgar_saathi_client/src/protocol/career/answer_feedback.dart'
    as _iaqj428m;
import 'package:rozgar_saathi_client/src/protocol/career/interview_question.dart'
    as _iy4lvd6i;
import 'package:rozgar_saathi_client/src/protocol/career/job_application.dart'
    as _io88odxc;
import 'package:rozgar_saathi_client/src/protocol/career/match_result.dart'
    as _ih8osj49;
import 'package:rozgar_saathi_client/src/protocol/career/saved_analysis.dart'
    as _ibpao82i;
import 'package:rozgar_saathi_client/src/protocol/career/tracker_stats.dart'
    as _ion938f8;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// AI career-coach endpoints: resume-JD matching with resume fixes, and
/// interview practice with answer feedback. Accessed as `client.career`.
/// {@category Endpoint}
class EndpointCareer extends _isc.EndpointRef {
  EndpointCareer(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'career';

  /// Matches a resume against a job description and suggests resume fixes.
  /// The analysis is saved to the student's history.
  _ida.Future<_ih8osj49.MatchResult> matchResume(
    String role,
    String resume,
    String jobDescription,
  ) => caller.callServerEndpoint<_ih8osj49.MatchResult>(
    'career',
    'matchResume',
    {
      'role': role,
      'resume': resume,
      'jobDescription': jobDescription,
    },
  );

  /// Interview practice questions for a role and level.
  _ida.Future<List<_iy4lvd6i.InterviewQuestion>> interviewQuestions(
    String role,
    String level,
    int count,
  ) => caller.callServerEndpoint<List<_iy4lvd6i.InterviewQuestion>>(
    'career',
    'interviewQuestions',
    {
      'role': role,
      'level': level,
      'count': count,
    },
  );

  /// Scores a practice answer and returns strengths, gaps and a stronger
  /// version of the answer.
  _ida.Future<_iaqj428m.AnswerFeedback> evaluateAnswer(
    String role,
    String question,
    String answer,
    List<String> idealPoints,
  ) => caller.callServerEndpoint<_iaqj428m.AnswerFeedback>(
    'career',
    'evaluateAnswer',
    {
      'role': role,
      'question': question,
      'answer': answer,
      'idealPoints': idealPoints,
    },
  );

  /// Past resume-match analyses, newest first.
  _ida.Future<List<_ibpao82i.SavedAnalysis>> listAnalyses() =>
      caller.callServerEndpoint<List<_ibpao82i.SavedAnalysis>>(
        'career',
        'listAnalyses',
        {},
      );
}

/// Job application tracker backed by the PostgreSQL `job_application`
/// table. Accessed from Flutter as `client.tracker`.
/// {@category Endpoint}
class EndpointTracker extends _isc.EndpointRef {
  EndpointTracker(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'tracker';

  /// All tracked applications, newest first.
  _ida.Future<List<_io88odxc.JobApplication>> listApplications() =>
      caller.callServerEndpoint<List<_io88odxc.JobApplication>>(
        'tracker',
        'listApplications',
        {},
      );

  /// Adds an application to the tracker.
  _ida.Future<_io88odxc.JobApplication> addApplication(
    String company,
    String role,
    String status,
    String? link,
  ) => caller.callServerEndpoint<_io88odxc.JobApplication>(
    'tracker',
    'addApplication',
    {
      'company': company,
      'role': role,
      'status': status,
      'link': link,
    },
  );

  /// Updates the status of one application.
  _ida.Future<_io88odxc.JobApplication?> updateStatus(
    int id,
    String status,
  ) => caller.callServerEndpoint<_io88odxc.JobApplication?>(
    'tracker',
    'updateStatus',
    {
      'id': id,
      'status': status,
    },
  );

  /// Deletes one application. Returns true when a row was removed.
  _ida.Future<bool> deleteApplication(int id) =>
      caller.callServerEndpoint<bool>(
        'tracker',
        'deleteApplication',
        {'id': id},
      );

  /// Counts by status for the tracker header.
  _ida.Future<_ion938f8.TrackerStats> stats() =>
      caller.callServerEndpoint<_ion938f8.TrackerStats>(
        'tracker',
        'stats',
        {},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointCareer career = EndpointCareer(this);

  late final EndpointTracker tracker = EndpointTracker(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'career': career,
    'tracker': tracker,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
