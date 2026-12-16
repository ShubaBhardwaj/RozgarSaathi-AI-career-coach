// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:rozgar_saathi_client/rozgar_saathi_client.dart';

import '../client.dart';

const sampleResume =
    'Shubham Bhardwaj — Full Stack Developer. Skills: JavaScript, '
    'TypeScript, React, React Native, Node.js, Express, PostgreSQL, '
    'MongoDB, Redis, Socket.io, Docker, Git, GitHub Actions. '
    'Projects: TSUMUGU, a real-time collaboration app built with React '
    'Native, Node.js and Socket.io with Redis pub/sub. UniHub, a '
    'multimodal RAG academic assistant using Gemini API, vector '
    'databases and LangChain — won 1st prize at GDG TechSprint Hackathon. '
    'Experience with REST APIs, JWT authentication and CI/CD pipelines. '
    'GitHub: github.com/ShubaBhardwaj';

const sampleJd =
    'We are hiring a Full Stack Developer (Fresher). Requirements: '
    'JavaScript, TypeScript, React, Node.js, Express, PostgreSQL, REST '
    'APIs, Git, Docker, Redis, AWS, GraphQL, unit testing with Jest, '
    'strong problem solving and communication skills. Experience with '
    'AI APIs, LLMs or RAG pipelines is a big plus. You will build and '
    'ship web features end to end with the product team.';

/// Paste resume + job description, get a match score and resume fixes.
class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key});

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  final _roleController = TextEditingController();
  final _resumeController = TextEditingController();
  final _jdController = TextEditingController();
  MatchResult? _result;
  String? _error;
  bool _loading = false;

  Future<void> _match() async {
    if (_resumeController.text.trim().length < 50 ||
        _jdController.text.trim().length < 50) {
      setState(
        () => _error =
            'Resume aur job description dono paste karo — '
            'dono kam se kam ek paragraph hone chahiye.',
      );
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await client.career.matchResume(
        _roleController.text.trim(),
        _resumeController.text.trim(),
        _jdController.text.trim(),
      );
      setState(() => _result = result);
    } catch (e) {
      setState(() => _error = 'Could not reach the server. $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final result = _result;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Resume vs Job Description',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        const Text(
          'Apna resume aur job ki description paste karo. RozgarSaathi '
          'match score, missing skills aur resume theek karne ke fixes '
          'dega — isi job ke hisaab se.',
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _roleController,
          decoration: const InputDecoration(
            labelText: 'Role',
            hintText: 'e.g. Full Stack Developer (Fresher)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _resumeController,
          minLines: 5,
          maxLines: 9,
          decoration: const InputDecoration(
            labelText: 'Your resume (paste text)',
            hintText: 'Skills, projects, experience...',
            border: OutlineInputBorder(),
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _jdController,
          minLines: 5,
          maxLines: 9,
          decoration: const InputDecoration(
            labelText: 'Job description (paste text)',
            hintText: 'Requirements, skills, responsibilities...',
            border: OutlineInputBorder(),
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: _loading ? null : _match,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.fact_check),
                label: Text(_loading ? 'Match kar raha hun...' : 'Match karo'),
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: () {
                _roleController.text = 'Full Stack Developer (Fresher)';
                _resumeController.text = sampleResume;
                _jdController.text = sampleJd;
              },
              child: const Text('Sample try karo'),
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
        if (result != null) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 72,
                        height: 72,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CircularProgressIndicator(
                              value: result.score / 100,
                              strokeWidth: 8,
                            ),
                            Center(
                              child: Text(
                                '${result.score}%',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Match score',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              result.score >= 75
                                  ? 'Strong match — apply karo, bas chhote fixes baki hain.'
                                  : result.score >= 50
                                  ? 'Decent match — neeche wale fixes karke apply karo.'
                                  : 'Abhi gap zyada hai — pehle missing skills par kaam karo.',
                            ),
                          ],
                        ),
                      ),
                      Chip(
                        label: Text(
                          result.engine == 'gemini'
                              ? 'Gemini AI'
                              : 'Offline engine',
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _chips('Matched skills', result.matchedSkills, colors),
                  const SizedBox(height: 12),
                  _chips('Missing skills', result.missingSkills, colors),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _listCard(context, 'Tumhari strengths', result.strengths),
          const SizedBox(height: 12),
          _listCard(context, 'Resume theek karo — fixes', result.improvements),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Improved professional summary',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Ise resume ke top par lagao — is job ke hisaab se '
                    'likha gaya hai:',
                  ),
                  const SizedBox(height: 8),
                  SelectableText(result.improvedSummary),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _chips(String title, List<String> items, ColorScheme colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        if (items.isEmpty)
          const Text('—')
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final item in items) Chip(label: Text(item))],
          ),
      ],
    );
  }

  Widget _listCard(BuildContext context, String title, List<String> items) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
