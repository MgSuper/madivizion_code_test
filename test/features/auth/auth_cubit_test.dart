import 'package:flutter_test/flutter_test.dart';
import 'package:jdonuts/features/auth/domain/entities/member.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository repository;
  late AuthCubit cubit;

  const testPhone = '+959254135592';

  final testMember = Member(
    id: 1,
    phone: testPhone,
    firstName: 'Test',
    lastName: 'Member',
    dateOfBirth: DateTime(1996, 10, 16),
    points: 680000,
    tier: 'Gold',
  );

  setUp(() {
    repository = MockAuthRepository();
    cubit = AuthCubit(repository);
  });

  tearDown(() async {
    await cubit.close();
  });

  group('Phone verification', () {
    test('does not request OTP when phone number is invalid', () async {
      cubit.setPhone('123456');

      await cubit.continueWithPhone();

      expect(cubit.state.phoneError, isNotEmpty);
      expect(cubit.state.step, AuthStep.phone);

      verifyNever(() => repository.requestOtp(any()));
    });

    test('moves to OTP step when phone number is valid', () async {
      when(() => repository.requestOtp(any())).thenAnswer((_) async {});

      cubit.setPhone('09254135592');

      await cubit.continueWithPhone();

      expect(cubit.state.step, AuthStep.otp);
      expect(cubit.state.phone, testPhone);
      expect(cubit.state.isLoading, false);

      verify(() => repository.requestOtp(testPhone)).called(1);
    });
  });

  group('OTP verification', () {
    setUp(() {
      when(() => repository.requestOtp(any())).thenAnswer((_) async {});

      when(
        () => repository.verifyOtp(any(), any()),
      ).thenAnswer((_) async => false);
    });

    test('shows an error when OTP has fewer than six digits', () async {
      cubit.setPhone('09254135592');
      await cubit.continueWithPhone();

      cubit.setOtp('123');

      await cubit.verifyOtp();

      expect(cubit.state.otpError, isNotEmpty);

      verifyNever(() => repository.verifyOtp(any(), any()));
    });

    test('increments attempts after incorrect OTP', () async {
      cubit.setPhone('09254135592');
      await cubit.continueWithPhone();

      cubit.setOtp('000000');

      await cubit.verifyOtp();

      expect(cubit.state.otpAttempts, 1);
      expect(cubit.state.otpError, isNotEmpty);
      expect(cubit.state.isOtpLocked, false);
    });

    test('locks verification after three incorrect attempts', () async {
      cubit.setPhone('09254135592');
      await cubit.continueWithPhone();

      for (var attempt = 0; attempt < 3; attempt++) {
        cubit.setOtp('000000');
        await cubit.verifyOtp();
      }

      expect(cubit.state.otpAttempts, 3);
      expect(cubit.state.isOtpLocked, true);
      expect(cubit.state.otpError, contains('Too many incorrect attempts'));
    });
  });

  group('Login', () {
    test('prompts registration when phone has no existing member', () async {
      when(() => repository.requestOtp(any())).thenAnswer((_) async {});

      when(
        () => repository.verifyOtp(any(), any()),
      ).thenAnswer((_) async => true);

      when(() => repository.login(any())).thenAnswer((_) async => null);

      cubit.setPhone('09254135592');
      await cubit.continueWithPhone();

      cubit.setOtp('123456');
      await cubit.verifyOtp();

      expect(cubit.state.step, AuthStep.phone);
      expect(cubit.state.showRegisterPrompt, true);
      expect(cubit.state.isAuthenticated, false);
    });

    test('authenticates an existing member after valid OTP', () async {
      when(() => repository.requestOtp(any())).thenAnswer((_) async {});

      when(
        () => repository.verifyOtp(any(), any()),
      ).thenAnswer((_) async => true);

      when(() => repository.login(any())).thenAnswer((_) async => testMember);

      cubit.setPhone('09254135592');
      await cubit.continueWithPhone();

      cubit.setOtp('123456');
      await cubit.verifyOtp();

      expect(cubit.state.isAuthenticated, true);
      expect(cubit.state.member?.id, testMember.id);
      expect(cubit.state.member?.fullName, 'Test Member');
    });
  });

  group('Registration', () {
    setUp(() {
      cubit.start(AuthMode.register);

      when(() => repository.requestOtp(any())).thenAnswer((_) async {});

      when(
        () => repository.verifyOtp(any(), any()),
      ).thenAnswer((_) async => true);
    });

    Future<void> moveToNameStep() async {
      cubit.setPhone('09254135592');
      await cubit.continueWithPhone();

      cubit.setOtp('123456');
      await cubit.verifyOtp();

      expect(cubit.state.step, AuthStep.name);
    }

    test('does not proceed when first name is empty', () async {
      await moveToNameStep();

      cubit.setFirstName('');
      cubit.setLastName('');

      await cubit.submitName();

      expect(cubit.state.step, AuthStep.name);
      expect(cubit.state.firstNameError, isNotEmpty);
    });

    test('moves to date of birth after valid name', () async {
      cubit.setFirstName('Test');
      cubit.setLastName('Member');

      await cubit.submitName();

      expect(cubit.state.step, AuthStep.dateOfBirth);
      expect(cubit.state.firstNameError, isEmpty);
    });

    test('shows an error when phone is already registered', () async {
      when(
        () => repository.register(
          phone: any(named: 'phone'),
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          dateOfBirth: any(named: 'dateOfBirth'),
        ),
      ).thenThrow(StateError('This phone number is already registered.'));

      cubit.setPhone('09254135592');
      cubit.setFirstName('Test');
      cubit.setDateOfBirth(DateTime(1996, 10, 16));

      await cubit.submitDateOfBirth();

      expect(cubit.state.generalError, contains('already registered'));
      expect(cubit.state.isLoading, false);
    });

    test('moves to welcome after successful registration', () async {
      when(
        () => repository.register(
          phone: any(named: 'phone'),
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
          dateOfBirth: any(named: 'dateOfBirth'),
        ),
      ).thenAnswer((_) async => testMember);

      cubit.setPhone('09254135592');
      cubit.setFirstName('Test');
      cubit.setLastName('Member');
      cubit.setDateOfBirth(DateTime(1996, 10, 16));

      await cubit.submitDateOfBirth();

      expect(cubit.state.step, AuthStep.welcome);
      expect(cubit.state.member?.fullName, 'Test Member');
      expect(cubit.state.isLoading, false);
      expect(cubit.state.isAuthenticated, false);
    });

    test('authenticates member after continuing from welcome', () async {
      cubit.emit(
        const AuthState(mode: AuthMode.register, step: AuthStep.welcome),
      );

      cubit.continueFromWelcome();

      expect(cubit.state.isAuthenticated, true);
    });
  });
}
