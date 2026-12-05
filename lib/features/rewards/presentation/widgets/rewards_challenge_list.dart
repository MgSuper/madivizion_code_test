import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_motion.dart';
import 'package:jdonuts/core/database/app_database.dart' as db;
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_challenge_card.dart';

class RewardsChallengeList extends StatefulWidget {
  const RewardsChallengeList({super.key, required this.challenges});

  final List<db.RewardsChallenge> challenges;

  @override
  State<RewardsChallengeList> createState() => _RewardsChallengeListState();
}

class _RewardsChallengeListState extends State<RewardsChallengeList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late List<Animation<double>> _animations;

  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.challengeEntrance,
    );

    _configureAnimations();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _reduceMotion = MediaQuery.disableAnimationsOf(context);

    if (_reduceMotion) {
      _controller.value = 1;
    } else if (!_controller.isAnimating && _controller.value == 0) {
      _controller.forward();
    }
  }

  void _configureAnimations() {
    _animations = List.generate(widget.challenges.length, (index) {
      final start = (index * 0.2).clamp(0.0, 0.8);
      final end = (start + 0.45).clamp(0.0, 1.0);

      return CurvedAnimation(
        parent: _controller,
        curve: Interval(start, end, curve: AppMotion.entranceCurve),
      );
    });
  }

  @override
  void didUpdateWidget(covariant RewardsChallengeList oldWidget) {
    super.didUpdateWidget(oldWidget);

    final oldIds = oldWidget.challenges.map((item) => item.id).toList();
    final newIds = widget.challenges.map((item) => item.id).toList();

    if (oldIds.toString() != newIds.toString()) {
      _controller.reset();
      _configureAnimations();

      if (_reduceMotion) {
        _controller.value = 1;
      } else {
        _controller.forward();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.challenges.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(child: Text(context.l10n.noChallengesAvailable)),
      );
    }

    return Column(
      children: List.generate(widget.challenges.length, (index) {
        final animation = _animations[index];

        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            return Opacity(
              opacity: animation.value,
              child: Transform.translate(
                offset: Offset(0, 20 * (1 - animation.value)),
                child: child,
              ),
            );
          },
          child: RewardsChallengeCard(challenge: widget.challenges[index]),
        );
      }),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
