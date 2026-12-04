import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/routes/app_routes.dart';
import 'package:jdonuts/app/theme/app_colors.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';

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

  int? _selectedMonth;
  int? _selectedDay;
  int? _selectedYear;

  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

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

        if (state.step == AuthStep.dateOfBirth && state.dateOfBirth != null) {
          final dob = state.dateOfBirth!;
          setState(() {
            _selectedMonth = dob.month;
            _selectedDay = dob.day;
            _selectedYear = dob.year;
          });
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
                Padding(
                  padding: const EdgeInsets.only(
                    right: AppSpacing.pageHorizontal,
                  ),
                  child: _RegistrationProgress(step: state.step),
                ),
              ],
            ),
            body: SafeArea(
              child: switch (state.step) {
                AuthStep.phone => _buildPhoneStep(context, state),
                AuthStep.otp => _buildOtpStep(context, state),
                AuthStep.name => _buildNameStep(context, state),
                AuthStep.dateOfBirth => _buildDateOfBirthStep(context, state),
                AuthStep.welcome => _buildWelcomeStep(context, state),
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildStepLayout({
    required BuildContext context,
    required String title,
    required String description,
    required Widget form,
    VoidCallback? onContinue,
    bool isLoading = false,
    Widget? footerExtra,
  }) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Static header
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.xl,
            AppSpacing.pageHorizontal,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                description,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),

        // 2. Flexible middle form area
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
              child: form,
            ),
          ),
        ),

        // 3. Fixed bottom action area
        if (onContinue != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageHorizontal,
              AppSpacing.md,
              AppSpacing.pageHorizontal,
              AppSpacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _PrimaryButton(
                  label: 'Continue',
                  isLoading: isLoading,
                  onPressed: onContinue,
                ),
                const SizedBox(height: AppSpacing.md),
                _TermsNotice(),
                if (footerExtra != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  footerExtra,
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPhoneStep(BuildContext context, AuthState state) {
    final theme = Theme.of(context);

    return _buildStepLayout(
      context: context,
      title: state.mode == AuthMode.register
          ? 'Enter phone number'
          : 'Welcome back',
      description:
          'Enter your phone number to continue. We’ll send you a verification code.',
      isLoading: state.isLoading,
      onContinue: () {
        _phoneFocusNode.unfocus();
        context.read<AuthCubit>().continueWithPhone();
      },
      footerExtra: state.mode == AuthMode.login
          ? Center(
              child: TextButton(
                onPressed: () => context.go('/auth/register'),
                child: const Text('New to J’Donuts? Sign up'),
              ),
            )
          : null,
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                height: 56,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  border: Border.all(color: theme.colorScheme.outline),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '🇲🇲  +95',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: TextField(
                  controller: _phoneController,
                  focusNode: _phoneFocusNode,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9\s-]')),
                  ],
                  onChanged: context.read<AuthCubit>().setPhone,
                  onSubmitted: (_) {
                    _phoneFocusNode.unfocus();
                    context.read<AuthCubit>().continueWithPhone();
                  },
                  decoration: InputDecoration(
                    hintText: '9XXXXXXXX',
                    errorText: state.phoneError.isEmpty
                        ? null
                        : state.phoneError,
                  ),
                ),
              ),
            ],
          ),
          if (state.showRegisterPrompt) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const Expanded(child: Text('This number is not registered.')),
                TextButton(
                  onPressed: () => context.go('/auth/register'),
                  child: const Text('Sign up'),
                ),
              ],
            ),
          ],
          if (state.generalError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _ErrorText(message: state.generalError),
          ],
        ],
      ),
    );
  }

  Widget _buildOtpStep(BuildContext context, AuthState state) {
    final theme = Theme.of(context);
    final minutes = (state.resendSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (state.resendSeconds % 60).toString().padLeft(2, '0');

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Verify your number',
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'We sent a 6-digit OTP to ${state.phone}.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          TweenAnimationBuilder<double>(
            key: ValueKey(state.otpAttempts),
            tween: Tween(begin: 0, end: state.otpError.isEmpty ? 0 : 1),
            duration: const Duration(milliseconds: 400),
            builder: (context, value, child) {
              final offset = math.sin(value * math.pi * 6) * (1 - value) * 9;
              return Transform.translate(
                offset: Offset(offset, 0),
                child: child,
              );
            },
            child: _OtpInput(
              controller: _otpController,
              focusNode: _otpFocusNode,
              value: state.otp,
              hasError: state.otpError.isNotEmpty,
              enabled: !state.isOtpLocked && !state.isLoading,
              onChanged: (value) {
                final cubit = context.read<AuthCubit>();
                cubit.setOtp(value);

                if (value.length == 6) {
                  _otpFocusNode.unfocus();
                  cubit.verifyOtp();
                }
              },
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (state.otpError.isNotEmpty)
            _ErrorText(message: state.otpError)
          else
            Text(
              'For this demo, use 123456.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          if (state.isLoading) ...[
            const SizedBox(height: AppSpacing.md),
            const Center(child: _ButtonLoader()),
          ],
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: Column(
              children: [
                Text(
                  state.resendSeconds > 0
                      ? 'Didn’t receive the code? Resend in $minutes:$seconds'
                      : 'Didn’t receive the code?',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                TextButton(
                  onPressed: state.resendSeconds == 0 && !state.isLoading
                      ? () {
                          _otpController.clear();
                          context.read<AuthCubit>().resendOtp();
                        }
                      : null,
                  child: const Text('Resend code'),
                ),
              ],
            ),
          ),
          if (state.generalError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _ErrorText(message: state.generalError),
          ],
        ],
      ),
    );
  }

  Widget _buildNameStep(BuildContext context, AuthState state) {
    return _buildStepLayout(
      context: context,
      title: 'What’s your name?',
      description: 'Tell us what to call you.',
      isLoading: state.isLoading,
      onContinue: () => context.read<AuthCubit>().submitName(),
      form: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _firstNameController,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            onChanged: context.read<AuthCubit>().setFirstName,
            decoration: InputDecoration(
              hintText: 'First Name',
              errorText: state.firstNameError.isEmpty
                  ? null
                  : state.firstNameError,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _lastNameController,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            onChanged: context.read<AuthCubit>().setLastName,
            decoration: InputDecoration(
              hintText: 'Last Name (optional)',
              errorText: state.lastNameError.isEmpty
                  ? null
                  : state.lastNameError,
            ),
            onSubmitted: (_) => context.read<AuthCubit>().submitName(),
          ),
          if (state.generalError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _ErrorText(message: state.generalError),
          ],
        ],
      ),
    );
  }

  Widget _buildDateOfBirthStep(BuildContext context, AuthState state) {
    final currentYear = DateTime.now().year;

    final daysInMonth = _selectedMonth == null
        ? 31
        : DateUtils.getDaysInMonth(_selectedYear ?? 2000, _selectedMonth!);

    final dayOptions = List.generate(daysInMonth, (index) => index + 1);
    final yearOptions = List.generate(
      currentYear - 1899,
      (index) => currentYear - index,
    );

    final hasCompleteDate =
        _selectedMonth != null && _selectedDay != null && _selectedYear != null;

    return _buildStepLayout(
      context: context,
      title: 'What’s your date of birth?',
      description: 'Your birthday helps us celebrate special moments with you.',
      isLoading: state.isLoading,
      onContinue: hasCompleteDate
          ? () => context.read<AuthCubit>().submitDateOfBirth()
          : null,
      form: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                flex: 5,
                child: DropdownButtonFormField<int>(
                  initialValue: _selectedMonth,
                  isExpanded: true,
                  decoration: const InputDecoration(hintText: 'Month'),
                  items: List.generate(
                    12,
                    (index) => DropdownMenuItem(
                      value: index + 1,
                      child: Text(_months[index]),
                    ),
                  ),
                  onChanged: (month) {
                    setState(() {
                      _selectedMonth = month;

                      if (month != null &&
                          _selectedDay != null &&
                          _selectedYear != null) {
                        final maxDay = DateUtils.getDaysInMonth(
                          _selectedYear!,
                          month,
                        );

                        if (_selectedDay! > maxDay) {
                          _selectedDay = null;
                        }
                      }
                    });

                    _updateDateOfBirth(context);
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 3,
                child: DropdownButtonFormField<int>(
                  initialValue: _selectedDay,
                  isExpanded: true,
                  decoration: const InputDecoration(hintText: 'Day'),
                  items: dayOptions
                      .map(
                        (day) =>
                            DropdownMenuItem(value: day, child: Text('$day')),
                      )
                      .toList(),
                  onChanged: (day) {
                    setState(() => _selectedDay = day);
                    _updateDateOfBirth(context);
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 4,
                child: DropdownButtonFormField<int>(
                  initialValue: _selectedYear,
                  isExpanded: true,
                  decoration: const InputDecoration(hintText: 'Year'),
                  items: yearOptions
                      .map(
                        (year) =>
                            DropdownMenuItem(value: year, child: Text('$year')),
                      )
                      .toList(),
                  onChanged: (year) {
                    setState(() {
                      _selectedYear = year;

                      if (year != null &&
                          _selectedMonth != null &&
                          _selectedDay != null) {
                        final maxDay = DateUtils.getDaysInMonth(
                          year,
                          _selectedMonth!,
                        );

                        if (_selectedDay! > maxDay) {
                          _selectedDay = null;
                        }
                      }
                    });

                    _updateDateOfBirth(context);
                  },
                ),
              ),
            ],
          ),
          if (state.dateOfBirthError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            _ErrorText(message: state.dateOfBirthError),
          ],
          if (state.generalError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            _ErrorText(message: state.generalError),
          ],
        ],
      ),
    );
  }

  void _updateDateOfBirth(BuildContext context) {
    if (_selectedMonth == null ||
        _selectedDay == null ||
        _selectedYear == null) {
      return;
    }

    final date = DateTime(_selectedYear!, _selectedMonth!, _selectedDay!);

    context.read<AuthCubit>().setDateOfBirth(date);
  }

  Widget _buildWelcomeStep(BuildContext context, AuthState state) {
    // final name = state.member?.firstName ?? state.firstName;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.pageHorizontal),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 112,
            width: 112,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle,
              color: AppColors.primaryDark,
              size: 76,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Welcome to J’Donuts$nameSuffix(name)!',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Your account is ready. Let’s make every mood a little sweeter.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          _PrimaryButton(
            label: 'Continue',
            onPressed: context.read<AuthCubit>().continueFromWelcome,
          ),
        ],
      ),
    );
  }

  String nameSuffix(String name) => name.isEmpty ? '' : ', $name';
}

