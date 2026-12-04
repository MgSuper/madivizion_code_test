import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeDataRequested extends HomeEvent {
  const HomeDataRequested();
}

class HomeConnectivityChanged extends HomeEvent {
  const HomeConnectivityChanged(this.isOffline);

  final bool isOffline;

  @override
  List<Object?> get props => [isOffline];
}
