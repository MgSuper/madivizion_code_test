import 'package:equatable/equatable.dart';
import 'package:jdonuts/features/rewards/data/repositories/rewards_repository.dart';

abstract class RewardsState extends Equatable {
  const RewardsState();

  @override
  List<Object?> get props => [];
}

class RewardsInitial extends RewardsState {
  const RewardsInitial();
}

class RewardsLoading extends RewardsState {
  const RewardsLoading();
}

class RewardsLoaded extends RewardsState {
  const RewardsLoaded({required this.data, this.selectedTab = 'earn'});

  final RewardsData data;
  final String selectedTab;

  RewardsLoaded copyWith({RewardsData? data, String? selectedTab}) {
    return RewardsLoaded(
      data: data ?? this.data,
      selectedTab: selectedTab ?? this.selectedTab,
    );
  }

  @override
  List<Object?> get props => [data, selectedTab];
}

class RewardsError extends RewardsState {
  const RewardsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
