import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:jdonuts/app/app.dart';
import 'package:jdonuts/app/localization/locale_cubit.dart';
import 'package:jdonuts/app/routes/app_routes.dart';
import 'package:jdonuts/core/config/app_config.dart';
import 'package:jdonuts/core/database/database_seeder.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/core/utils/app_bloc_observer.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';
import 'package:jdonuts/features/onboarding/data/onboarding_storage.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  final config = AppConfig.defaults();

  await setupLocator(config);
  await sl<DatabaseSeeder>().seedIfEmpty();
  await sl<LocaleCubit>().init();

  Bloc.observer = AppBlocObserver();

  final onboardingCompleted = await sl<OnboardingStorage>().isCompleted();

  final currentMember = await sl<AuthRepository>().getCurrentMember();

  final initialLocation = currentMember != null
      ? AppRoutes.home
      : !onboardingCompleted
      ? AppRoutes.onboarding
      : AppRoutes.auth.replaceFirst(':mode', 'login');

  runApp(App(initialLocation: initialLocation));

  FlutterNativeSplash.remove();
}
