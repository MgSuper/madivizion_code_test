import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/navigation/app_navigation_shell.dart';
import 'package:jdonuts/app/navigation/coming_soon_screen.dart';
import 'package:jdonuts/app/routes/app_routes.dart';
import 'package:jdonuts/core/database/app_database.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:jdonuts/features/auth/presentation/bloc/auth_state.dart';
import 'package:jdonuts/features/auth/presentation/screens/auth_flow_screen.dart';
import 'package:jdonuts/features/home/presentation/screens/home_screen.dart';
import 'package:jdonuts/features/onboarding/presentation/onboarding_screen.dart';
import 'package:jdonuts/features/product/presentation/product_detail_screen.dart';
import 'package:jdonuts/features/rewards/presentation/screens/rewards_screen.dart';
import 'package:jdonuts/features/settings/presentation/screens/settings_screen.dart';

class AppRouter {
  static GoRouter createRouter({required String initialLocation}) {
    return GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: AppRoutes.auth,
          builder: (context, state) {
            final mode = state.pathParameters['mode'] == 'register'
                ? AuthMode.register
                : AuthMode.login;

            return BlocProvider(
              create: (_) => AuthCubit(sl<AuthRepository>())..start(mode),
              child: const AuthFlowScreen(),
            );
          },
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return AppNavigationShell(navigationShell: navigationShell);
          },
          branches: [
            // Tab 1: Home
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.home,
                  builder: (context, state) => const HomeScreen(),
                ),
              ],
            ),

            // Tab 2: Rewards
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.rewards,
                  builder: (context, state) => const RewardsScreen(),
                ),
              ],
            ),

            // Tab 3: Profile
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.profile,
                  builder: (context, state) =>
                      const ComingSoonScreen(title: 'Profile'),
                ),
              ],
            ),

            // Tab 4: Wallet
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.wallet,
                  builder: (context, state) =>
                      const ComingSoonScreen(title: 'Wallet'),
                ),
              ],
            ),

            // Tab 5: Settings
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.settings,
                  builder: (context, state) => const SettingsPage(),
                ),
              ],
            ),
          ],
        ),

        // Product detail stays outside the five-tab navigation.
        GoRoute(
          path: '${AppRoutes.product}/:id',
          builder: (context, state) {
            final product = state.extra as Product?;

            if (product == null) {
              return const Scaffold(
                body: Center(child: Text('Product information unavailable')),
              );
            }

            return ProductDetailScreen(product: product);
          },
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
