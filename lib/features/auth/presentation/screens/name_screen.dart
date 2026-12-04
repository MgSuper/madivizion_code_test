import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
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
      title: 'What is your name?',
      description:
          'Please enter your name as you would like us to address you.',
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'First name',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: firstNameController,
            enabled: !state.isLoading,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            onChanged: onFirstNameChanged,
            decoration: InputDecoration(
              hintText: 'Enter your first name',
              border: const OutlineInputBorder(),
              errorText: state.firstNameError.isEmpty
                  ? null
                  : state.firstNameError,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text(
            'Last name',
            style: TextStyle(fontWeight: FontWeight.w600),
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
              hintText: 'Enter your last name',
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
          label: 'Continue',
          onPressed: onContinue,
          isLoading: state.isLoading,
        ),
      ),
    );
  }
}
