import 'package:jdonuts/features/auth/domain/entities/member.dart';

enum AuthMode { login, register }

enum AuthStep { phone, otp, name, dateOfBirth, welcome }

class AuthState {
  const AuthState({
    this.mode = AuthMode.login,
    this.step = AuthStep.phone,
    this.phone = '',
    this.otp = '',
    this.firstName = '',
    this.lastName = '',
    this.dateOfBirth,
    this.otpAttempts = 0,
    this.resendSeconds = 300,
    this.isLoading = false,
    this.isOtpLocked = false,
    this.isAuthenticated = false,
    this.showRegisterPrompt = false,
    this.phoneError = '',
    this.otpError = '',
    this.firstNameError = '',
    this.lastNameError = '',
    this.dateOfBirthError = '',
    this.generalError = '',
    this.member,
  });

  final AuthMode mode;
  final AuthStep step;

  final String phone;
  final String otp;
  final String firstName;
  final String lastName;
  final DateTime? dateOfBirth;

  final int otpAttempts;
  final int resendSeconds;

  final bool isLoading;
  final bool isOtpLocked;
  final bool isAuthenticated;
  final bool showRegisterPrompt;

  final String phoneError;
  final String otpError;
  final String firstNameError;
  final String lastNameError;
  final String dateOfBirthError;
  final String generalError;

  final Member? member;

  AuthState copyWith({
    AuthMode? mode,
    AuthStep? step,
    String? phone,
    String? otp,
    String? firstName,
    String? lastName,
    DateTime? dateOfBirth,
    int? otpAttempts,
    int? resendSeconds,
    bool? isLoading,
    bool? isOtpLocked,
    bool? isAuthenticated,
    bool? showRegisterPrompt,
    String? phoneError,
    String? otpError,
    String? firstNameError,
    String? lastNameError,
    String? dateOfBirthError,
    String? generalError,
    Member? member,
  }) {
    return AuthState(
      mode: mode ?? this.mode,
      step: step ?? this.step,
      phone: phone ?? this.phone,
      otp: otp ?? this.otp,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      otpAttempts: otpAttempts ?? this.otpAttempts,
      resendSeconds: resendSeconds ?? this.resendSeconds,
      isLoading: isLoading ?? this.isLoading,
      isOtpLocked: isOtpLocked ?? this.isOtpLocked,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      showRegisterPrompt: showRegisterPrompt ?? this.showRegisterPrompt,
      phoneError: phoneError ?? this.phoneError,
      otpError: otpError ?? this.otpError,
      firstNameError: firstNameError ?? this.firstNameError,
      lastNameError: lastNameError ?? this.lastNameError,
      dateOfBirthError: dateOfBirthError ?? this.dateOfBirthError,
      generalError: generalError ?? this.generalError,
      member: member ?? this.member,
    );
  }
}
