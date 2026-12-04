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

class App extends StatefulWidget {
  const App({super.key, required this.initialLocation});

  final String initialLocation;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();

    _router = AppRouter.createRouter(initialLocation: widget.initialLocation);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = sl<AppConfig>();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<ThemeCubit>()),
        BlocProvider.value(value: sl<LocaleCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp.router(
                title: config.appName,
                debugShowCheckedModeBanner: false,
                routerConfig: _router,
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: mode,
                locale: locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
              );
            },
          );
        },
      ),
    );
  }
}
