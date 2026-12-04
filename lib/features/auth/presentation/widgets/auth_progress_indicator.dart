import 'package:flutter/material.dart';

class AuthProgressIndicator extends StatelessWidget {
  const AuthProgressIndicator({
    required this.progress,
    this.size = 36,
    this.strokeWidth = 4,
    this.showPercentage = true,
    super.key,
  });

  /// Progress value between 0.0 and 1.0.
  final double progress;
  final double size;
  final double strokeWidth;
  final bool showPercentage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final normalizedProgress = progress.clamp(0.0, 1.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showPercentage) ...[
          Text(
            '${(normalizedProgress * 100).round()}%',
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 6),
        ],
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            value: normalizedProgress,
            strokeWidth: strokeWidth,
            strokeCap: StrokeCap.round,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
