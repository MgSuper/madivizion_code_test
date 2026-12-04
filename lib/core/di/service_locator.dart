import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:jdonuts/app/localization/locale_cubit.dart';
import 'package:jdonuts/app/navigation/navigation_cubit.dart';
import 'package:jdonuts/app/theme/theme_cubit.dart';
import 'package:jdonuts/core/config/app_config.dart';
import 'package:jdonuts/core/database/app_database.dart';
import 'package:jdonuts/core/database/database_seeder.dart';
import 'package:jdonuts/core/network/api_client.dart';
import 'package:jdonuts/core/network/dio_factory.dart';
import 'package:jdonuts/features/auth/data/repositories/fake_auth_repository.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';
import 'package:jdonuts/features/home/data/repositories/home_repository.dart';
import 'package:jdonuts/features/home/presentation/bloc/home_bloc.dart';
import 'package:jdonuts/features/onboarding/data/onboarding_storage.dart';
import 'package:jdonuts/features/rewards/data/repositories/rewards_repository.dart';
import 'package:jdonuts/features/rewards/presentation/bloc/rewards_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> setupLocator(AppConfig config) async {
  // 1. Config first
  sl.registerSingleton<AppConfig>(config);

  // Local database and preferences
  sl.registerLazySingleton<AppDatabase>(AppDatabase.new);

  sl.registerLazySingleton<DatabaseSeeder>(
    () => DatabaseSeeder(sl<AppDatabase>()),
  );

  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepository(sl<AppDatabase>(), sl<AuthRepository>()),
  );

  sl.registerFactory<HomeBloc>(() => HomeBloc(sl<HomeRepository>()));

  final preferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(preferences);

  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  // Authentication
  sl.registerLazySingleton<AuthRepository>(
    () => FakeAuthRepository(
      database: sl<AppDatabase>(),
      secureStorage: sl<FlutterSecureStorage>(),
    ),
  );

  sl.registerFactory<NavigationCubit>(NavigationCubit.new);

  // Rewards
  sl.registerLazySingleton<RewardsRepository>(
    () => RewardsRepository(sl<AppDatabase>(), sl<AuthRepository>()),
  );

  sl.registerFactory<RewardsBloc>(() => RewardsBloc(sl<RewardsRepository>()));

  // 2. Network layer
  final dio = DioFactory.create();
  sl.registerSingleton(dio);
  sl.registerLazySingleton(() => ApiClient(sl()));

  // 3. UI State (Theme & Locale)
  // Use registerSingleton instead of Lazy if you plan to init them immediately
  sl.registerSingleton(ThemeCubit());
  sl.registerSingleton(LocaleCubit());

  if (!sl.isRegistered<OnboardingStorage>()) {
    sl.registerLazySingleton<OnboardingStorage>(
      SharedPrefsOnboardingStorage.new,
    );
  }
}
