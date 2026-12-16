// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:rozgar_saathi_client/rozgar_saathi_client.dart';

import '../client.dart';

/// Job application tracker backed by the Serverpod PostgreSQL database.
class TrackerScreen extends StatefulWidget {
  const TrackerScreen({super.key});

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  static const _statuses = [
    'Saved',
    'Applied',
    'Interview',
    'Offer',
    'Rejected',
  ];
  final _companyController = TextEditingController();
  final _roleController = TextEditingController();
  final _linkController = TextEditingController();
  String _status = 'Applied';
  List<JobApplication> _applications = [];
  TrackerStats? _stats;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final applications = await client.tracker.listApplications();
      final stats = await client.tracker.stats();
      setState(() {
        _applications = applications;
        _stats = stats;
        _error = null;
      });
    } catch (e) {
      setState(() => _error = 'Could not reach the server. $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _add() async {
    final company = _companyController.text.trim();
    final role = _roleController.text.trim();
    if (company.isEmpty || role.isEmpty) return;
    try {
      await client.tracker.addApplication(
        company,
        role,
        _status,
        _linkController.text.trim(),
      );
      _companyController.clear();
      _roleController.clear();
      _linkController.clear();
      await _load();
    } catch (e) {
      setState(() => _error = 'Could not add the application. $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final stats = _stats;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Job tracker',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        const Text(
          'Kahan apply kiya, kya status hai — sab ek jagah. Data Serverpod '
          'database me save hota hai.',
        ),
        const SizedBox(height: 16),
        if (stats != null)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(label: Text('Total: ${stats.total}')),
              Chip(label: Text('Applied: ${stats.applied}')),
              Chip(label: Text('Interview: ${stats.interview}')),
              Chip(label: Text('Offer: ${stats.offer}')),
              Chip(label: Text('Rejected: ${stats.rejected}')),
            ],
          ),
        const SizedBox(height: 16),
        TextField(
          controller: _companyController,
          decoration: const InputDecoration(
            labelText: 'Company',
            hintText: 'e.g. TechNova',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _roleController,
          decoration: const InputDecoration(
            labelText: 'Role',
            hintText: 'e.g. Full Stack Developer Intern',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _linkController,
          decoration: const InputDecoration(
            labelText: 'Job link (optional)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final status in _statuses)
                    DropdownMenuItem(value: status, child: Text(status)),
                ],
                onChanged: (value) =>
                    setState(() => _status = value ?? 'Applied'),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: _add,
              icon: const Icon(Icons.add),
              label: const Text('Add karo'),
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
        if (_loading)
          const Center(child: CircularProgressIndicator())
        else if (_applications.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Abhi koi application track nahi ho rahi. Pehli application '
                'upar se add karo.',
              ),
            ),
          )
        else
          for (final application in _applications)
            Card(
              child: ListTile(
                leading: const Icon(Icons.work_outline),
                title: Text('${application.role} — ${application.company}'),
                subtitle: Text(
                  application.link == null
                      ? application.status
                      : '${application.status} • ${application.link}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButton<String>(
                      value: application.status,
                      underline: const SizedBox.shrink(),
                      items: [
                        for (final status in _statuses)
                          DropdownMenuItem(
                            value: status,
                            child: Text(status),
                          ),
                      ],
                      onChanged: (value) async {
                        if (value == null) return;
                        await client.tracker.updateStatus(
                          application.id!,
                          value,
                        );
                        await _load();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        await client.tracker.deleteApplication(application.id!);
                        await _load();
                      },
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
