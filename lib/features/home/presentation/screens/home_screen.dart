import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:jdonuts/app/routes/app_routes.dart';
import 'package:jdonuts/core/di/service_locator.dart';
import 'package:jdonuts/features/home/presentation/bloc/home_bloc.dart';
import 'package:jdonuts/features/home/presentation/bloc/home_event.dart';
import 'package:jdonuts/features/home/presentation/bloc/home_state.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_banner_carousel.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_bottom_navigation.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_offline_banner.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_pinned_header.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_product_section.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_shop_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final int _selectedIndex = 0;

  void _onNavigationSelected(int index) {
    if (index == 4) {
      context.push('/settings');
      return;
    }

    if (index != 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Coming soon'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeBloc>()..add(const HomeDataRequested()),
      child: Scaffold(
        backgroundColor: const Color(0xFFEEF0F1),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HomeError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 40,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    Text(state.message),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeBloc>().add(const HomeDataRequested());
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state is HomeLoaded) {
              return SafeArea(
                bottom: false,
                child: RefreshIndicator(
                  onRefresh: () async {
                    final bloc = context.read<HomeBloc>();

                    bloc.add(const HomeDataRequested());

                    try {
                      await bloc.stream
                          .firstWhere(
                            (state) =>
                                state is HomeLoaded && !state.isRefreshing,
                          )
                          .timeout(const Duration(seconds: 10));
                    } on TimeoutException {
                      // Keep the existing screen visible if refresh takes too long.
                    }
                  },
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: HomePinnedHeaderDelegate(
                          member: state.data.member,
                        ),
                      ),

                      if (state.isOffline)
                        const SliverToBoxAdapter(child: HomeOfflineBanner()),

                      if (state.isRefreshing)
                        const SliverToBoxAdapter(
                          child: LinearProgressIndicator(
                            minHeight: 2,
                            color: Color(0xFF55C9E5),
                            backgroundColor: Color(0xFFEEF0F1),
                          ),
                        ),

                      SliverToBoxAdapter(
                        child: Container(
                          color: const Color(0xFFFFEBDD),
                          padding: const EdgeInsets.only(bottom: 20),
                          child: HomeBannerCarousel(
                            banners: state.data.banners,
                          ),
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: HomeProductSection(
                          title: 'Seasonal specials',
                          products: state.data.products
                              .where(
                                (product) => product.category == 'Seasonal',
                              )
                              .toList(),
                          onProductTap: (product) {
                            context.push(
                              '${AppRoutes.product}/${product.id}',
                              extra: product,
                            );
                          },
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: HomeProductSection(
                          title: 'Popular 🔥',
                          products: state.data.products
                              .where((product) => product.category == 'Popular')
                              .toList(),
                          onProductTap: (product) {
                            context.push(
                              '${AppRoutes.product}/${product.id}',
                              extra: product,
                            );
                          },
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: HomeProductSection(
                          title: 'Order again',
                          products: state.data.products
                              .where((product) => product.category == 'Classic')
                              .toList(),
                          onProductTap: (product) {
                            context.push(
                              '${AppRoutes.product}/${product.id}',
                              extra: product,
                            );
                          },
                        ),
                      ),

                      SliverToBoxAdapter(
                        child: HomeShopSection(shops: state.data.shops),
                      ),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
        bottomNavigationBar: HomeBottomNavigation(
          selectedIndex: _selectedIndex,
          onItemSelected: _onNavigationSelected,
        ),
      ),
    );
  }
}
