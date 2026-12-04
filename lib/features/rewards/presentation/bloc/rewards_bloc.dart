import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jdonuts/features/rewards/data/repositories/rewards_repository.dart';
import 'package:jdonuts/features/rewards/presentation/bloc/rewards_event.dart';
import 'package:jdonuts/features/rewards/presentation/bloc/rewards_state.dart';

class RewardsBloc extends Bloc<RewardsEvent, RewardsState> {
  RewardsBloc(this._repository) : super(const RewardsInitial()) {
    on<RewardsDataRequested>(_onDataRequested);
    on<RewardsTabChanged>(_onTabChanged);
  }

  final RewardsRepository _repository;

  Future<void> _onDataRequested(
    RewardsDataRequested event,
    Emitter<RewardsState> emit,
  ) async {
    emit(const RewardsLoading());

    try {
      final data = await _repository.getRewardsData();
      emit(RewardsLoaded(data: data));
    } catch (error) {
      emit(RewardsError(error.toString()));
    }
  }

  void _onTabChanged(RewardsTabChanged event, Emitter<RewardsState> emit) {
    final currentState = state;

    if (currentState is RewardsLoaded) {
      emit(currentState.copyWith(selectedTab: event.tab));
    }
  }
}
