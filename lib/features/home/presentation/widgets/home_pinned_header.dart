import 'package:flutter/material.dart';
import 'package:jdonuts/features/auth/domain/entities/member.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_header.dart';

class HomePinnedHeader extends StatelessWidget {
  const HomePinnedHeader({super.key, required this.member});

  final Member? member;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFFEBDD),
      alignment: Alignment.center,
      child: HomeHeader(member: member),
    );
  }
}

class HomePinnedHeaderDelegate extends SliverPersistentHeaderDelegate {
  HomePinnedHeaderDelegate({required this.member});

  final Member? member;

  @override
  double get minExtent => 100;

  @override
  double get maxExtent => 100;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return HomePinnedHeader(member: member);
  }

  @override
  bool shouldRebuild(covariant HomePinnedHeaderDelegate oldDelegate) {
    return oldDelegate.member != member;
  }
}
