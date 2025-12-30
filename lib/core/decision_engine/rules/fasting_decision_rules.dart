import '../models/decision_action.dart';
import '../models/decision_reason.dart';
import '../models/decision_context.dart';
import 'fasting_stage_resolver.dart';

/// Reglas deterministas para ayuno (V1).
/// Un objetivo: devolver una sola acción principal.
class FastingDecisionRules {
  static DecisionAction decide(
    ElenaDecisionContext ctx,
    List<DecisionReason> reasons,
  ) {
    if (ctx.isFasting) {
      final elapsed = ctx.elapsedFasting;
      final stage = resolveFastingStage(elapsed);

      reasons.add(
        DecisionReason("Llevas ${elapsed.inHours}h de ayuno (${stage.name})."),
      );

      if (elapsed.inHours >= ctx.targetFastingHours) {
        reasons.add(const DecisionReason("Has cumplido tu objetivo de ayuno."));
        return const DecisionAction(
          type: DecisionActionType.endFasting,
          label: "Finaliza el ayuno con una comida consciente",
        );
      }

      final remaining = ctx.targetFastingHours - elapsed.inHours;
      reasons.add(DecisionReason("Te faltan ~${remaining}h para tu objetivo."));

      return DecisionAction(
        type: DecisionActionType.continueFasting,
        label: "Continúa el ayuno",
        suggestedDuration: Duration(hours: remaining),
      );
    }

    reasons.add(const DecisionReason("Actualmente no estás en ayuno."));

    return const DecisionAction(
      type: DecisionActionType.startFasting,
      label: "Inicia un nuevo ayuno hoy",
    );
  }
}
