import 'dart:math';

import '../entities/watermark_position.dart';

/// Generates randomized watermark positions jumping every 10–15 seconds.
class WatermarkLogic {
  WatermarkLogic({Random? random}) : _random = random ?? Random();

  final Random _random;

  WatermarkPosition nextPosition({
    required String studentName,
    required String fullPhone,
  }) {
    return WatermarkPosition(
      dx: 0.05 + _random.nextDouble() * 0.70,
      dy: 0.05 + _random.nextDouble() * 0.80,
      label: '$studentName\n$fullPhone',
      nextChangeInSeconds: 10 + _random.nextInt(6),
    );
  }
}

