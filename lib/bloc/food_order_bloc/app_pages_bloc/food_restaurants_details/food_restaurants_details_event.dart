part of 'food_restaurants_details_bloc.dart';

abstract class FoodRestaurantsDetailsEvent extends Equatable {
  const FoodRestaurantsDetailsEvent();
}

class UpdateIndexEvent extends FoodRestaurantsDetailsEvent {
  final int newIndex;
  const UpdateIndexEvent(this.newIndex);

  @override
  List<Object> get props => [newIndex];
}

class GetItemQuantity extends FoodRestaurantsDetailsEvent {
  final int index;
  const GetItemQuantity(this.index);
  @override
  // TODO: implement props
  List<Object?> get props => [index];
}

class SwitchOnData extends FoodRestaurantsDetailsEvent {
  final bool switchValue;
  const SwitchOnData(this.switchValue);
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AddItem extends FoodRestaurantsDetailsEvent {
  final int index;
  const AddItem(this.index);

  @override
  List<Object?> get props => [index];
}

class RemoveItem extends FoodRestaurantsDetailsEvent {
  final int index;
  const RemoveItem(this.index);

  @override
  List<Object?> get props => [index];
}
