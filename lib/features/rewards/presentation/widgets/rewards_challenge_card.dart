import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_motion.dart';
import 'package:jdonuts/core/database/app_database.dart' as db;

class RewardsChallengeCard extends StatelessWidget {
  const RewardsChallengeCard({super.key, required this.challenge});

  final db.RewardsChallenge challenge;

  static const Color pink = Color(0xFFE85B91);
  static const Color darkText = Color(0xFF34313B);

  @override
  Widget build(BuildContext context) {
    final target = challenge.targetProgress;
    final current = challenge.currentProgress;
    final isComplete = target > 0 && current >= target;

    final progress = target > 0 ? (current / target).clamp(0.0, 1.0) : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _ChallengeImage(
            imageAsset: challenge.imageAsset,
            type: challenge.type,
            current: current,
            target: target,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  challenge.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: darkText,
                  ),
                ),
                if (challenge.description?.isNotEmpty ?? false) ...[
                  const SizedBox(height: 3),
                  Text(
                    challenge.description!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                  ),
                ],
                const SizedBox(height: 9),
                Text(
                  '$current/$target',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                _ChallengeProgressBar(progress: progress),
                const SizedBox(height: 9),
                Row(
                  children: [
                    _EarnButton(isComplete: isComplete),
                    const SizedBox(width: 12),
                    Text(
                      '${challenge.rewardPoints} pts',
                      style: const TextStyle(
                        fontSize: 12,
                        color: darkText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeImage extends StatelessWidget {
  const _ChallengeImage({
    required this.imageAsset,
    required this.type,
    required this.current,
    required this.target,
  });

  final String imageAsset;
  final String type;
  final int current;
  final int target;

  @override
  Widget build(BuildContext context) {
    final progress = target > 0 ? (current / target).clamp(0.0, 1.0) : 0.0;

    return SizedBox(
      width: 100,
      height: 100,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: progress),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, animatedProgress, child) {
          return CustomPaint(
            painter: _ChallengeArtworkPainter(
              progress: animatedProgress,
              isDonut: type == 'donut',
            ),
            child: Center(child: child),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(19),
          child: Image.asset(
            imageAsset,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.image_not_supported_outlined,
                size: 32,
                color: Colors.grey,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ChallengeArtworkPainter extends CustomPainter {
  const _ChallengeArtworkPainter({
    required this.progress,
    required this.isDonut,
  });

  final double progress;
  final bool isDonut;

  static const pink = Color(0xFFE85B91);
  static const background = Color(0xFFFCE5ED);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 5;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    if (isDonut) {
      const segmentCount = 4;
      const segmentSweep = 1.25;
      const segmentGap = 0.32;
      const startAngle = -1.95;

      for (var i = 0; i < segmentCount; i++) {
        final segmentStart = startAngle + i * (segmentSweep + segmentGap);

        final segmentProgress = (progress * segmentCount - i).clamp(0.0, 1.0);

        paint.color = background;
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          segmentStart,
          segmentSweep,
          false,
          paint,
        );

        if (segmentProgress > 0) {
          paint.color = pink;
          canvas.drawArc(
            Rect.fromCircle(center: center, radius: radius),
            segmentStart,
            segmentSweep * segmentProgress,
            false,
            paint,
          );
        }
      }
    } else {
      paint.color = background;
      canvas.drawCircle(center, radius, paint);

      paint.color = pink;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -1.5708,
        6.2832 * progress,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ChallengeArtworkPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.isDonut != isDonut;
  }
}

class _ChallengeProgressBar extends StatelessWidget {
  const _ChallengeProgressBar({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: progress),
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) {
          return LinearProgressIndicator(
            value: value,
            minHeight: 7,
            backgroundColor: const Color(0xFFFCE5ED),
            valueColor: const AlwaysStoppedAnimation(RewardsChallengeCard.pink),
          );
        },
      ),
    );
  }
}

class _EarnButton extends StatelessWidget {
  const _EarnButton({required this.isComplete});

  final bool isComplete;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return TweenAnimationBuilder<double>(
      tween: isComplete && !reduceMotion
          ? Tween(begin: 0.85, end: 1.0)
          : Tween(begin: 1.0, end: 1.0),
      duration: reduceMotion ? Duration.zero : AppMotion.earnAttention,
      curve: Curves.easeOutCubic,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: ElevatedButton(
        onPressed: isComplete ? () {} : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: RewardsChallengeCard.pink,
          disabledBackgroundColor: Colors.grey.shade200,
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: const Text(
          'EARN',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
