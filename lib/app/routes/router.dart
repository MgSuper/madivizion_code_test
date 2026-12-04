import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/routes/app_routes.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/screens/auth_flow_screen.dart';
import 'package:jdonuts/features/home/presentation/home_screen.dart';
import 'package:jdonuts/features/onboarding/presentation/onboarding_screen.dart';
import 'package:jdonuts/features/settings/presentation/screens/settings_screen.dart';

class AppRouter {
  static GoRouter createRouter({required bool showOnboardingFirst}) {
    return GoRouter(
      initialLocation: showOnboardingFirst
          ? AppRoutes.onboarding
          : AppRoutes.home,
      routes: <RouteBase>[
        GoRoute(
          path: AppRoutes.onboarding,
          pageBuilder: (context, state) =>
              const MaterialPage(child: OnboardingScreen()),
        ),
        GoRoute(
          path: AppRoutes.auth,
          pageBuilder: (context, state) {
            final mode = state.pathParameters['mode'] == 'register'
                ? AuthMode.register
                : AuthMode.login;

            return MaterialPage(
              child: BlocProvider(
                create: (_) => AuthCubit(sl<AuthRepository>())..start(mode),
                child: const AuthFlowScreen(),
              ),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) =>
              const MaterialPage(child: HomeScreen()),
        ),
        GoRoute(
          path: AppRoutes.settings,
          pageBuilder: (context, state) =>
              const MaterialPage(child: SettingsPage()),
        ),
      ],
      errorBuilder: (context, state) => _ErrorScreen(error: state.error),
    );
  }
}

class _ErrorScreen extends StatelessWidget {
  const _ErrorScreen({this.error});

  final Exception? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation error')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          error?.toString() ?? 'Unknown routing error',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
