part of 'pull_to_refresh_bloc.dart';

sealed class PullToRefreshState extends Equatable {
  const PullToRefreshState();
}

final class PullToRefreshInitial extends PullToRefreshState {
  @override
  List<Object> get props => [];
}

class PullToRefreshLoading extends PullToRefreshState {
  final List<String> previousItems;
  const PullToRefreshLoading(this.previousItems);

  @override
  // TODO: implement props
  List<Object?> get props => [previousItems];
}

class PullToRefreshLoaded extends PullToRefreshState {
  final List<String> items;
  const PullToRefreshLoaded(this.items);

  @override
  // TODO: implement props
  List<Object?> get props => [items];
}
