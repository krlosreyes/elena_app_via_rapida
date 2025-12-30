import 'package:elena_app_via_rapida/core/onboarding/onboarding_providers.dart';

import 'package:flutter/material.dart';
import 'onboarding_profile.dart';
import 'onboarding_storage.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  ElenaGoal? _goal;
  ExperienceLevel? _experience;
  int _fastingHours = 16;

  bool get _isValid =>
      _goal != null && _experience != null && _fastingHours > 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bienvenid@')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              "¿Qué quieres lograr con Elena?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _goalOption(ElenaGoal.fatLoss, "Perder grasa"),
            _goalOption(ElenaGoal.health, "Mejorar mi salud"),
            _goalOption(ElenaGoal.consistency, "Crear constancia"),
            const Divider(height: 32),

            const Text(
              "¿Cuál es tu nivel de experiencia?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _experienceOption(ExperienceLevel.beginner, "Principiante"),
            _experienceOption(ExperienceLevel.intermediate, "Intermedio"),
            _experienceOption(ExperienceLevel.advanced, "Avanzado"),
            const Divider(height: 32),

            const Text(
              "¿Cuántas horas de ayuno te gustaría intentar?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Slider(
              min: 12,
              max: 20,
              divisions: 8,
              value: _fastingHours.toDouble(),
              label: "$_fastingHours h",
              onChanged: (v) => setState(() => _fastingHours = v.round()),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _isValid ? _finishOnboarding : null,
              child: const Text("Comenzar con Elena"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _goalOption(ElenaGoal goal, String label) {
    return RadioListTile<ElenaGoal>(
      value: goal,
      groupValue: _goal,
      title: Text(label),
      onChanged: (v) => setState(() => _goal = v),
    );
  }

  Widget _experienceOption(ExperienceLevel level, String label) {
    return RadioListTile<ExperienceLevel>(
      value: level,
      groupValue: _experience,
      title: Text(label),
      onChanged: (v) => setState(() => _experience = v),
    );
  }

  void _finishOnboarding() async {
    final profile = OnboardingProfile(
      goal: _goal!,
      fastingPreferenceHours: _fastingHours,
      experienceLevel: _experience!,
    );

    await OnboardingStorage.save(profile);

    // 🔑 ÚNICA acción necesaria
    ref.read(onboardingProfileProvider.notifier).state = profile;

    // ❌ NO Navigator
  }
}
