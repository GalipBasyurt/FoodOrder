import 'package:food_order/config.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'filter_event.dart';
part 'filter_state.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState> {
  FilterBloc() : super(FilterState.initial()) {
    on<FilterSelectedEvent>((event, emit) {
      emit(
        state.copyWith(
          selectedIndex: event.selectedIndex,
          selectedFilterName: event.filterName,
        ),
      );
    });
    on<PriceRangeEvent>((event, emit) {
      emit(state.copyWith(minPrice: event.minPrice, maxPrice: event.maxPrice));
    });
    on<PriceSliderEvent>((event, emit) {
      emit(state.copyWith(selectedPrice: event.selectedPrice));
    });
    on<ClearAllItem>((event, emit) {
      emit(
        state.copyWith(
          selectedIndex: event.selectedIndex,
          selectedFilterName: event.filterName,
        ),
      );
    });
  }
}
