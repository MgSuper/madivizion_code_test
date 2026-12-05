import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jdonuts/app/theme/app_motion.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/rewards/presentation/bloc/rewards_bloc.dart';
import 'package:jdonuts/features/rewards/presentation/bloc/rewards_event.dart';
import 'package:jdonuts/features/rewards/presentation/bloc/rewards_state.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_challenge_list.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_gift_empty_state.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_header.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_points_card.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_skeleton.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_tabs.dart';
import 'package:jdonuts/features/rewards/presentation/widgets/rewards_tier_ladder.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<RewardsBloc>()..add(RewardsDataRequested()),
      child: const _RewardsView(),
    );
  }
}

class _RewardsView extends StatelessWidget {
  const _RewardsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FA),
      body: SafeArea(
        child: BlocBuilder<RewardsBloc, RewardsState>(
          builder: (context, state) {
            if (state is RewardsInitial || state is RewardsLoading) {
              return const RewardsSkeleton();
            }

            if (state is RewardsError) {
              return Center(child: Text(state.message));
            }

            if (state is! RewardsLoaded) {
              return const SizedBox.shrink();
            }

            final member = state.data.member;
            final challenges = state.data.challenges;

            if (member == null) {
              return Center(
                child: Text(context.l10n.memberInformationUnavailable),
              );
            }

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const RewardsHeader(),
                        const SizedBox(height: 22),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 5,
                              child: RewardsTierLadder(
                                currentTier: member.tier,
                              ),
                            ),
                            Expanded(
                              flex: 7,
                              child: RewardsPointsCard(points: member.points),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),

                        RewardsTabs(
                          selectedTab: state.selectedTab,
                          onChanged: (tab) {
                            context.read<RewardsBloc>().add(
                              RewardsTabChanged(tab),
                            );
                          },
                        ),
                        const SizedBox(height: 20),

                        AnimatedSwitcher(
                          duration: AppMotion.tabTransition,
                          switchInCurve: AppMotion.tabCurve,
                          switchOutCurve: AppMotion.tabCurve,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0, 0.04),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: state.selectedTab == 'earn'
                              ? RewardsChallengeList(
                                  key: const ValueKey('earn'),
                                  challenges: challenges,
                                )
                              : const RewardsGiftEmptyState(
                                  key: ValueKey('gift'),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
