/// Estado mínimo de ayuno.
/// Es deliberadamente simple para V1.
class FastingState {
  bool isFasting;
  DateTime? startedAt;

  FastingState({required this.isFasting, this.startedAt});
  factory FastingState.initial() {
    return FastingState(isFasting: false, startedAt: null);
  }
}

/// Notifier global simple (V1).
/// Luego se reemplaza por Riverpod o backend.
