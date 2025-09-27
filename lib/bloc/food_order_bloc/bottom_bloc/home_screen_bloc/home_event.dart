part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class SearchDataEvent extends HomeEvent {
  final String query;
  // final List<Map<String, dynamic>> localizedList;

  const SearchDataEvent(this.query);
  @override
  List<Object?> get props => [query];
}

class SelectFoodCategories extends HomeEvent {
  final int index;
  const SelectFoodCategories(this.index);
  @override
  List<Object?> get props => [index];
}

class LikeFoodEvent extends HomeEvent {
  final int foodindex;
  const LikeFoodEvent(this.foodindex);

  @override
  List<Object> get props => [foodindex];
}

class SelectTopDiscount extends HomeEvent {
  final int selectedTopIndex;
  const SelectTopDiscount(this.selectedTopIndex);
  @override
  // TODO: implement props
  List<Object?> get props => [selectedTopIndex];
}

class SelectFoodCategory extends HomeEvent {
  final String selectedText;
  final int selectedTopIndex;
  const SelectFoodCategory(this.selectedText, this.selectedTopIndex);

  @override
  List<Object?> get props => [selectedText, selectedTopIndex];
}

class SelectList1Item extends HomeEvent {
  final int selectedList1Index;

  SelectList1Item(this.selectedList1Index);
}

class SelectList2Item extends HomeEvent {
  final int selectedList1Index;
  final int selectedList2Index;

  SelectList2Item(this.selectedList1Index, this.selectedList2Index);
}
