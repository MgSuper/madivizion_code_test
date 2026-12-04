abstract final class AuthValidators {
  static const minimumAge = 13;

  /// Removes spaces and dashes, then removes one leading zero.
  /// Example: 09254135592 -> +959254135592
  static String normalizePhone(String input) {
    var digits = input.replaceAll(RegExp(r'[\s-]'), '');

    if (digits.startsWith('+95')) {
      digits = digits.substring(3);
    }

    if (digits.startsWith('0')) {
      digits = digits.substring(1);
    }

    return '+95$digits';
  }

  /// After normalization, must be 9 followed by 7–9 digits.
  static String? validatePhone(String input) {
    var digits = input.replaceAll(RegExp(r'[\s-]'), '');

    if (digits.startsWith('+95')) {
      digits = digits.substring(3);
    }

    if (digits.startsWith('0')) {
      digits = digits.substring(1);
    }

    if (!RegExp(r'^9\d{7,9}$').hasMatch(digits)) {
      return 'Enter a valid phone number.';
    }

    return null;
  }

  /// Supports Latin and Myanmar script names.
  /// First name is required; last name is optional.
  static String? validateName(String input, {bool required = true}) {
    final name = input.trim();

    if (name.isEmpty) {
      return required ? 'This field is required.' : null;
    }

    if (name.length > 50) {
      return 'Maximum 50 characters allowed.';
    }

    final validCharacters = RegExp(
      r'^[a-zA-Z\u1000-\u109F\uAA60-\uAA7F\uA9E0-\uA9FF ]+$',
    );

    if (!validCharacters.hasMatch(name)) {
      return 'Use letters and spaces only.';
    }

    return null;
  }

  /// Validates a real calendar date and minimum age.
  static String? validateDateOfBirth(
    int year,
    int month,
    int day, {
    DateTime? today,
  }) {
    final date = DateTime(year, month, day);

    // DateTime normalizes invalid dates, so compare all components.
    if (date.year != year || date.month != month || date.day != day) {
      return 'Enter a valid date of birth.';
    }

    final currentDate = today ?? DateTime.now();
    final normalizedToday = DateTime(
      currentDate.year,
      currentDate.month,
      currentDate.day,
    );

    if (date.isAfter(normalizedToday)) {
      return 'Date of birth cannot be in the future.';
    }

    var age = normalizedToday.year - year;

    if (normalizedToday.month < month ||
        (normalizedToday.month == month && normalizedToday.day < day)) {
      age--;
    }

    if (age < minimumAge) {
      return 'You must be at least $minimumAge years old.';
    }

    return null;
  }
}
