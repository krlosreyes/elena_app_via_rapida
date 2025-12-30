import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'fasting_providers.dart';

class FastingActions {
  static void startFasting(WidgetRef ref) {
    ref.read(fastingProvider.notifier).startFasting();
  }

  static Future<void> endFasting(WidgetRef ref) async {
    await ref.read(fastingProvider.notifier).endFasting();
  }
}
