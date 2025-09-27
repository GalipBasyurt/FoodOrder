part of 'main_dashboard_bloc.dart';

abstract class MainDashboardEvent extends Equatable {
  const MainDashboardEvent();

  @override
  List<Object> get props => [];
}

class MainTabSelectedEvent extends MainDashboardEvent {
  final int selectedIndex;
  const MainTabSelectedEvent(this.selectedIndex);

  @override
  List<Object> get props => [selectedIndex];
}

class MainResetTabEvent extends MainDashboardEvent {}