class _OtpInput extends StatelessWidget {
  const _OtpInput({
    required this.controller,
    required this.focusNode,
    required this.value,
    required this.hasError,
    required this.enabled,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String value;
  final bool hasError;
  final bool enabled;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderColor = hasError
        ? theme.colorScheme.error
        : theme.colorScheme.outline;

    return GestureDetector(
      onTap: enabled ? focusNode.requestFocus : null,
      child: SizedBox(
        height: 64,
        child: Stack(
          children: [
            Row(
              children: List.generate(6, (index) {
                final digit = index < value.length ? value[index] : '';

                return Expanded(
                  child: Container(
                    height: 60,
                    margin: EdgeInsets.only(right: index == 5 ? 0 : 8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      border: Border.all(
                        color: index == value.length && enabled
                            ? theme.colorScheme.primary
                            : borderColor,
                        width: 1.4,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      digit,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                );
              }),
            ),
            Positioned.fill(
              child: Opacity(
                opacity: 0,
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  enabled: enabled,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  maxLength: 6,
                  showCursor: false,
                  style: const TextStyle(
                    color: Colors.transparent,
                    fontSize: 1,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: onChanged,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RegistrationProgress extends StatelessWidget {
  const _RegistrationProgress({required this.step});

  final AuthStep step;

  @override
  Widget build(BuildContext context) {
    final progress = switch (step) {
      AuthStep.phone => 0.25,
      AuthStep.otp => 0.50,
      AuthStep.name => 0.75,
      AuthStep.dateOfBirth || AuthStep.welcome => 1.0,
    };

    final isComplete = progress == 1.0;
    final color = Theme.of(context).colorScheme.primary;

    return SizedBox(
      width: 38,
      height: 38,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: 4,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          if (isComplete)
            Icon(Icons.check, color: color, size: 21)
          else
            Text(
              '${(progress * 100).round()}%',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading ? const _ButtonLoader() : Text(label),
      ),
    );
  }
}

class _ErrorText extends StatelessWidget {
  const _ErrorText({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    );
  }
}

class _ButtonLoader extends StatelessWidget {
  const _ButtonLoader();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 20,
      width: 20,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }
}

class _TermsNotice extends StatelessWidget {
  const _TermsNotice();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text.rich(
      TextSpan(
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          height: 1.5,
        ),
        children: [
          const TextSpan(
            text:
                'By continuing, you acknowledge that you have read and agree our ',
          ),
          const TextSpan(
            text: 'Terms of Use',
            style: TextStyle(
              color: Color(0xFF9B59D0),
              fontWeight: FontWeight.w600,
            ),
          ),
          const TextSpan(text: ' and '),
          const TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(
              color: Color(0xFF9B59D0),
              fontWeight: FontWeight.w600,
            ),
          ),
          const TextSpan(text: '.'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
