import 'package:flutter/material.dart';
import 'package:jdonuts/core/extensions/l10n.dart';

class RewardsGiftEmptyState extends StatelessWidget {
  const RewardsGiftEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 55, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.card_giftcard_rounded,
            size: 48,
            color: Color(0xFFE85B91),
          ),
          const SizedBox(height: 14),
          Text(
            context.l10n.comingSoon,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 7),
          Text(
            context.l10n.giftsComingSoonDescription,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
