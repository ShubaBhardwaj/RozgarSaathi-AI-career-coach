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
import 'package:serverpod/serverpod.dart' as _is;
import '../career/career_endpoint.dart' as _ivg2n3qo;
import '../career/tracker_endpoint.dart' as _ipke23g0;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'career': _ivg2n3qo.CareerEndpoint()
        ..initialize(
          server,
          'career',
          null,
        ),
      'tracker': _ipke23g0.TrackerEndpoint()
        ..initialize(
          server,
          'tracker',
          null,
        ),
    };
    connectors['career'] = _is.EndpointConnector(
      name: 'career',
      endpoint: endpoints['career']!,
      methodConnectors: {
        'matchResume': _is.MethodConnector(
          name: 'matchResume',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'resume': _is.ParameterDescription(
              name: 'resume',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'jobDescription': _is.ParameterDescription(
              name: 'jobDescription',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['career'] as _ivg2n3qo.CareerEndpoint).matchResume(
                    session,
                    params['role'],
                    params['resume'],
                    params['jobDescription'],
                  ),
        ),
        'interviewQuestions': _is.MethodConnector(
          name: 'interviewQuestions',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'level': _is.ParameterDescription(
              name: 'level',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'count': _is.ParameterDescription(
              name: 'count',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['career'] as _ivg2n3qo.CareerEndpoint)
                  .interviewQuestions(
                    session,
                    params['role'],
                    params['level'],
                    params['count'],
                  ),
        ),
        'evaluateAnswer': _is.MethodConnector(
          name: 'evaluateAnswer',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'answer': _is.ParameterDescription(
              name: 'answer',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'idealPoints': _is.ParameterDescription(
              name: 'idealPoints',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['career'] as _ivg2n3qo.CareerEndpoint)
                  .evaluateAnswer(
                    session,
                    params['role'],
                    params['question'],
                    params['answer'],
                    params['idealPoints'],
                  ),
        ),
        'listAnalyses': _is.MethodConnector(
          name: 'listAnalyses',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['career'] as _ivg2n3qo.CareerEndpoint)
                  .listAnalyses(session),
        ),
      },
    );
    connectors['tracker'] = _is.EndpointConnector(
      name: 'tracker',
      endpoint: endpoints['tracker']!,
      methodConnectors: {
        'listApplications': _is.MethodConnector(
          name: 'listApplications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tracker'] as _ipke23g0.TrackerEndpoint)
                  .listApplications(session),
        ),
        'addApplication': _is.MethodConnector(
          name: 'addApplication',
          params: {
            'company': _is.ParameterDescription(
              name: 'company',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'link': _is.ParameterDescription(
              name: 'link',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tracker'] as _ipke23g0.TrackerEndpoint)
                  .addApplication(
                    session,
                    params['company'],
                    params['role'],
                    params['status'],
                    params['link'],
                  ),
        ),
        'updateStatus': _is.MethodConnector(
          name: 'updateStatus',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tracker'] as _ipke23g0.TrackerEndpoint)
                  .updateStatus(
                    session,
                    params['id'],
                    params['status'],
                  ),
        ),
        'deleteApplication': _is.MethodConnector(
          name: 'deleteApplication',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tracker'] as _ipke23g0.TrackerEndpoint)
                  .deleteApplication(
                    session,
                    params['id'],
                  ),
        ),
        'stats': _is.MethodConnector(
          name: 'stats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['tracker'] as _ipke23g0.TrackerEndpoint)
                  .stats(session),
        ),
      },
    );
  }
}
