import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ComplianceRing extends StatelessWidget {
  final double percentage; // 0.0 – 1.0
  final double radius;

  const ComplianceRing({
    super.key,
    required this.percentage,
    this.radius = 40,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (percentage.clamp(0.0, 1.0) * 100).round();
    final color = pct >= 80
        ? AppColors.taken
        : pct >= 50
            ? AppColors.upcoming
            : AppColors.missed;

    return SizedBox(
      width: radius * 2,
      height: radius * 2,
      child: CustomPaint(
        painter: _RingPainter(
          percentage: percentage.clamp(0.0, 1.0),
          color: color,
          trackColor: AppColors.glassBorder,
          strokeWidth: 6,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$pct%',
                  style: TextStyle(
                      color: color,
                      fontSize: radius * 0.42,
                      fontWeight: FontWeight.w800,
                      height: 1)),
              Text('done',
                  style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: radius * 0.22,
                      height: 1.2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double percentage;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  _RingPainter({
    required this.percentage,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - strokeWidth / 2;

    // Track
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      0,
      2 * pi,
      false,
      Paint()
        ..color = trackColor
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Progress arc
    final gradient = SweepGradient(
      startAngle: -pi / 2,
      endAngle: -pi / 2 + 2 * pi * percentage,
      colors: [color.withValues(alpha: 0.6), color],
    );
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      -pi / 2,
      2 * pi * percentage,
      false,
      Paint()
        ..shader = gradient.createShader(rect)
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.percentage != percentage;
}
