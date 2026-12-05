import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jdonuts/core/extensions/l10n.dart';

class RewardsPointsCard extends StatelessWidget {
  const RewardsPointsCard({super.key, required this.points});

  final int points;

  static const int progressScale = 680000;
  static const Color pink = Color(0xFFE85B91);
  static const Color lightPink = Color(0xFFFCE5ED);

  @override
  Widget build(BuildContext context) {
    final progress = (points / progressScale).clamp(0.0, 1.0);

    return SizedBox(
      width: 200,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 1400),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return CustomPaint(
                size: const Size(210, 210),
                painter: _PointsRingPainter(progress: value),
              );
            },
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.totalPoints,
                style: const TextStyle(
                  color: pink,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: points.toDouble()),
                duration: const Duration(milliseconds: 1400),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) {
                  return FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      NumberFormat('#,##0').format(value.round()),
                      style: const TextStyle(
                        color: pink,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PointsRingPainter extends CustomPainter {
  const _PointsRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 18.0;

    final center = Offset(size.width / 2, size.height / 2);

    final radius = (size.width - strokeWidth) / 2;

    final backgroundPaint = Paint()
      ..color = const Color(0xFFEDEFF0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final progressPaint = Paint()
      ..shader = const SweepGradient(
        colors: [Color(0xFFFFA4C9), Color(0xFFE94F9B), Color(0xFFFFA4C9)],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(center, radius, backgroundPaint);

    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _PointsRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
