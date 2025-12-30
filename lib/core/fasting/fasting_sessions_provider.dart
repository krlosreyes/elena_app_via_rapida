import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'fasting_storage.dart';
import 'fasting_session.dart';

final fastingSessionsProvider = FutureProvider<List<FastingSession>>((
  ref,
) async {
  return FastingStorage.loadSessions();
});
