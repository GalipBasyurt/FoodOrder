import 'package:food_order/config.dart';

part 'main_dashboard_event.dart';
part 'main_dashboard_state.dart';

class MainDashboardBloc extends Bloc<MainDashboardEvent, MainDashboardState> {
  MainDashboardBloc() : super(const MainDashboardState(selectedIndex: 0)) {
    on<MainTabSelectedEvent>(changeIndexData);
    on<MainResetTabEvent>((event, emit) {
      emit(state.copyWith(selectedIndex: 0)); // set Home index
    });
  }
  void changeIndexData(
    MainTabSelectedEvent event,
    Emitter<MainDashboardState> emit,
  ) {
    emit(MainDashboardState(selectedIndex: event.selectedIndex));
  }
}
