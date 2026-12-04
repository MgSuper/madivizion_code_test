import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';

class AuthStepLayout extends StatelessWidget {
  const AuthStepLayout({
    required this.title,
    required this.description,
    required this.form,
    required this.bottomSection,
    super.key,
  });

  final String title;
  final String description;
  final Widget form;
  final Widget bottomSection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.xl,
            AppSpacing.pageHorizontal,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                description,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),

        // Form: top-aligned instead of vertically centered.
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageHorizontal,
              AppSpacing.xl,
              AppSpacing.pageHorizontal,
              AppSpacing.md,
            ),
            child: Align(alignment: Alignment.topCenter, child: form),
          ),
        ),

        // Fixed bottom action and terms.
        bottomSection,
      ],
    );
  }
}
