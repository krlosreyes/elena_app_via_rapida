/// Acciones disponibles para Elena.
/// Deben ser pocas, claras y accionables.
enum DecisionActionType { continueFasting, endFasting, startFasting }

/// Acción recomendada.
/// La UI no debe “inventar” lógica: renderiza este objeto.
class DecisionAction {
  final DecisionActionType type;

  /// Texto listo para mostrar en botón o título.
  final String label;

  /// Duración sugerida si aplica (p.ej. continuar X horas).
  final Duration? suggestedDuration;

  const DecisionAction({
    required this.type,
    required this.label,
    this.suggestedDuration,
  });
}
