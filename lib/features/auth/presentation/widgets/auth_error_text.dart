import 'package:flutter/material.dart';

class AuthErrorText extends StatelessWidget {
  const AuthErrorText({
    required this.message,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  final String message;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    if (message.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);

    return Padding(
      padding: padding,
      child: Text(
        message,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.error,
          height: 1.4,
        ),
      ),
    );
  }
}
