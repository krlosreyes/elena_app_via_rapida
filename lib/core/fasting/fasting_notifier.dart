import 'package:elena_app_via_rapida/core/fasting/fasting_session.dart';
import 'package:elena_app_via_rapida/core/fasting/fasting_sessions_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'fasting_state.dart';
import 'fasting_storage.dart';

class FastingNotifier extends StateNotifier<FastingState> {
  final Ref ref;

  FastingNotifier(this.ref) : super(FastingState.initial());

  void startFasting() {
    state = FastingState(isFasting: true, startedAt: DateTime.now());
  }

  Future<void> endFasting() async {
    final startedAt = state.startedAt;
    if (startedAt == null) return;

    await FastingStorage.saveSession(
      FastingSession(startedAt: startedAt, endedAt: DateTime.now()),
    );

    // 🔁 invalidar sesiones
    ref.invalidate(fastingSessionsProvider);

    state = FastingState.initial();

    state = FastingState.initial();
  }
}
