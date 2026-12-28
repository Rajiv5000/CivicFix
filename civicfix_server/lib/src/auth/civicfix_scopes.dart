import 'package:serverpod/serverpod.dart';

class CivicFixScope extends Scope {
  const CivicFixScope(String super.name);

  static const admin = CivicFixScope('civicfix.admin');
}
