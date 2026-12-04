import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class AuthTermsNotice extends StatelessWidget {
  const AuthTermsNotice({this.onTermsTap, this.onPrivacyTap, super.key});

  final VoidCallback? onTermsTap;
  final VoidCallback? onPrivacyTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final normalStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      height: 1.5,
    );

    final linkStyle = normalStyle?.copyWith(
      color: theme.colorScheme.primary,
      fontWeight: FontWeight.w600,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text.rich(
        TextSpan(
          style: normalStyle,
          children: [
            const TextSpan(
              text:
                  'By continuing, you acknowledge that you have read and agree to our ',
            ),
            TextSpan(
              text: 'Terms of Use',
              style: linkStyle,
              recognizer: TapGestureRecognizer()..onTap = onTermsTap,
            ),
            const TextSpan(text: ' and '),
            TextSpan(
              text: 'Privacy Policy',
              style: linkStyle,
              recognizer: TapGestureRecognizer()..onTap = onPrivacyTap,
            ),
            const TextSpan(text: '.'),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
