/// Snapshot mínimo del usuario + contexto actual.
/// No depende de Firebase ni de features. Solo datos.
class ElenaDecisionContext {
  final bool isFasting;
  final DateTime now;

  /// Si está en ayuno, cuándo inició.
  final DateTime? fastingStartedAt;

  /// Objetivo actual de ayuno en horas (p.ej. 16).
  final int targetFastingHours;

  /// Adherencia últimos 7 días (0–7).
  /// Para V1 lo usamos como proxy simple de confianza.
  final int adherenceLast7d;

  const ElenaDecisionContext({
    required this.isFasting,
    required this.now,
    required this.targetFastingHours,
    required this.adherenceLast7d,
    this.fastingStartedAt,
  });

  Duration get elapsedFasting {
    if (!isFasting || fastingStartedAt == null) {
      return Duration.zero;
    }
    return now.difference(fastingStartedAt!);
  }
}
