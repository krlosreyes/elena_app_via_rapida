import '../decision_engine/models/decision_action.dart';
import 'action_feedback.dart';

ActionFeedback resolveFeedback({
  required DecisionActionType actionType,
  required int adherenceBefore,
  required int adherenceAfter,
  required bool isFastingNow,
}) {
  // Caso: iniciar ayuno
  if (actionType == DecisionActionType.startFasting) {
    return const ActionFeedback(
      title: "Buen comienzo",
      message: "Iniciaste tu ayuno. Vamos paso a paso.",
      tone: FeedbackTone.encouraging,
    );
  }

  // Caso: continuar ayuno
  if (actionType == DecisionActionType.continueFasting) {
    return const ActionFeedback(
      title: "Vas bien",
      message: "Mantener el rumbo también cuenta.",
      tone: FeedbackTone.neutral,
    );
  }

  // Caso: finalizar ayuno
  if (actionType == DecisionActionType.endFasting) {
    if (adherenceAfter > adherenceBefore) {
      return ActionFeedback(
        title: "Constancia sumada",
        message: "Hoy ya cuenta. Llevas $adherenceAfter de 7 días esta semana.",
        tone: FeedbackTone.positive,
      );
    }

    return const ActionFeedback(
      title: "Ayuno cerrado",
      message:
          "Buen cierre. Mañana tendrás otra oportunidad para sumar constancia.",
      tone: FeedbackTone.neutral,
    );
  }

  // Fallback (no debería pasar)
  return const ActionFeedback(
    title: "",
    message: "",
    tone: FeedbackTone.neutral,
  );
}
