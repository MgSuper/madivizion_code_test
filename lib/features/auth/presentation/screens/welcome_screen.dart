import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_colors.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_primary_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.state,
    required this.onContinue,
  });

  final AuthState state;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final name = state.member?.firstName ?? state.firstName;
    final greeting = name.isEmpty
        ? context.l10n.welcomeToJDonuts
        : context.l10n.welcomeToJDonutsWithName(name);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 112,
            width: 112,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle,
              color: AppColors.primaryDark,
              size: 76,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            greeting,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            context.l10n.accountReadyDescription,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          AuthPrimaryButton(
            label: context.l10n.letsExplore,
            onPressed: onContinue,
            isLoading: state.isLoading,
          ),
        ],
      ),
    );
  }
}
