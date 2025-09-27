part of 'food_restaurants_details_bloc.dart';

class FoodRestaurantsDetailsState extends Equatable {
  final bool switchOn;
  final int currentIndex;
  final Map<int, int> itemQuantities;
  final double itemPrice;
  const FoodRestaurantsDetailsState(
      this.currentIndex, this.itemQuantities, this.switchOn, this.itemPrice);

  int get totalItems => itemQuantities.values.fold(0, (sum, qty) => sum + qty);
  double get totalPrice => totalItems * itemPrice;
  factory FoodRestaurantsDetailsState.initial() {
    return FoodRestaurantsDetailsState(0, {}, true, 0.9);
  }
  FoodRestaurantsDetailsState copyWith(
      {int? currentIndex,
      Map<int, int>? itemQuantities,
      bool? switchOn,
      double? itemPrice}) {
    return FoodRestaurantsDetailsState(
      currentIndex ?? this.currentIndex,
      itemQuantities ?? this.itemQuantities,
      switchOn ?? this.switchOn,
      itemPrice ?? this.itemPrice,
    );
  }

  @override
  List<Object?> get props =>
      [currentIndex, itemQuantities, switchOn, itemPrice];
}
