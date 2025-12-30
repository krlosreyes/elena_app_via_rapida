/// Etapas simples (V1).
/// Luego podremos mapear esto a tu UI metabólica.
enum FastingStage { fed, earlyFasting, fatBurning, deepFasting }

FastingStage resolveFastingStage(Duration elapsed) {
  final hours = elapsed.inHours;

  if (hours < 4) return FastingStage.fed;
  if (hours < 12) return FastingStage.earlyFasting;
  if (hours < 18) return FastingStage.fatBurning;
  return FastingStage.deepFasting;
}
