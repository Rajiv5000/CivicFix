
import 'package:serverpod/serverpod.dart';
import 'package:civicfix_server/src/generated/protocol.dart';

class AdminApplicationEndpoint extends Endpoint {
  Future<bool> submitApplication(
    Session session, {
    required String fullName,
    required String email,
    String? phone,
    required String reason,
  }) async {
    final cleanName = fullName.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanPhone = phone?.trim();
    final cleanReason = reason.trim();

    if (cleanName.length < 2 || cleanName.length > 100) {
      throw ArgumentError('Name must be between 2 and 100 characters.');
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(cleanEmail)) {
      throw ArgumentError('Please enter a valid email address.');
    }

    if (cleanPhone != null && cleanPhone.length > 25) {
      throw ArgumentError('Phone number is too long.');
    }

    if (cleanReason.length < 20 || cleanReason.length > 1500) {
      throw ArgumentError(
        'Reason must be between 20 and 1500 characters.',
      );
    }

    // Prevent multiple pending applications from the same email.
    final existing = await AdminApplication.db.find(
      session,
      where: (t) =>
          t.email.equals(cleanEmail) & t.status.equals('Pending'),
      limit: 1,
    );

    if (existing.isNotEmpty) {
  return false;
}

    final now = DateTime.now().toUtc();

    final application = AdminApplication(
      fullName: cleanName,
      email: cleanEmail,
      phone: cleanPhone == null || cleanPhone.isEmpty
          ? null
          : cleanPhone,
      reason: cleanReason,
      status: 'Pending',
      createdAt: now,
    );

   await AdminApplication.db.insertRow(session, application);
return true;
  }
}
