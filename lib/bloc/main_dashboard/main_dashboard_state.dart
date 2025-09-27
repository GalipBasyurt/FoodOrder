part of 'main_dashboard_bloc.dart';

class MainDashboardState extends Equatable {
  final int selectedIndex;
  const MainDashboardState({this.selectedIndex = 0});

  MainDashboardState copyWith({int? selectedIndex}) {
    return MainDashboardState(
        selectedIndex: selectedIndex ?? this.selectedIndex);
  }

  @override
  List<Object?> get props => [selectedIndex];
}
