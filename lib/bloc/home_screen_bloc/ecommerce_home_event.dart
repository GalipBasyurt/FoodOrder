part of 'ecommerce_home_bloc.dart';

abstract class EcommerceHomeEvent extends Equatable {
  const EcommerceHomeEvent();

  @override
  List<Object?> get props => [];
}

class TabSelectedData extends EcommerceHomeEvent {
  final int? index;
  const TabSelectedData(this.index);
  @override
  // TODO: implement props
  List<Object?> get props => [index];
}

class LikeEvent extends EcommerceHomeEvent {
  final int foodindex;
  const LikeEvent(this.foodindex);

  @override
  List<Object> get props => [foodindex];
}

class StartTimerEvent extends EcommerceHomeEvent {}

class TickTimerEvent extends EcommerceHomeEvent {}

class SearchCategoryEvent extends EcommerceHomeEvent {
  final String query;
  const SearchCategoryEvent(this.query);
  @override
  List<Object?> get props => [query];
}
