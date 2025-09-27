part of 'pull_to_refresh_bloc.dart';

abstract class PullToRefreshEvent extends Equatable {
  const PullToRefreshEvent();
  @override
  List<Object?> get props => [];
}

class LoadPersons extends PullToRefreshEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class RefreshPersons extends PullToRefreshEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
