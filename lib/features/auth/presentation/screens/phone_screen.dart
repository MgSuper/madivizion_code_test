import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_error_text.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_step_layout.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_terms_notice.dart';

class PhoneScreen extends StatelessWidget {
  const PhoneScreen({
    super.key,
    required this.state,
    required this.controller,
    required this.focusNode,
    required this.onPhoneChanged,
    required this.onContinue,
    required this.onSignUp,
  });

  final AuthState state;
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onPhoneChanged;
  final VoidCallback onContinue;
  final VoidCallback onSignUp;

  @override
  Widget build(BuildContext context) {
    final isRegister = state.mode == AuthMode.register;
    final phoneError = state.phoneError;

    return AuthStepLayout(
      title: isRegister ? context.l10n.createAccount : context.l10n.welcomeBack,
      description: isRegister
          ? context.l10n.enterPhoneToGetStarted
          : context.l10n.enterPhoneToContinue,
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.phoneNumber,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: phoneError.isNotEmpty
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).dividerColor,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Text(
                    '+95',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                Container(
                  height: 28,
                  width: 1,
                  color: Theme.of(context).dividerColor,
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    enabled: !state.isLoading,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: onPhoneChanged,
                    onSubmitted: (_) => onContinue(),
                    decoration: const InputDecoration(
                      hintText: '9xxxxxxxxx',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (phoneError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            AuthErrorText(message: phoneError),
          ],
          if (state.showRegisterPrompt) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              context.l10n.numberNotRegistered,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            TextButton(
              onPressed: state.isLoading ? null : onSignUp,
              child: Text(context.l10n.createAnAccount),
            ),
          ],
        ],
      ),
      bottomSection: Padding(
        padding: const EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          bottom: AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AuthPrimaryButton(
              label: context.l10n.continueLabel,
              onPressed: onContinue,
              isLoading: state.isLoading,
            ),
            const SizedBox(height: AppSpacing.md),
            if (!isRegister)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(context.l10n.dontHaveAccount),
                  TextButton(
                    onPressed: state.isLoading ? null : onSignUp,
                    child: Text(context.l10n.signUp),
                  ),
                ],
              ),
            const AuthTermsNotice(),
          ],
        ),
      ),
    );
  }
}
