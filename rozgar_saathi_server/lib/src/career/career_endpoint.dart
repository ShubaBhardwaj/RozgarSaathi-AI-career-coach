import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'career_service.dart';

/// AI career-coach endpoints: resume-JD matching with resume fixes, and
/// interview practice with answer feedback. Accessed as `client.career`.
class CareerEndpoint extends Endpoint {
  /// Matches a resume against a job description and suggests resume fixes.
  /// The analysis is saved to the student's history.
  Future<MatchResult> matchResume(
    Session session,
    String role,
    String resume,
    String jobDescription,
  ) async {
    final result = await CareerService.matchResume(
      role,
      resume,
      jobDescription,
    );
    await SavedAnalysis.db.insertRow(
      session,
      SavedAnalysis(
        role: role.trim().isEmpty ? 'General role' : role.trim(),
        score: result.score,
        matchedSkills: result.matchedSkills.join(', '),
        missingSkills: result.missingSkills.join(', '),
        createdAt: DateTime.now(),
      ),
    );
    return result;
  }

  /// Interview practice questions for a role and level.
  Future<List<InterviewQuestion>> interviewQuestions(
    Session session,
    String role,
    String level,
    int count,
  ) {
    return CareerService.interviewQuestions(role, level, count);
  }

  /// Scores a practice answer and returns strengths, gaps and a stronger
  /// version of the answer.
  Future<AnswerFeedback> evaluateAnswer(
    Session session,
    String role,
    String question,
    String answer,
    List<String> idealPoints,
  ) {
    return CareerService.evaluateAnswer(role, question, answer, idealPoints);
  }

  /// Past resume-match analyses, newest first.
  Future<List<SavedAnalysis>> listAnalyses(Session session) {
    return SavedAnalysis.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }
}
