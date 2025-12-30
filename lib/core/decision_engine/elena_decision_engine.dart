import 'dart:convert';

import 'models/decision_context.dart';
import 'models/decision_packet.dart';
import 'models/decision_reason.dart';
import 'rules/fasting_decision_rules.dart';
import 'version.dart';

/// Orquestador del motor.
/// En V1 solo usa reglas de ayuno.
/// En siguientes sprints agregaremos nutrición y ejercicio.
class ElenaDecisionEngine {
  ElenaDecisionPacket decide(ElenaDecisionContext context) {
    final reasons = <DecisionReason>[];

    final action = FastingDecisionRules.decide(context, reasons);

    final confidence = _calculateConfidence(context);

    // decisionId estable: sirve para logging, cache y debugging.
    final decisionId = _hashDecision(context, action.type.toString());

    return ElenaDecisionPacket(
      decisionId: decisionId,
      generatedAt: context.now,
      primaryAction: action,
      reasons: reasons,
      confidence: confidence,
      engineVersion: elenaDecisionEngineVersion,
    );
  }

  double _calculateConfidence(ElenaDecisionContext ctx) {
    // Proxy simple: adherencia semanal.
    // Nota: no es IA, es una heurística transparente.
    return (ctx.adherenceLast7d / 7).clamp(0.3, 1.0);
  }

  String _hashDecision(ElenaDecisionContext ctx, String action) {
    final raw =
        "${ctx.isFasting}-${ctx.elapsedFasting.inHours}-$action-$elenaDecisionEngineVersion";
    return base64Url.encode(utf8.encode(raw)).substring(0, 12);
  }
}
