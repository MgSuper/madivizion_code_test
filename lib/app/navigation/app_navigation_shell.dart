import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/navigation/navigation_cubit.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_bottom_navigation.dart';

class AppNavigationShell extends StatelessWidget {
  const AppNavigationShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<NavigationCubit>()..selectTab(navigationShell.currentIndex),
      child: BlocBuilder<NavigationCubit, int>(
        builder: (context, selectedIndex) {
          return Scaffold(
            backgroundColor: Colors.transparent,
            extendBody: true,
            body: navigationShell,
            bottomNavigationBar: HomeBottomNavigation(
              selectedIndex: navigationShell.currentIndex,
              onItemSelected: (index) {
                context.read<NavigationCubit>().selectTab(index);

                navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
