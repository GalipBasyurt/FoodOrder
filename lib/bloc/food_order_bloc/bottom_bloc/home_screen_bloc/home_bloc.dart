import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeState.initial()) {
    on<SearchDataEvent>((event, emit) {
      if (event.query.isEmpty) {
        emit(
          state.copyWith(
            filteredFoodCategories: appArray.foodParticularCategoriesList,
          ),
        );
      } else {
        List<Map<String, dynamic>> matches = [];
        List<Map<String, dynamic>> others = [];

        for (var restaurant in appArray.foodParticularCategoriesList) {
          String title = restaurant["title"]?.toLowerCase() ?? "";
          if (title.startsWith(event.query.toLowerCase())) {
            matches.add(restaurant);
          } else if (title.contains(event.query.toLowerCase())) {
            others.add(restaurant);
          }
        }
        emit(state.copyWith(filteredFoodCategories: [...matches, ...others]));
      }
    });

    ///select the Food Categories
    on<SelectFoodCategories>((event, emit) {
      emit(state.copyWith(selectedIndex: event.index));
    });

    ///like and unlike
    on<LikeFoodEvent>((event, emit) {
      final newLikedItems = Map<int, bool>.from(state.likedItems);
      // Toggle the like state for the specific index
      newLikedItems[event.foodindex] =
          !(newLikedItems[event.foodindex] ?? false);
      print("Updated likedItems: $newLikedItems"); // Debugging output
      // Emit a new state to trigger UI update
      emit(state.copyWith(likedItems: newLikedItems));
    });

    // Handle Top Discount Selection
    on<SelectTopDiscount>((event, emit) {
      emit(state.copyWith(selectedIndexFoods: event.selectedTopIndex));
    });

    // Handle Food Selection
    on<SelectFoodCategory>((event, emit) {
      emit(
        state.copyWith(
          selectedText: event.selectedText,
          selectedIndexFoods: event.selectedTopIndex,
        ),
      );
    });
    // Handle List 1 Selection
    on<SelectList1Item>((event, emit) {
      // Reset List 2 selections when changing List 1
      emit(
        state.copyWith(
          selectedList1Index: event.selectedList1Index,
          selectedList2Items: {}, // Reset selections
        ),
      );
    });

    // Handle List 2 Selection
    on<SelectList2Item>((event, emit) {
      Map<int, int?> newSelections = Map.from(state.selectedList2Items);
      newSelections[event.selectedList1Index] = event.selectedList2Index;

      emit(state.copyWith(selectedList2Items: newSelections));
    });
  }
}
