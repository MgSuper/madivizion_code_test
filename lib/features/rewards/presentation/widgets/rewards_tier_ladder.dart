import 'package:flutter/material.dart';

class RewardsTierLadder extends StatelessWidget {
  const RewardsTierLadder({super.key, required this.currentTier});

  final String currentTier;

  static const Color pink = Color(0xFFE85B91);
  static const Color darkText = Color(0xFF34313B);

  static const List<_Tier> _tiers = [
    _Tier(name: 'Silver', shortName: 'S', stars: 1, color: Color(0xFFB7BBC2)),
    _Tier(name: 'Gold', shortName: 'G', stars: 2, color: Color(0xFFEBC95C)),
    _Tier(name: 'Platinum', shortName: 'P', stars: 3, color: Color(0xFF79D0E5)),
  ];

  int get _currentIndex {
    final tier = currentTier.toLowerCase();

    if (tier == 'bronze') return -1;

    return _tiers.indexWhere((item) => item.name.toLowerCase() == tier);
  }

  String _description(int index, int activeIndex) {
    if (index == activeIndex) return "You're here now";
    if (index == activeIndex + 1) return 'Your next tier';
    return "You'll be here soon";
  }

  @override
  Widget build(BuildContext context) {
    final activeIndex = _currentIndex;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int index = 0; index < _tiers.length; index++) ...[
          _buildTier(
            tier: _tiers[index],
            index: index,
            activeIndex: activeIndex,
          ),
          if (index != _tiers.length - 1) _buildConnector(index, activeIndex),
        ],
      ],
    );
  }

  Widget _buildTier({
    required _Tier tier,
    required int index,
    required int activeIndex,
  }) {
    final isCurrent = index == activeIndex;
    final isReached = index <= activeIndex;

    return Row(
      children: [
        SizedBox(
          width: 44,
          height: 50,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.6, end: 1),
            duration: Duration(milliseconds: 500 + index * 180),
            curve: Curves.elasticOut,
            builder: (context, value, child) {
              return Transform.scale(scale: value, child: child);
            },
            child: Container(
              decoration: BoxDecoration(
                color: isReached
                    ? tier.color.withValues(alpha: 0.2)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: tier.color.withValues(alpha: 0.7),
                  width: isCurrent ? 2 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      tier.stars,
                      (_) => Icon(
                        Icons.star_rounded,
                        size: 10,
                        color: isReached ? tier.color : Colors.grey.shade400,
                      ),
                    ),
                  ),
                  Text(
                    tier.shortName,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: isReached ? darkText : Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tier.name,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isCurrent ? FontWeight.w800 : FontWeight.w700,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                _description(index, activeIndex),
                style: const TextStyle(fontSize: 10, color: Colors.black54),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConnector(int index, int activeIndex) {
    final isReached = index < activeIndex;

    return SizedBox(
      width: 44,
      height: 35,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          width: 2,
          height: 35,
          color: isReached ? _tiers[index].color : const Color(0xFFE8E8E8),
        ),
      ),
    );
  }
}

class _Tier {
  const _Tier({
    required this.name,
    required this.shortName,
    required this.stars,
    required this.color,
  });

  final String name;
  final String shortName;
  final int stars;
  final Color color;
}
