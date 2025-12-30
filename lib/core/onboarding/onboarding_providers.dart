import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'onboarding_profile.dart';

/// Fuente única de verdad del perfil de onboarding.
/// NULL = onboarding no completado.
final onboardingProfileProvider = StateProvider<OnboardingProfile?>(
  (ref) => null,
);
