import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/screens/auth_flow_screen.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository repository;
  late AuthCubit cubit;

  setUp(() {
    repository = MockAuthRepository();
    cubit = AuthCubit(repository);
  });

  tearDown(() async {
    await cubit.close();
  });

  Future<void> pumpAuthScreen(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<AuthCubit>.value(
          value: cubit,
          child: const AuthFlowScreen(),
        ),
      ),
    );
  }

  Future<void> moveToNameStep() async {
    when(() => repository.requestOtp(any())).thenAnswer((_) async {});

    when(
      () => repository.verifyOtp(any(), any()),
    ).thenAnswer((_) async => true);

    cubit.start(AuthMode.register);
    cubit.setPhone('9254135592');

    await cubit.continueWithPhone();

    cubit.setOtp('123456');
    await cubit.verifyOtp();

    expect(cubit.state.step, AuthStep.name);
  }

  group('Login widget tests', () {
    testWidgets('displays validation error when phone number is empty', (
      tester,
    ) async {
      cubit.start(AuthMode.login);

      await pumpAuthScreen(tester);

      await tester.tap(find.text('CONTINUE'));
      await tester.pump();

      expect(cubit.state.phoneError, isNotEmpty);
      expect(find.text(cubit.state.phoneError), findsOneWidget);
    });

    testWidgets('displays validation error when phone number is invalid', (
      tester,
    ) async {
      cubit.start(AuthMode.login);

      await pumpAuthScreen(tester);

      await tester.enterText(find.byType(TextField).first, '12345');

      await tester.tap(find.text('CONTINUE'));
      await tester.pump();

      expect(cubit.state.phoneError, isNotEmpty);
      expect(find.text(cubit.state.phoneError), findsOneWidget);
    });
  });

  group('Registration widget tests', () {
    testWidgets('displays validation error when first name is empty', (
      tester,
    ) async {
      await moveToNameStep();

      await pumpAuthScreen(tester);

      await tester.tap(find.text('CONTINUE'));
      await tester.pump();

      expect(cubit.state.firstNameError, isNotEmpty);
      expect(find.text(cubit.state.firstNameError), findsOneWidget);

      expect(cubit.state.step, AuthStep.name);
    });

    testWidgets('continues to date of birth when first name is valid', (
      tester,
    ) async {
      await moveToNameStep();

      await pumpAuthScreen(tester);

      await tester.enterText(find.byType(TextField).first, 'Yaminn');

      await tester.tap(find.text('CONTINUE'));
      await tester.pump();

      expect(cubit.state.firstNameError, isEmpty);
      expect(cubit.state.step, AuthStep.dateOfBirth);
    });
  });
}
