import 'package:elena_app_via_rapida/core/onboarding/onboarding_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'onboarding_profile.dart';
import 'onboarding_storage.dart';

final onboardingBootstrapProvider = FutureProvider<OnboardingProfile?>((
  ref,
) async {
  final profile = await OnboardingStorage.load();
  if (profile != null) {
    ref.read(onboardingProfileProvider.notifier).state = profile;
  }
  return profile;
});
