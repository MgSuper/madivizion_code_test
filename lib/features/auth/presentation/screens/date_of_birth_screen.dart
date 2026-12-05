import 'package:flutter/material.dart';
import 'package:jdonuts/app/theme/app_spacing.dart';
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_error_text.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_primary_button.dart';
import 'package:jdonuts/features/auth/presentation/widgets/auth_step_layout.dart';

class DateOfBirthScreen extends StatefulWidget {
  const DateOfBirthScreen({
    super.key,
    required this.state,
    required this.onDateChanged,
    required this.onContinue,
    required this.onGoToLogin,
  });

  final AuthState state;
  final ValueChanged<DateTime> onDateChanged;
  final VoidCallback onContinue;
  final VoidCallback onGoToLogin;

  @override
  State<DateOfBirthScreen> createState() => _DateOfBirthScreenState();
}

class _DateOfBirthScreenState extends State<DateOfBirthScreen> {
  int? _month;
  int? _day;
  int? _year;

  static const List<String> _months = [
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
    _loadInitialDate();
  }

  @override
  void didUpdateWidget(covariant DateOfBirthScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.state.dateOfBirth != widget.state.dateOfBirth) {
      _loadInitialDate();
    }
  }

  void _loadInitialDate() {
    final date = widget.state.dateOfBirth;

    _month = date?.month;
    _day = date?.day;
    _year = date?.year;
  }

  int get _daysInSelectedMonth {
    if (_month == null || _year == null) {
      return 31;
    }

    return DateTime(_year!, _month! + 1, 0).day;
  }

  void _updateDate({int? month, int? day, int? year}) {
    setState(() {
      if (month != null) _month = month;
      if (day != null) _day = day;
      if (year != null) _year = year;

      // Reset the day if it is invalid for the newly selected month.
      if (_day != null && _day! > _daysInSelectedMonth) {
        _day = null;
      }
    });

    if (_month != null && _day != null && _year != null) {
      final selectedDate = DateTime(_year!, _month!, _day!);

      // Ensure the selected date is a real calendar date.
      if (selectedDate.year == _year &&
          selectedDate.month == _month &&
          selectedDate.day == _day) {
        widget.onDateChanged(selectedDate);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentYear = DateTime.now().year;

    return AuthStepLayout(
      title: context.l10n.birthdayQuestion,
      description: context.l10n.enterDateOfBirth,
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.month,
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.sm),
          DropdownButtonFormField<int>(
            initialValue: _month,
            isExpanded: true,
            decoration: InputDecoration(
              hintText: context.l10n.selectMonth,
              border: OutlineInputBorder(),
            ),
            items: List.generate(
              _months.length,
              (index) => DropdownMenuItem(
                value: index + 1,
                child: Text(_months[index]),
              ),
            ),
            onChanged: widget.state.isLoading
                ? null
                : (value) {
                    if (value != null) _updateDate(month: value);
                  },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(context.l10n.day, style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.sm),
          DropdownButtonFormField<int>(
            initialValue: _day != null && _day! <= _daysInSelectedMonth
                ? _day
                : null,
            isExpanded: true,
            decoration: InputDecoration(
              hintText: context.l10n.selectDay,
              border: const OutlineInputBorder(),
            ),
            items: List.generate(
              _daysInSelectedMonth,
              (index) => DropdownMenuItem(
                value: index + 1,
                child: Text('${index + 1}'),
              ),
            ),
            onChanged: widget.state.isLoading
                ? null
                : (value) {
                    if (value != null) _updateDate(day: value);
                  },
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            context.l10n.year,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.sm),
          DropdownButtonFormField<int>(
            initialValue: _year,
            isExpanded: true,
            decoration: InputDecoration(
              hintText: context.l10n.selectYear,
              border: const OutlineInputBorder(),
            ),
            items: List.generate(currentYear - 1899, (index) {
              final year = currentYear - index;

              return DropdownMenuItem(value: year, child: Text('$year'));
            }),
            onChanged: widget.state.isLoading
                ? null
                : (value) {
                    if (value != null) _updateDate(year: value);
                  },
          ),
          if (widget.state.dateOfBirthError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            AuthErrorText(message: widget.state.dateOfBirthError),
          ],
          if (widget.state.generalError.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            AuthErrorText(message: widget.state.generalError),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AuthPrimaryButton(
              label: context.l10n.continueLabel,
              onPressed: widget.onContinue,
              isLoading: widget.state.isLoading,
              isEnabled: _month != null && _day != null && _year != null,
            ),

            if (widget.state.generalError.contains('already registered')) ...[
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: widget.state.isLoading ? null : widget.onGoToLogin,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.primary,
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    context.l10n.goToLogin,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
