import 'package:rozgar_saathi_server/src/career/career_service.dart';
import 'package:test/test.dart';

const resume =
    'Full Stack Developer. Skills: JavaScript, TypeScript, React, '
    'Node.js, Express, PostgreSQL, Redis, Docker, Git. Built TSUMUGU, a '
    'real-time app with Socket.io. UniHub RAG assistant using Gemini API '
    'and vector databases, won 1st prize at a hackathon. REST APIs, '
    'GitHub: github.com/ShubaBhardwaj';

const jd =
    'Hiring Full Stack Developer (Fresher): JavaScript, TypeScript, '
    'React, Node.js, Express, PostgreSQL, REST APIs, Git, Docker, AWS, '
    'GraphQL, Jest testing, problem solving, communication. AI APIs and '
    'RAG experience is a plus.';

void main() {
  group('CareerService offline engine', () {
    test('matchResume scores and finds matched/missing skills', () async {
      final result = await CareerService.matchResume(
        'Full Stack Developer',
        resume,
        jd,
      );
      expect(result.score, inInclusiveRange(40, 98));
      expect(result.matchedSkills, contains('React'));
      expect(result.missingSkills, contains('AWS'));
      expect(result.improvements, isNotEmpty);
      expect(result.improvedSummary, isNotEmpty);
    });

    test('interviewQuestions returns role questions with an HR mix', () async {
      final questions = await CareerService.interviewQuestions(
        'Full Stack Developer',
        'Fresher',
        5,
      );
      expect(questions.length, 5);
      expect(questions.any((q) => q.category == 'HR'), isTrue);
      for (final q in questions) {
        expect(q.question, isNotEmpty);
        expect(q.idealPoints, isNotEmpty);
      }
    });

    test('evaluateAnswer rewards coverage and examples', () async {
      final weak = await CareerService.evaluateAnswer(
        'Backend Developer',
        'How do you secure an API?',
        'Use login.',
        ['authentication', 'password hashing', 'rate limiting'],
      );
      final strong = await CareerService.evaluateAnswer(
        'Backend Developer',
        'How do you secure an API?',
        'I secure APIs with authentication using JWT, password hashing '
            'with bcrypt, rate limiting, input validation and HTTPS. In '
            'my project TSUMUGU I built this end to end and it handled '
            '500+ requests in testing without issues.',
        ['authentication', 'password hashing', 'rate limiting'],
      );
      expect(strong.score, greaterThan(weak.score));
      expect(strong.strengths, isNotEmpty);
      expect(strong.improvedAnswer, isNotEmpty);
    });
  });
}
