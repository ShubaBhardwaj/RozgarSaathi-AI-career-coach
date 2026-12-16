// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:rozgar_saathi_client/rozgar_saathi_client.dart';

import '../client.dart';

/// Interview practice: role-wise questions, write your answer, get scored
/// feedback with a stronger version of your answer.
class InterviewScreen extends StatefulWidget {
  const InterviewScreen({super.key});

  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen> {
  static const _roles = [
    'React Native Developer',
    'Frontend Developer',
    'Backend Developer',
    'Full Stack Developer',
    'AI / RAG Developer',
  ];
  String _role = _roles[3];
  String _level = 'Fresher';
  List<InterviewQuestion> _questions = [];
  final Map<int, TextEditingController> _answerControllers = {};
  final Map<int, AnswerFeedback> _feedback = {};
  final Set<int> _evaluating = {};
  String? _error;
  bool _loading = false;

  Future<void> _loadQuestions() async {
    setState(() {
      _loading = true;
      _error = null;
      _feedback.clear();
    });
    try {
      final questions = await client.career.interviewQuestions(
        _role,
        _level,
        5,
      );
      setState(() {
        _questions = questions;
        for (var i = 0; i < questions.length; i++) {
          _answerControllers[i] ??= TextEditingController();
        }
      });
    } catch (e) {
      setState(() => _error = 'Could not reach the server. $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _evaluate(int index) async {
    final answer = _answerControllers[index]?.text.trim() ?? '';
    if (answer.length < 30) {
      setState(
        () => _error =
            'Answer thoda detail me likho — kam se kam 2-3 '
            'lines, taaki feedback sahi mile.',
      );
      return;
    }
    setState(() {
      _evaluating.add(index);
      _error = null;
    });
    try {
      final question = _questions[index];
      final feedback = await client.career.evaluateAnswer(
        _role,
        question.question,
        answer,
        question.idealPoints,
      );
      setState(() => _feedback[index] = feedback);
    } catch (e) {
      setState(() => _error = 'Could not reach the server. $e');
    } finally {
      if (mounted) setState(() => _evaluating.remove(index));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Interview practice',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        const Text(
          'Role chuno, 5 sawal milenge — technical, project aur HR mix. '
          'Har sawal ka answer apne words me likho, RozgarSaathi score, '
          'strengths, gaps aur tumhare answer ka stronger version dega.',
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final role in _roles)
              ChoiceChip(
                label: Text(role),
                selected: _role == role,
                onSelected: (_) => setState(() => _role = role),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Fresher', label: Text('Fresher')),
                ButtonSegment(
                  value: 'Intermediate',
                  label: Text('Intermediate'),
                ),
              ],
              selected: {_level},
              onSelectionChanged: (s) => setState(() => _level = s.first),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: _loading ? null : _loadQuestions,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.record_voice_over),
                label: const Text('Sawal lao'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (_error != null)
          Card(
            color: colors.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(_error!),
            ),
          ),
        for (var i = 0; i < _questions.length; i++) _questionCard(i),
      ],
    );
  }

  Widget _questionCard(int index) {
    final question = _questions[index];
    final feedback = _feedback[index];
    final evaluating = _evaluating.contains(index);
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Chip(
                  label: Text(question.category),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 8),
                Text('Q${index + 1} of ${_questions.length}'),
                const Spacer(),
                if (feedback != null)
                  Chip(
                    label: Text('Score: ${feedback.score}/100'),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              question.question,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lightbulb_outline, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text('Hint: ${question.hint}')),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _answerControllers[index],
              minLines: 3,
              maxLines: 7,
              decoration: const InputDecoration(
                labelText: 'Tumhara answer',
                hintText:
                    'Apne words me likho — definition, kaise kaam '
                    'karta hai, apne project ka example...',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: evaluating ? null : () => _evaluate(index),
              icon: evaluating
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.rate_review),
              label: const Text('Feedback do'),
            ),
            if (feedback != null) ...[
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: feedback.score / 100,
                minHeight: 8,
              ),
              const SizedBox(height: 12),
              Text(
                'Strengths',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              for (final s in feedback.strengths) Text('• $s'),
              const SizedBox(height: 8),
              Text('Gaps', style: Theme.of(context).textTheme.titleSmall),
              for (final g in feedback.gaps) Text('• $g'),
              const SizedBox(height: 8),
              Text(
                'Stronger version — aise bolo',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 4),
              SelectableText(feedback.improvedAnswer),
            ],
          ],
        ),
      ),
    );
  }
}
