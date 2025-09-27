import 'package:equatable/equatable.dart';
import 'package:food_order/config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(const DashboardState(selectedIndex: 0)) {
    on<TabSelectedEvent>(changeIndexData);
    on<ResetTabEvent>((event, emit) {
      emit(state.copyWith(selectedIndex: 0)); // set Home index
    });
  }
  void changeIndexData(TabSelectedEvent event, Emitter<DashboardState> emit) {
    emit(DashboardState(selectedIndex: event.selectedIndex));
  }
}
