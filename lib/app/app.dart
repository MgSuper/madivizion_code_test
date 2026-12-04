import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/localization/locale_cubit.dart';
import 'package:jdonuts/app/routes/router.dart';
import 'package:jdonuts/app/theme/app_theme.dart';
import 'package:jdonuts/app/theme/theme_cubit.dart';
import 'package:jdonuts/core/config/app_config.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/l10n/generated/app_localizations.dart';

class App extends StatelessWidget {
  const App({super.key, required this.showOnboardingFirst});

  final bool showOnboardingFirst;

  @override
  Widget build(BuildContext context) {
    final config = sl<AppConfig>();
    final GoRouter router = AppRouter.createRouter(
      showOnboardingFirst: showOnboardingFirst,
    );
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<ThemeCubit>()),
        BlocProvider.value(value: sl<LocaleCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              final Widget child = MaterialApp.router(
                title: config.appName,
                debugShowCheckedModeBanner: false,
                routerConfig: router,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: mode,
                locale: locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                builder: (context, child) {
                  return child!;
                },
              );

              return child;
            },
          );
        },
      ),
    );
  }
}
