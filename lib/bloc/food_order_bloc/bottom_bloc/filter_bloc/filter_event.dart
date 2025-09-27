part of 'filter_bloc.dart';

abstract class FilterEvent extends Equatable {
  const FilterEvent();
}

class FilterSelectedEvent extends FilterEvent {
  final int selectedIndex;
  final String filterName;

  const FilterSelectedEvent(this.selectedIndex, this.filterName);

  @override
  // TODO: implement props
  List<Object?> get props => [selectedIndex, filterName];
}

class PriceRangeEvent extends FilterEvent {
  final double minPrice;
  final double maxPrice;

  const PriceRangeEvent({required this.minPrice, required this.maxPrice});
  @override
  // TODO: implement props
  List<Object?> get props => [minPrice, maxPrice];
}

class PriceSliderEvent extends FilterEvent {
  final double selectedPrice;
  const PriceSliderEvent({required this.selectedPrice});

  @override
  // TODO: implement props
  List<Object?> get props => [selectedPrice];
}

class ToggleCheckboxEvent extends FilterEvent {
  final int index;

  const ToggleCheckboxEvent(this.index);

  @override
  List<Object?> get props => [index];
}

class ClearAllItem extends FilterEvent {
  final int selectedIndex;
  final String filterName;

  const ClearAllItem(this.selectedIndex, this.filterName);
  @override
  // TODO: implement props
  List<Object?> get props => [selectedIndex, filterName];
}
