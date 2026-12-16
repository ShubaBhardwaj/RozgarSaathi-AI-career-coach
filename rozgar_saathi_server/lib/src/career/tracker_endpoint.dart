import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Job application tracker backed by the PostgreSQL `job_application`
/// table. Accessed from Flutter as `client.tracker`.
class TrackerEndpoint extends Endpoint {
  /// All tracked applications, newest first.
  Future<List<JobApplication>> listApplications(Session session) {
    return JobApplication.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Adds an application to the tracker.
  Future<JobApplication> addApplication(
    Session session,
    String company,
    String role,
    String status,
    String? link,
  ) {
    return JobApplication.db.insertRow(
      session,
      JobApplication(
        company: company.trim(),
        role: role.trim(),
        status: status,
        link: (link == null || link.trim().isEmpty) ? null : link.trim(),
        createdAt: DateTime.now(),
      ),
    );
  }

  /// Updates the status of one application.
  Future<JobApplication?> updateStatus(
    Session session,
    int id,
    String status,
  ) async {
    final application = await JobApplication.db.findById(session, id);
    if (application == null) return null;
    application.status = status;
    return JobApplication.db.updateRow(session, application);
  }

  /// Deletes one application. Returns true when a row was removed.
  Future<bool> deleteApplication(Session session, int id) async {
    final deleted = await JobApplication.db.deleteWhere(
      session,
      where: (t) => t.id.equals(id),
    );
    return deleted.isNotEmpty;
  }

  /// Counts by status for the tracker header.
  Future<TrackerStats> stats(Session session) async {
    final all = await JobApplication.db.find(session);
    int count(String status) => all.where((a) => a.status == status).length;
    return TrackerStats(
      total: all.length,
      applied: count('Applied'),
      interview: count('Interview'),
      offer: count('Offer'),
      rejected: count('Rejected'),
    );
  }
}
