import 'package:flutter/material.dart';
import 'package:jdonuts/core/extensions/l10n.dart';

class RewardsTabs extends StatelessWidget {
  const RewardsTabs({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  final String selectedTab;
  final ValueChanged<String> onChanged;

  static const Color pink = Color(0xFFE85B91);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color(0xFFF5E9EE),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _buildTab(value: 'earn', label: context.l10n.eatMoreEarnMore),
          _buildTab(value: 'gift', label: context.l10n.gift),
        ],
      ),
    );
  }

  Widget _buildTab({required String value, required String label}) {
    final isSelected = selectedTab == value;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (!isSelected) {
            onChanged(value);
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? pink : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black54,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
