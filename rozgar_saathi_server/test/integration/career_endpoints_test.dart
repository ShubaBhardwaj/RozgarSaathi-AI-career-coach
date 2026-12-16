import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given RozgarSaathi endpoints', (sessionBuilder, endpoints) {
    test('matchResume returns a scored result', () async {
      final result = await endpoints.career.matchResume(
        sessionBuilder,
        'Full Stack Developer',
        'JavaScript TypeScript React Node.js PostgreSQL Git Docker '
            'projects REST APIs',
        'Need JavaScript React Node.js PostgreSQL AWS GraphQL Git',
      );
      expect(result.score, greaterThan(0));
      expect(result.matchedSkills, contains('React'));
    });

    test('tracker add, update status and stats work', () async {
      final application = await endpoints.tracker.addApplication(
        sessionBuilder,
        'TechNova',
        'Full Stack Intern',
        'Applied',
        null,
      );
      expect(application.status, 'Applied');
      final updated = await endpoints.tracker.updateStatus(
        sessionBuilder,
        application.id!,
        'Interview',
      );
      expect(updated!.status, 'Interview');
      final stats = await endpoints.tracker.stats(sessionBuilder);
      expect(stats.interview, greaterThanOrEqualTo(1));
    });
  });
}
