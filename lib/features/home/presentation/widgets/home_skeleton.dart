import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  static const Color backgroundColor = Color(0xFFEEF0F1);
  static const Color headerColor = Color(0xFFFFEBDD);

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Member header
            Container(
              color: headerColor,
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  const Bone.circle(size: 58),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Bone.text(words: 1),
                        const SizedBox(height: 8),
                        Bone.text(words: 2),
                        const SizedBox(height: 8),
                        Bone.text(words: 2),
                      ],
                    ),
                  ),
                  const Bone.circle(size: 48),
                ],
              ),
            ),

            // Banner carousel
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Bone(
                width: double.infinity,
                height: 190,
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            // Product sections
            _SkeletonProductSection(),
            _SkeletonProductSection(),
            _SkeletonProductSection(),

            // Nearby shops
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Bone.text(words: 2),
                  const SizedBox(height: 16),
                  Row(
                    children: List.generate(
                      2,
                      (_) => const Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(right: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Bone(
                                width: double.infinity,
                                height: 110,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(16),
                                ),
                              ),
                              SizedBox(height: 10),
                              Bone.text(words: 2),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkeletonProductSection extends StatelessWidget {
  const _SkeletonProductSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 0, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Bone.text(words: 2),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 2,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 190,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Bone(
                        width: 190,
                        height: 170,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      const SizedBox(height: 10),
                      Bone.text(words: 2),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
