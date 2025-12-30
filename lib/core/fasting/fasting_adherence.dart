import 'fasting_session.dart';

/// Métrica simple y honesta.
/// Cuenta cuántos días de los últimos 7
/// hubo al menos una sesión válida.
int calculateWeeklyAdherence(List<FastingSession> sessions, DateTime now) {
  final start = now.subtract(const Duration(days: 7));

  final daysWithSession = <String>{};

  for (final s in sessions) {
    if (s.endedAt.isAfter(start)) {
      final key = "${s.endedAt.year}-${s.endedAt.month}-${s.endedAt.day}";
      daysWithSession.add(key);
    }
  }

  return daysWithSession.length.clamp(0, 7);
}
