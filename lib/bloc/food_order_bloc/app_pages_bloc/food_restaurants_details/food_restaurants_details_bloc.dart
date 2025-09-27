import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config.dart';

part 'food_restaurants_details_event.dart';
part 'food_restaurants_details_state.dart';

class FoodRestaurantsDetailsBloc
    extends Bloc<FoodRestaurantsDetailsEvent, FoodRestaurantsDetailsState> {
  FoodRestaurantsDetailsBloc() : super(FoodRestaurantsDetailsState.initial()) {
    on<UpdateIndexEvent>((event, emit) {
      emit(state.copyWith(currentIndex: event.newIndex));
    });

    on<GetItemQuantity>((event, emit) {
      int quantity = state.itemQuantities[event.index] ?? 0;
      print("Quantity: $quantity");
      // emit(state.copyWith(itemQuantities: ));
      //int quantity = 0;
    });

    on<SwitchOnData>((event, emit) {
      emit(state.copyWith(switchOn: event.switchValue));
    });

    on<AddItem>((event, emit) {
      final newQuantities = Map<int, int>.from(state.itemQuantities);
      newQuantities[event.index] = (newQuantities[event.index] ?? 0) + 1;
      emit(state.copyWith(itemQuantities: newQuantities));
    });

    on<RemoveItem>((event, emit) {
      final newQuantities = Map<int, int>.from(state.itemQuantities);
      if (newQuantities.containsKey(event.index)) {
        if (newQuantities[event.index]! > 1) {
          newQuantities[event.index] = newQuantities[event.index]! - 1;
        } else {
          newQuantities.remove(event.index);
        }
      }
      emit(state.copyWith(itemQuantities: newQuantities));
    });
  }
}
