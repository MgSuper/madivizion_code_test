import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RewardsSkeleton extends StatelessWidget {
  const RewardsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Rewards header
            Row(
              children: [
                Bone.circle(size: 42),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone.text(words: 2),
                      const SizedBox(height: 6),
                      Bone.text(words: 3),
                    ],
                  ),
                ),
                Bone.circle(size: 38),
              ],
            ),

            const SizedBox(height: 28),

            // Tier ladder and points card
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 5,
                  child: Container(
                    height: 175,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Bone.text(words: 2),
                        const SizedBox(height: 16),
                        Bone.text(words: 2),
                        const SizedBox(height: 12),
                        Bone.text(words: 2),
                        const SizedBox(height: 12),
                        Bone.text(words: 2),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 7,
                  child: Container(
                    height: 175,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Bone.text(words: 2),
                        const SizedBox(height: 18),
                        Bone.text(words: 3),
                        const SizedBox(height: 12),
                        Bone.text(words: 2),
                        const Spacer(),
                        Bone(
                          width: double.infinity,
                          height: 8,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Earn / Gift tabs
            Row(
              children: [
                Expanded(
                  child: Bone(
                    height: 42,
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Bone(
                    height: 42,
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Bone.text(words: 2),
            const SizedBox(height: 16),

            // Challenge cards
            ...List.generate(
              3,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Container(
                  height: 132,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Bone.circle(size: 76),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Bone.text(words: 3),
                            const SizedBox(height: 10),
                            Bone.text(words: 2),
                            const SizedBox(height: 12),
                            Bone(
                              width: double.infinity,
                              height: 7,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
