/// Perfil mínimo necesario para que Elena decida algo útil.
/// Este modelo crecerá con el tiempo, pero nunca en onboarding.
class OnboardingProfile {
  final ElenaGoal goal;
  final int fastingPreferenceHours;
  final ExperienceLevel experienceLevel;

  const OnboardingProfile({
    required this.goal,
    required this.fastingPreferenceHours,
    required this.experienceLevel,
  });
}

extension OnboardingProfileMapper on OnboardingProfile {
  Map<String, dynamic> toJson() {
    return {
      'goal': goal.name,
      'fastingPreferenceHours': fastingPreferenceHours,
      'experienceLevel': experienceLevel.name,
    };
  }

  static OnboardingProfile fromJson(Map<String, dynamic> json) {
    return OnboardingProfile(
      goal: ElenaGoal.values.byName(json['goal']),
      fastingPreferenceHours: json['fastingPreferenceHours'],
      experienceLevel: ExperienceLevel.values.byName(json['experienceLevel']),
    );
  }
}

/// Objetivo principal (define el modo del motor)
enum ElenaGoal { fatLoss, health, consistency }

/// Nivel de experiencia percibido
enum ExperienceLevel { beginner, intermediate, advanced }
