import 'package:flutter_test/flutter_test.dart';
import 'package:jdonuts/features/auth/domain/validators/auth_validators.dart';

void main() {
  group('Phone validation', () {
    test('accepts valid Myanmar phone number', () {
      expect(AuthValidators.validatePhone('09254135592'), isNull);
    });

    test('accepts number with spaces and dashes', () {
      expect(AuthValidators.validatePhone('09 254-135592'), isNull);
    });

    test('normalizes phone number correctly', () {
      expect(AuthValidators.normalizePhone('09254135592'), '+959254135592');
    });

    test('rejects invalid phone number', () {
      expect(AuthValidators.validatePhone('123456'), isNotNull);
    });

    test('accepts phone number with Myanmar country code', () {
      expect(AuthValidators.validatePhone('+959254135592'), isNull);
    });

    test('rejects empty phone number', () {
      expect(AuthValidators.validatePhone(''), 'Enter a valid phone number.');
    });
  });

  group('Name validation', () {
    test('accepts English name', () {
      expect(AuthValidators.validateName('John'), isNull);
    });

    test('accepts Myanmar name', () {
      expect(AuthValidators.validateName('မောင်မောင်'), isNull);
    });

    test('rejects empty first name', () {
      expect(AuthValidators.validateName(''), isNotNull);
    });

    test('accepts empty optional last name', () {
      expect(AuthValidators.validateName('', required: false), isNull);
    });

    test('rejects digits in name', () {
      expect(AuthValidators.validateName('John123'), isNotNull);
    });

    test('rejects names longer than 50 characters', () {
      expect(AuthValidators.validateName('A' * 51), isNotNull);
    });

    test('trims whitespace when validating name', () {
      expect(AuthValidators.validateName('  John  '), isNull);
    });

    test('rejects special characters in name', () {
      expect(AuthValidators.validateName('John@'), isNotNull);
    });

    test('accepts name with exactly 50 characters', () {
      expect(AuthValidators.validateName('A' * 50), isNull);
    });
  });

  group('Date of birth validation', () {
    final today = DateTime(2026, 12, 4);

    test('accepts someone who is exactly 13', () {
      expect(
        AuthValidators.validateDateOfBirth(2013, 12, 4, today: today),
        isNull,
      );
    });

    test('rejects someone younger than 13', () {
      expect(
        AuthValidators.validateDateOfBirth(2013, 12, 5, today: today),
        isNotNull,
      );
    });

    test('rejects future date', () {
      expect(
        AuthValidators.validateDateOfBirth(2027, 1, 1, today: today),
        isNotNull,
      );
    });

    test('rejects invalid calendar date', () {
      expect(
        AuthValidators.validateDateOfBirth(2010, 4, 31, today: today),
        isNotNull,
      );
    });

    test('accepts February 29 in a leap year', () {
      expect(
        AuthValidators.validateDateOfBirth(2000, 2, 29, today: today),
        isNull,
      );
    });

    test('rejects February 29 in a non-leap year', () {
      expect(
        AuthValidators.validateDateOfBirth(2001, 2, 29, today: today),
        isNotNull,
      );
    });

    test('rejects someone one day before turning 13', () {
      expect(
        AuthValidators.validateDateOfBirth(
          2013,
          12,
          5,
          today: DateTime(2026, 12, 4),
        ),
        isNotNull,
      );
    });
  });
}
