/// Sesión de ayuno cerrada.
/// Inmutable: una vez guardada, no se edita.
class FastingSession {
  final DateTime startedAt;
  final DateTime endedAt;

  const FastingSession({required this.startedAt, required this.endedAt});

  Duration get duration => endedAt.difference(startedAt);

  bool get isValid => duration.inMinutes >= 1; // evita ruido
}
