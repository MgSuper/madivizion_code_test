import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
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

    final isOffline = !isOnline;
    _isOffline = isOffline;
    add(HomeConnectivityChanged(isOffline));

    if (isOnline) {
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
      emit(
        HomeLoaded(
          currentState.data,
          isOffline: currentState.isOffline,
          isRefreshing: true,
        ),
      );
    } else {
      emit(const HomeLoading());
    }

    try {
      final data = await _repository.getHomeData();

      // final latestState = state;
      final isOffline = _isOffline;

      emit(HomeLoaded(data, isOffline: isOffline));
    } catch (error) {
      final latestState = state;

      if (latestState is HomeLoaded) {
        emit(HomeLoaded(latestState.data, isOffline: latestState.isOffline));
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
