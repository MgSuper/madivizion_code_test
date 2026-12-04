import 'package:equatable/equatable.dart';
import 'package:jdonuts/features/home/data/repositories/home_repository.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded(
    this.data, {
    this.isOffline = false,
    this.isRefreshing = false,
  });

  final HomeData data;
  final bool isOffline;
  final bool isRefreshing;

  @override
  List<Object?> get props => [data, isOffline, isRefreshing];
}

class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
