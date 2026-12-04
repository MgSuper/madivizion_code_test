import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';
import 'package:jdonuts/features/auth/domain/validators/auth_validators.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState());

  final AuthRepository _repository;

  Timer? _resendTimer;

  static const int _resendDuration = 300;
  static const int _maximumOtpAttempts = 3;

  void start(AuthMode mode) {
    _resendTimer?.cancel();
    emit(AuthState(mode: mode));
  }

  void setPhone(String value) {
    emit(
      state.copyWith(
        phone: value,
        phoneError: '',
        showRegisterPrompt: false,
        generalError: '',
      ),
    );
  }

  void setOtp(String value) {
    emit(state.copyWith(otp: value, otpError: ''));
  }

  void setFirstName(String value) {
    emit(state.copyWith(firstName: value, firstNameError: ''));
  }

  void setLastName(String value) {
    emit(state.copyWith(lastName: value, lastNameError: ''));
  }

  void setDateOfBirth(DateTime value) {
    emit(state.copyWith(dateOfBirth: value, dateOfBirthError: ''));
  }

  bool validatePhone() {
    final error = AuthValidators.validatePhone(state.phone);

    emit(state.copyWith(phoneError: error ?? '', showRegisterPrompt: false));

    return error == null;
  }

  Future<void> continueWithPhone() async {
    if (state.isLoading || !validatePhone()) return;

    final normalizedPhone = AuthValidators.normalizePhone(state.phone);

    emit(
      state.copyWith(isLoading: true, phone: normalizedPhone, generalError: ''),
    );

    try {
      await _repository.requestOtp(normalizedPhone);

      emit(
        state.copyWith(
          step: AuthStep.otp,
          isLoading: false,
          otp: '',
          otpAttempts: 0,
          otpError: '',
          isOtpLocked: false,
          resendSeconds: _resendDuration,
        ),
      );

      _startResendCountdown();
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          generalError: 'Unable to send the verification code. Try again.',
        ),
      );
    }
  }

  Future<void> verifyOtp() async {
    if (state.isLoading || state.isOtpLocked) return;

    if (state.otp.length != 6) {
      emit(state.copyWith(otpError: 'Enter the 6-digit verification code.'));
      return;
    }

    emit(state.copyWith(isLoading: true, otpError: ''));

    try {
      final isValid = await _repository.verifyOtp(state.phone, state.otp);

      if (!isValid) {
        final attempts = state.otpAttempts + 1;
        final locked = attempts >= _maximumOtpAttempts;

        emit(
          state.copyWith(
            isLoading: false,
            otp: '',
            otpAttempts: attempts,
            isOtpLocked: locked,
            otpError: locked
                ? 'Too many incorrect attempts. Resend a new code to try again.'
                : 'Incorrect verification code. Please try again.',
          ),
        );
        return;
      }

      _resendTimer?.cancel();

      if (state.mode == AuthMode.login) {
        final member = await _repository.login(state.phone);

        if (member == null) {
          emit(
            state.copyWith(
              step: AuthStep.phone,
              isLoading: false,
              showRegisterPrompt: true,
              generalError: '',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isLoading: false,
            isAuthenticated: true,
            member: member,
          ),
        );
      } else {
        emit(
          state.copyWith(step: AuthStep.name, isLoading: false, otpError: ''),
        );
      }
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          generalError: 'Something went wrong. Please try again.',
        ),
      );
    }
  }

  Future<void> resendOtp() async {
    if (state.isLoading || state.resendSeconds > 0) return;

    emit(state.copyWith(isLoading: true, generalError: ''));

    try {
      await _repository.requestOtp(state.phone);

      emit(
        state.copyWith(
          isLoading: false,
          otp: '',
          otpAttempts: 0,
          otpError: '',
          isOtpLocked: false,
          resendSeconds: _resendDuration,
        ),
      );

      _startResendCountdown();
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          generalError: 'Unable to resend the code. Please try again.',
        ),
      );
    }
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();

    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.resendSeconds <= 1) {
        timer.cancel();
        emit(state.copyWith(resendSeconds: 0));
        return;
      }

      emit(state.copyWith(resendSeconds: state.resendSeconds - 1));
    });
  }

  Future<void> submitName() async {
    final firstNameError = AuthValidators.validateName(state.firstName);
    final lastNameError = AuthValidators.validateName(
      state.lastName,
      required: false,
    );

    emit(
      state.copyWith(
        firstNameError: firstNameError ?? '',
        lastNameError: lastNameError ?? '',
      ),
    );

    if (firstNameError != null || lastNameError != null) return;

    emit(state.copyWith(step: AuthStep.dateOfBirth));
  }

  Future<void> submitDateOfBirth() async {
    final dob = state.dateOfBirth;

    if (dob == null) {
      emit(
        state.copyWith(dateOfBirthError: 'Please select your date of birth.'),
      );
      return;
    }

    final error = AuthValidators.validateDateOfBirth(
      dob.year,
      dob.month,
      dob.day,
    );

    if (error != null) {
      emit(state.copyWith(dateOfBirthError: error));
      return;
    }

    if (state.isLoading) return;

    emit(state.copyWith(isLoading: true, generalError: ''));

    try {
      final member = await _repository.register(
        phone: state.phone,
        firstName: state.firstName,
        lastName: state.lastName,
        dateOfBirth: dob,
      );

      // Registration is complete. Navigate directly to Home.
      emit(
        state.copyWith(
          step: AuthStep.welcome,
          isLoading: false,
          isAuthenticated: false,
          member: member,
        ),
      );
    } on StateError catch (error) {
      if (error.message.contains('already registered')) {
        emit(
          state.copyWith(
            isLoading: false,
            generalError:
                'This phone number is already registered. '
                'Please go back and log in with this number.',
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          isLoading: false,
          generalError: 'Unable to complete registration. Please try again.',
        ),
      );
    }
  }

  void continueFromWelcome() {
    if (state.step != AuthStep.welcome) return;

    emit(state.copyWith(isAuthenticated: true));
  }

  void switchToRegister() {
    emit(
      state.copyWith(
        mode: AuthMode.register,
        showRegisterPrompt: false,
        generalError: '',
        phoneError: '',
      ),
    );
  }

  void back() {
    final previousStep = switch (state.step) {
      AuthStep.otp => AuthStep.phone,
      AuthStep.name => AuthStep.otp,
      AuthStep.dateOfBirth => AuthStep.name,
      AuthStep.welcome => AuthStep.dateOfBirth,
      AuthStep.phone => AuthStep.phone,
    };

    if (state.step == AuthStep.otp) {
      _resendTimer?.cancel();
    }

    emit(
      state.copyWith(step: previousStep, isLoading: false, generalError: ''),
    );
  }

  void switchToLogin() {
    _resendTimer?.cancel();

    emit(
      state.copyWith(
        mode: AuthMode.login,
        step: AuthStep.phone,
        isLoading: false,
        isAuthenticated: false,
        otp: '',
        otpError: '',
        otpAttempts: 0,
        isOtpLocked: false,
        resendSeconds: 0,
        phoneError: '',
        dateOfBirthError: '',
        firstNameError: '',
        lastNameError: '',
        generalError: '',
        showRegisterPrompt: false,
      ),
    );
  }

  @override
  Future<void> close() {
    _resendTimer?.cancel();
    return super.close();
  }
}
