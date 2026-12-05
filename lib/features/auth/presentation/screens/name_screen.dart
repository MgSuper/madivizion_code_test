import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_error_text.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_step_layout.dart';

class NameScreen extends StatelessWidget {
  const NameScreen({
    super.key,
    required this.state,
    required this.firstNameController,
    required this.lastNameController,
    required this.onFirstNameChanged,
    required this.onLastNameChanged,
    required this.onContinue,
  });

  final AuthState state;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final ValueChanged<String> onFirstNameChanged;
  final ValueChanged<String> onLastNameChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return AuthStepLayout(
      title: context.l10n.nameQuestion,
      description: context.l10n.enterNameDescription,
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.firstName,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: firstNameController,
            enabled: !state.isLoading,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            onChanged: onFirstNameChanged,
            decoration: InputDecoration(
              hintText: context.l10n.enterFirstName,
              border: const OutlineInputBorder(),
              errorText: state.firstNameError.isEmpty
                  ? null
                  : state.firstNameError,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.l10n.lastName,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: lastNameController,
            enabled: !state.isLoading,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            onChanged: onLastNameChanged,
            onSubmitted: (_) => onContinue(),
            decoration: InputDecoration(
              hintText: context.l10n.enterLastName,
              border: const OutlineInputBorder(),
              errorText: state.lastNameError.isEmpty
                  ? null
                  : state.lastNameError,
            ),
          ),
          if (state.generalError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            AuthErrorText(message: state.generalError),
          ],
        ],
      ),
      bottomSection: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: AuthPrimaryButton(
          label: context.l10n.continueLabel,
          onPressed: onContinue,
          isLoading: state.isLoading,
        ),
      ),
    );
  }
}
