import 'package:elena_app_via_rapida/app_entry.dart';
import 'package:elena_app_via_rapida/core/fasting/fasting_providers.dart';
import 'package:elena_app_via_rapida/core/fasting/fasting_sessions_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/decision_engine/elena_decision_engine.dart';
import 'core/decision_engine/models/decision_context.dart';
import 'core/decision_engine/models/decision_action.dart';

import 'core/fasting/fasting_actions.dart';
import 'core/fasting/fasting_adherence.dart';

import 'core/feedback/feedback_resolver.dart';

import 'package:elena_app_via_rapida/core/onboarding/onboarding_providers.dart';

void main() {
  runApp(const ProviderScope(child: ElenaApp()));
}

class ElenaApp extends StatelessWidget {
  const ElenaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Elena (Vía Rápida)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const AppEntry(),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Future<void> _executeAction(DecisionAction action) async {
    // ⬅️ sesiones antes (desde provider)
    final sessionsBefore = ref.read(fastingSessionsProvider).value ?? [];

    final adherenceBefore = calculateWeeklyAdherence(
      sessionsBefore,
      DateTime.now(),
    );

    switch (action.type) {
      case DecisionActionType.startFasting:
        FastingActions.startFasting(ref);
        break;

      case DecisionActionType.endFasting:
        await FastingActions.endFasting(ref);
        break;

      case DecisionActionType.continueFasting:
        break;
    }

    // ⬅️ sesiones después (provider ya se invalida solo)
    final sessionsAfter = ref.read(fastingSessionsProvider).value ?? [];

    final adherenceAfter = calculateWeeklyAdherence(
      sessionsAfter,
      DateTime.now(),
    );

    final feedback = resolveFeedback(
      actionType: action.type,
      adherenceBefore: adherenceBefore,
      adherenceAfter: adherenceAfter,
      isFastingNow: ref.read(fastingProvider).isFasting,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${feedback.title} — ${feedback.message}"),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(onboardingProfileProvider);
    final fastingState = ref.watch(fastingProvider);
    final sessionsAsync = ref.watch(fastingSessionsProvider);

    if (profile == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return sessionsAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) =>
          Scaffold(body: Center(child: Text('Error cargando sesiones: $e'))),
      data: (sessions) {
        final adherence = calculateWeeklyAdherence(sessions, DateTime.now());

        final decisionEngine = ElenaDecisionEngine();

        final ctx = ElenaDecisionContext(
          isFasting: fastingState.isFasting,
          fastingStartedAt: fastingState.startedAt,
          now: DateTime.now(),
          targetFastingHours: profile.fastingPreferenceHours,
          adherenceLast7d: adherence,
        );

        final packet = decisionEngine.decide(ctx);

        return Scaffold(
          appBar: AppBar(title: const Text('Elena - Core')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Acción recomendada",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  packet.primaryAction.label,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text("Adherencia semanal: $adherence / 7"),
                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () async {
                    await _executeAction(packet.primaryAction);
                  },
                  child: Text(packet.primaryAction.label),
                ),

                if (fastingState.isFasting)
                  TextButton(
                    onPressed: () => FastingActions.endFasting(ref),
                    child: const Text("Finalizar ayuno (DEV)"),
                  ),

                const Divider(height: 32),
                ...packet.reasons.map((r) => Text("• ${r.message}")),
              ],
            ),
          ),
        );
      },
    );
  }
}
