import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'pull_to_refresh_event.dart';
part 'pull_to_refresh_state.dart';

class PullToRefreshBloc extends Bloc<PullToRefreshEvent, PullToRefreshState> {
  PullToRefreshBloc() : super(PullToRefreshInitial()) {
    on<LoadPersons>(_onLoadPersons);
    on<RefreshPersons>(_onRefreshPersons);
  }

  Future<void> _onLoadPersons(
      LoadPersons event, Emitter<PullToRefreshState> emit) async {
    if (state is PullToRefreshLoaded &&
        (state as PullToRefreshLoaded).items.length >= 100) return;

    final currentList = state is PullToRefreshLoaded
        ? (state as PullToRefreshLoaded).items
        : <String>[];

    emit(PullToRefreshLoading(currentList));
    await Future.delayed(const Duration(seconds: 1));

    final nextBatch =
        List.generate(10, (i) => 'Person ${currentList.length + i + 1}');
    emit(PullToRefreshLoaded(currentList + nextBatch));
  }

  Future<void> _onRefreshPersons(
      RefreshPersons event, Emitter<PullToRefreshState> emit) async {
    final currentList = state is PullToRefreshLoaded
        ? (state as PullToRefreshLoaded).items
        : <String>[];

    if (currentList.length >= 100) return;

    emit(PullToRefreshLoading(currentList));
    await Future.delayed(const Duration(seconds: 1));

    final nextBatch =
        List.generate(10, (i) => 'Person ${currentList.length + i + 1}');
    emit(PullToRefreshLoaded(currentList + nextBatch));
  }
}
