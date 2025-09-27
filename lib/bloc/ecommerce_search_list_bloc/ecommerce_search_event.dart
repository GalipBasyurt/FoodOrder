part of 'ecommerce_search_bloc.dart';

abstract class EcommerceSearchEvent extends Equatable {
  const EcommerceSearchEvent();
}

// Event to remove a single search item
class RemoveSearchItem extends EcommerceSearchEvent {
  final int index;
  const RemoveSearchItem(this.index);
  @override
  List<Object> get props => [index];
}

// Event to clear all search items
class ClearAllSearch extends EcommerceSearchEvent {
  @override
  List<Object?> get props => [];
}
