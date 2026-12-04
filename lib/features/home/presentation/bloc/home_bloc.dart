import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jdonuts/features/home/data/repositories/home_repository.dart';
import 'package:jdonuts/features/home/presentation/bloc/home_event.dart';
import 'package:jdonuts/features/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._repository, {Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity(),
      super(const HomeInitial()) {
    on<HomeDataRequested>(_onHomeDataRequested);
    on<HomeConnectivityChanged>(_onConnectivityChanged);

    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      _handleConnectivityResults,
    );

    unawaited(_checkInitialConnectivity());
  }

  final HomeRepository _repository;
  final Connectivity _connectivity;

  late final StreamSubscription<List<ConnectivityResult>>
  _connectivitySubscription;

  bool _isOffline = true;

  // Development-only delay so the initial skeleton is easy to preview.
  static const Duration _debugSkeletonDelay = Duration(milliseconds: 1500);

  Future<void> _checkInitialConnectivity() async {
    try {
      final results = await _connectivity.checkConnectivity();
      await _handleConnectivityResults(results);
    } catch (_) {
      add(const HomeConnectivityChanged(true));
    }
  }

  Future<void> _handleConnectivityResults(
    List<ConnectivityResult> results,
  ) async {
    final hasNetwork = results.any(
      (result) => result != ConnectivityResult.none,
    );

    final isOnline = hasNetwork && await _hasInternetAccess();

    if (isClosed) return;

    final wasOffline = _isOffline;
    final isOffline = !isOnline;

    _isOffline = isOffline;
    add(HomeConnectivityChanged(isOffline));

    // Fetch data when the connection returns, not on every connectivity event.
    if (wasOffline && isOnline) {
      add(const HomeDataRequested());
    }
  }

  Future<bool> _hasInternetAccess() async {
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(seconds: 3));

      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  void _onConnectivityChanged(
    HomeConnectivityChanged event,
    Emitter<HomeState> emit,
  ) {
    final currentState = state;

    if (currentState is HomeLoaded) {
      emit(
        HomeLoaded(
          currentState.data,
          isOffline: event.isOffline,
          isRefreshing: currentState.isRefreshing,
        ),
      );
    }
  }

  Future<void> _onHomeDataRequested(
    HomeDataRequested event,
    Emitter<HomeState> emit,
  ) async {
    final currentState = state;

    if (currentState is HomeLoaded) {
      // Keep existing content visible during refresh.
      emit(
        HomeLoaded(
          currentState.data,
          isOffline: _isOffline,
          isRefreshing: true,
        ),
      );
    } else {
      emit(const HomeLoading());

      // Only delay the initial loading preview in debug mode.
      if (kDebugMode) {
        await Future<void>.delayed(_debugSkeletonDelay);
      }
    }

    try {
      final data = await _repository.getHomeData();

      emit(HomeLoaded(data, isOffline: _isOffline));
    } catch (error) {
      if (currentState is HomeLoaded) {
        // Restore existing content if refreshing fails.
        emit(HomeLoaded(currentState.data, isOffline: _isOffline));
      } else {
        emit(HomeError(error.toString()));
      }
    }
  }

  @override
  Future<void> close() async {
    await _connectivitySubscription.cancel();
    return super.close();
  }
}
