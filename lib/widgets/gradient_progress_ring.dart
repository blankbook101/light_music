import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The signature circular progress ring that wraps the album art on the
/// now-playing card. Draws a dim background track plus a coral-to-amber
/// gradient arc representing playback progress (0.0 - 1.0).
class GradientProgressRing extends StatelessWidget {
  final double progress;
  final double size;
  final double strokeWidth;
  final Widget child;

  const GradientProgressRing({
    super.key,
    required this.progress,
    required this.child,
    this.size = 172,
    this.strokeWidth = 6,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _RingPainter(progress: progress, strokeWidth: strokeWidth),
          ),
          child,
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  _RingPainter({required this.progress, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final bgPaint = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, bgPaint);

    final clamped = progress.clamp(0.0, 1.0);
    if (clamped <= 0) return;

    const gradient = SweepGradient(
      colors: [AppColors.accent1, AppColors.accent2],
      transform: GradientRotation(-pi / 2),
    );
    final fgPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, -pi / 2, 2 * pi * clamped, false, fgPaint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
