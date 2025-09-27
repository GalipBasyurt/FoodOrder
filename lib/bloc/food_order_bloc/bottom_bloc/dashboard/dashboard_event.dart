part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object> get props => [];
}

class TabSelectedEvent extends DashboardEvent {
  final int selectedIndex;
  const TabSelectedEvent(this.selectedIndex);

  @override
  List<Object> get props => [selectedIndex];
}

class ResetTabEvent extends DashboardEvent {}
