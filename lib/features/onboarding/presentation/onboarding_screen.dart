import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/localization/locale_cubit.dart';
import 'package:jdonuts/app/theme/app_colors.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/core/extensions/l10n.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _openAuth(BuildContext context, String mode) {
    context.go('/auth/$mode');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(actions: [const _LanguageDropdown()]),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: AppSpacing.md),
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('🍩', style: TextStyle(fontSize: 85)),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                context.l10n.roundFoodForEveryMood,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                context.l10n.favoriteTreatsDescription,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _openAuth(context, 'register'),
                  child: Text(context.l10n.letsGetStarted),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _openAuth(context, 'login'),
                  child: Text(context.l10n.logIn),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                context.l10n.orContinueWith,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SocialButton(
                    icon: FontAwesomeIcons.google,
                    onPressed: () => _showUnavailable(context, 'Google'),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  _SocialButton(
                    icon: FontAwesomeIcons.apple,
                    onPressed: () => _showUnavailable(context, 'Apple'),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  _SocialButton(
                    icon: FontAwesomeIcons.facebook,
                    onPressed: () => _showUnavailable(context, 'Facebook'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'By continuing, you agree to our Terms & Privacy Policy.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }

  void _showUnavailable(BuildContext context, String provider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$provider sign-in is not available in this demo.'),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.icon, required this.onPressed});

  final FaIconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 48,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: BorderSide(color: Theme.of(context).dividerColor),
        ),
        child: FaIcon(icon, size: 20),
      ),
    );
  }
}

class _LanguageDropdown extends StatelessWidget {
  const _LanguageDropdown();

  @override
  Widget build(BuildContext context) {
    final items = [('en', '🇺🇸 English'), ('my', '🇲🇲 မြန်မာ')];

    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: locale.languageCode,
              borderRadius: BorderRadius.circular(12),
              icon: const Icon(Icons.keyboard_arrow_down),
              onChanged: (value) {
                if (value != null) {
                  context.read<LocaleCubit>().change(value);
                }
              },
              items: items.map((item) {
                return DropdownMenuItem(value: item.$1, child: Text(item.$2));
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
