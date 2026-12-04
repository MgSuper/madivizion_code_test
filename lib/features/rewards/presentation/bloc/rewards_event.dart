import 'package:equatable/equatable.dart';

abstract class RewardsEvent extends Equatable {
  const RewardsEvent();

  @override
  List<Object?> get props => [];
}

class RewardsDataRequested extends RewardsEvent {
  const RewardsDataRequested();
}

class RewardsTabChanged extends RewardsEvent {
  const RewardsTabChanged(this.tab);

  final String tab;

  @override
  List<Object?> get props => [tab];
}
