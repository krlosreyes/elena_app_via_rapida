import 'decision_action.dart';
import 'decision_reason.dart';

/// Paquete final para UI.
/// Con esto la pantalla puede renderizar sin lógica adicional.
class ElenaDecisionPacket {
  final String decisionId;
  final DateTime generatedAt;
  final DecisionAction primaryAction;
  final List<DecisionReason> reasons;

  /// Confianza determinista (no IA): 0–1.
  final double confidence;

  final String engineVersion;

  const ElenaDecisionPacket({
    required this.decisionId,
    required this.generatedAt,
    required this.primaryAction,
    required this.reasons,
    required this.confidence,
    required this.engineVersion,
  });
}
