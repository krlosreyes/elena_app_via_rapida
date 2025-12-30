import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'fasting_notifier.dart';
import 'fasting_state.dart';

final fastingProvider = StateNotifierProvider<FastingNotifier, FastingState>(
  (ref) => FastingNotifier(ref),
);
