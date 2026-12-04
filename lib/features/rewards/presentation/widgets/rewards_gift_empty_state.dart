import 'package:flutter/material.dart';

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
      child: const Column(
        children: [
          Icon(Icons.card_giftcard_rounded, size: 48, color: Color(0xFFE85B91)),
          SizedBox(height: 14),
          Text(
            'Coming Soon!',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          SizedBox(height: 7),
          Text(
            'Exciting gifts and rewards are on their way.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
