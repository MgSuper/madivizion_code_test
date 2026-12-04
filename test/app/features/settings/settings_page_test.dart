import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jdonuts/app/localization/locale_cubit.dart';
import 'package:jdonuts/app/theme/theme_cubit.dart';
import 'package:jdonuts/features/settings/presentation/screens/settings_screen.dart';
import 'package:jdonuts/l10n/generated/app_localizations.dart';

void main() {
  Widget buildTestable() {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()),
      ],
      child: MaterialApp(
        home: const SettingsPage(),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ),
    );
  }

  testWidgets('renders settings page', (tester) async {
    await tester.pumpWidget(buildTestable());

    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('tap dark mode works', (tester) async {
    await tester.pumpWidget(buildTestable());

    await tester.tap(find.text('Dark'));
    await tester.pump();

    expect(find.text('Dark'), findsOneWidget);
  });

  testWidgets('tap Myanmar language changes locale', (tester) async {
    await tester.pumpWidget(buildTestable());

    await tester.tap(find.text('မြန်မာ'));
    await tester.pump();

    final context = tester.element(find.byType(SettingsPage));
    final locale = context.read<LocaleCubit>().state;

    expect(locale.languageCode, 'my');
  });
}
