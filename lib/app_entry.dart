import 'package:elena_app_via_rapida/core/onboarding/onboarding_bootstrap_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:elena_app_via_rapida/core/onboarding/onboarding_providers.dart';

import 'core/onboarding/onboarding_screen.dart';
import 'main.dart'; // HomeScreen

class AppEntry extends ConsumerWidget {
  const AppEntry({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bootstrap = ref.watch(onboardingBootstrapProvider);

    return bootstrap.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Error: $e'))),
      data: (_) {
        final profile = ref.watch(onboardingProfileProvider);

        if (profile == null) {
          return const OnboardingScreen();
        }

        return const HomeScreen();
      },
    );
  }
}
