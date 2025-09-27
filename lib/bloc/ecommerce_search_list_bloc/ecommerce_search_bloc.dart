import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/config.dart';
import 'package:food_order/screens/main_theme/index.dart';
part 'ecommerce_search_event.dart';
part 'ecommerce_search_state.dart';

class EcommerceSearchBloc
    extends Bloc<EcommerceSearchEvent, EcommerceSearchState> {
  EcommerceSearchBloc() : super(EcommerceSearchState()) {
    on<EcommerceSearchEvent>((event, emit) {});
    on<RemoveSearchItem>((event, emit) {
      // Copy the existing list and remove the item at index
      final updatedList = List<Map<String, dynamic>>.from(state.recentSearches);
      updatedList.removeAt(event.index);
      emit(state.copyWith(recentSearches: updatedList));
    });

    // Handle clear all search items event
    on<ClearAllSearch>((event, emit) {
      emit(state.copyWith(recentSearches: []));
    });
  }
}
