import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jdonuts/app/localization/locale_cubit.dart';
import 'package:jdonuts/app/routes/router.dart';
import 'package:jdonuts/app/theme/theme_cubit.dart';
import 'package:jdonuts/core/config/app_config.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    await sl.reset();

    SharedPreferences.setMockInitialValues({});

    await setupLocator(AppConfig.defaults());
  });

  tearDown(() async {
    await sl.reset();
  });

  Widget buildTestable() {
    final router = AppRouter.createRouter(initialLocation: '/');

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ),
    );
  }

  testWidgets('home route loads', (tester) async {
    await tester.pumpWidget(buildTestable());

    // Allow the Home screen and its database data to load.
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('Home'), findsWidgets);
  });
}
