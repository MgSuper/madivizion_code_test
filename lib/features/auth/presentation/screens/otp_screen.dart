import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_error_text.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_otp_input.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_step_layout.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({
    super.key,
    required this.state,
    required this.controller,
    required this.focusNode,
    required this.onOtpChanged,
    required this.onResend,
  });

  final AuthState state;
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onOtpChanged;
  final VoidCallback onResend;

  String get _formattedTime {
    final minutes = state.resendSeconds ~/ 60;
    final seconds = state.resendSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final otpError = state.otpError;
    final isResendAvailable =
        state.resendSeconds == 0 && !state.isLoading && !state.isOtpLocked;

    return AuthStepLayout(
      title: 'Verify your phone number',
      description:
          'Enter the 6-digit verification code sent to '
          '${state.phone}.',
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: AppSpacing.lg),

          AuthOtpInput(
            controller: controller,
            focusNode: focusNode,
            value: state.otp,
            hasError: otpError.isNotEmpty,
            enabled: !state.isLoading && !state.isOtpLocked,
            onChanged: onOtpChanged,
          ),

          if (otpError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            AuthErrorText(message: otpError),
          ],

          if (state.isOtpLocked) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              'Too many incorrect attempts. Please request a new code.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],

          if (state.isLoading) ...[
            const SizedBox(height: AppSpacing.lg),
            const CircularProgressIndicator(),
            const SizedBox(height: AppSpacing.sm),
            const Text('Verifying code...'),
          ],

          const SizedBox(height: AppSpacing.xl),

          if (state.resendSeconds > 0)
            Text(
              'Resend code in $_formattedTime',
              style: Theme.of(context).textTheme.bodyMedium,
            )
          else
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Didn't receive the code?"),
                TextButton(
                  onPressed: isResendAvailable ? onResend : null,
                  child: const Text('Resend'),
                ),
              ],
            ),

          const SizedBox(height: AppSpacing.md),

          Text(
            'Demo verification code: 123456',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Theme.of(context).hintColor),
          ),
        ],
      ),
      bottomSection: const SizedBox.shrink(),
    );
  }
}
