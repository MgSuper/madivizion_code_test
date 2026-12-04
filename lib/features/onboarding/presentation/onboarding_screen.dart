import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/theme/app_colors.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _openAuth(BuildContext context, String mode) {
    context.go('/auth/$mode');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Container(
                width: 190,
                height: 190,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('🍩', style: TextStyle(fontSize: 100)),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'Round food for every mood',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Your favorite J’Donuts treats are just a few taps away.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const Spacer(flex: 3),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _openAuth(context, 'register'),
                  child: const Text('Let’s get started'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _openAuth(context, 'login'),
                  child: const Text('Log in'),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Or continue with',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SocialButton(
                    label: 'Google',
                    onPressed: () => _showUnavailable(context, 'Google'),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  _SocialButton(
                    label: 'Apple',
                    onPressed: () => _showUnavailable(context, 'Apple'),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  _SocialButton(
                    label: 'Facebook',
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
  const _SocialButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        minimumSize: const Size(0, 44),
      ),
      child: Text(label),
    );
  }
}
