import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:jdonuts/app/routes/app_routes.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';

import 'package:jdonuts/features/auth/presentation/screens/date_of_birth_screen.dart';
import 'package:jdonuts/features/auth/presentation/screens/name_screen.dart';
import 'package:jdonuts/features/auth/presentation/screens/otp_screen.dart';
import 'package:jdonuts/features/auth/presentation/screens/phone_screen.dart';
import 'package:jdonuts/features/auth/presentation/screens/welcome_screen.dart';

import 'package:jdonuts/features/auth/presentation/widgets/auth_progress_indicator.dart';

class AuthFlowScreen extends StatefulWidget {
  const AuthFlowScreen({super.key});

  @override
  State<AuthFlowScreen> createState() => _AuthFlowScreenState();
}

class _AuthFlowScreenState extends State<AuthFlowScreen> {
  late final TextEditingController _phoneController;
  late final TextEditingController _otpController;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;

  late final FocusNode _phoneFocusNode;
  late final FocusNode _otpFocusNode;

  @override
  void initState() {
    super.initState();

    _phoneController = TextEditingController();
    _otpController = TextEditingController();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();

    _phoneFocusNode = FocusNode();
    _otpFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();

    _phoneFocusNode.dispose();
    _otpFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          previous.isAuthenticated != current.isAuthenticated ||
          previous.step != current.step ||
          (previous.otp.length == 6 && current.otp.isEmpty),
      listener: (context, state) {
        if (state.isAuthenticated) {
          context.go(AppRoutes.home);
          return;
        }

        if (state.step == AuthStep.otp) {
          if (state.otp.isEmpty) {
            _otpController.clear();
          }

          if (_otpController.text.isEmpty) {
            _otpFocusNode.requestFocus();
          }
        }

        if (state.step == AuthStep.name) {
          _firstNameController.text = state.firstName;
          _lastNameController.text = state.lastName;
        }
      },
      child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                onPressed: () {
                  if (state.step == AuthStep.phone) {
                    context.go(AppRoutes.onboarding);
                  } else {
                    context.read<AuthCubit>().back();
                  }
                },
                icon: const Icon(Icons.arrow_back),
              ),
              actions: [
                if (state.mode == AuthMode.register)
                  Padding(
                    padding: const EdgeInsets.only(
                      right: AppSpacing.pageHorizontal,
                    ),
                    child: _buildProgressIndicator(state.step),
                  ),
              ],
            ),
            body: SafeArea(child: _buildCurrentScreen(context, state)),
          );
        },
      ),
    );
  }

  Widget _buildCurrentScreen(BuildContext context, AuthState state) {
    final cubit = context.read<AuthCubit>();

    switch (state.step) {
      case AuthStep.phone:
        return PhoneScreen(
          state: state,
          controller: _phoneController,
          focusNode: _phoneFocusNode,
          onPhoneChanged: cubit.setPhone,
          onContinue: () {
            _phoneFocusNode.unfocus();
            cubit.continueWithPhone();
          },
          onSignUp: cubit.switchToRegister,
        );

      case AuthStep.otp:
        return OtpScreen(
          state: state,
          controller: _otpController,
          focusNode: _otpFocusNode,
          onOtpChanged: (value) {
            cubit.setOtp(value);

            if (value.length == 6) {
              _otpFocusNode.unfocus();
              cubit.verifyOtp();
            }
          },
          onResend: () {
            _otpController.clear();
            cubit.resendOtp();
          },
        );

      case AuthStep.name:
        return NameScreen(
          state: state,
          firstNameController: _firstNameController,
          lastNameController: _lastNameController,
          onFirstNameChanged: cubit.setFirstName,
          onLastNameChanged: cubit.setLastName,
          onContinue: cubit.submitName,
        );

      case AuthStep.dateOfBirth:
        return DateOfBirthScreen(
          state: state,
          onDateChanged: cubit.setDateOfBirth,
          onContinue: cubit.submitDateOfBirth,
          onGoToLogin: cubit.switchToLogin,
        );

      case AuthStep.welcome:
        return WelcomeScreen(
          state: state,
          onContinue: cubit.continueFromWelcome,
        );
    }
  }

  Widget _buildProgressIndicator(AuthStep step) {
    final progress = switch (step) {
      AuthStep.phone => 0.25,
      AuthStep.otp => 0.50,
      AuthStep.name => 0.75,
      AuthStep.dateOfBirth || AuthStep.welcome => 1.0,
    };

    return AuthProgressIndicator(progress: progress, size: 38, strokeWidth: 4);
  }
}
