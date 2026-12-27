/// Dynamic moving watermark overlay configuration (student name + full phone).
class WatermarkPosition {
  const WatermarkPosition({
    required this.dx,
    required this.dy,
    required this.label,
    required this.nextChangeInSeconds,
  });

  /// Normalized horizontal fraction `[0.05..0.75]`.
  final double dx;

  /// Normalized vertical fraction `[0.05..0.85]`.
  final double dy;
  final String label;
  final int nextChangeInSeconds;
}

