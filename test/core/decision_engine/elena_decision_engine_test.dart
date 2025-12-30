import 'package:flutter_test/flutter_test.dart';

import 'package:elena_app_via_rapida/core/decision_engine/elena_decision_engine.dart';
import 'package:elena_app_via_rapida/core/decision_engine/models/decision_context.dart';
import 'package:elena_app_via_rapida/core/decision_engine/models/decision_action.dart';

void main() {
  group('ElenaDecisionEngine - Ayuno', () {
    test('Cuando NO está ayunando, Elena recomienda iniciar ayuno', () {
      final engine = ElenaDecisionEngine();

      final ctx = ElenaDecisionContext(
        isFasting: false,
        fastingStartedAt: null,
        now: DateTime(2025, 1, 1, 8, 0),
        targetFastingHours: 16,
        adherenceLast7d: 3,
      );

      final packet = engine.decide(ctx);

      expect(packet.primaryAction.type, DecisionActionType.startFasting);

      expect(packet.reasons.isNotEmpty, true);
    });
    test(
      'Cuando está ayunando y NO ha cumplido el objetivo, Elena recomienda continuar',
      () {
        final engine = ElenaDecisionEngine();

        final ctx = ElenaDecisionContext(
          isFasting: true,
          fastingStartedAt: DateTime(2025, 1, 1, 0, 0),
          now: DateTime(2025, 1, 1, 10, 0), // 10h
          targetFastingHours: 16,
          adherenceLast7d: 5,
        );

        final packet = engine.decide(ctx);

        expect(packet.primaryAction.type, DecisionActionType.continueFasting);

        expect(packet.primaryAction.suggestedDuration != null, true);
      },
    );
    test('Cuando cumple el objetivo de ayuno, Elena recomienda finalizar', () {
      final engine = ElenaDecisionEngine();

      final ctx = ElenaDecisionContext(
        isFasting: true,
        fastingStartedAt: DateTime(2025, 1, 1, 0, 0),
        now: DateTime(2025, 1, 1, 17, 0), // 17h
        targetFastingHours: 16,
        adherenceLast7d: 6,
      );

      final packet = engine.decide(ctx);

      expect(packet.primaryAction.type, DecisionActionType.endFasting);

      expect(packet.reasons.any((r) => r.message.contains('cumplido')), true);
    });
    test(
      'Con el mismo contexto, Elena genera la MISMA decisión (determinismo)',
      () {
        final engine = ElenaDecisionEngine();

        final ctx = ElenaDecisionContext(
          isFasting: true,
          fastingStartedAt: DateTime(2025, 1, 1, 0, 0),
          now: DateTime(2025, 1, 1, 12, 0),
          targetFastingHours: 16,
          adherenceLast7d: 4,
        );

        final packet1 = engine.decide(ctx);
        final packet2 = engine.decide(ctx);

        expect(packet1.decisionId, packet2.decisionId);
        expect(packet1.primaryAction.type, packet2.primaryAction.type);
      },
    );
  });
}
