part of 'filter_bloc.dart';

class FilterState extends Equatable {
  final int selectedIndex;
  final String? selectedFilterName;
  final double selectedPrice;

  final double minPrice;
  final double maxPrice;
  final List<int> selectedCheckboxes;

  // Initial state with no selection

  const FilterState({
    required this.selectedIndex,
    required this.selectedFilterName,
    required this.selectedPrice,
    required this.minPrice,
    required this.maxPrice,
    required this.selectedCheckboxes,
  });
  factory FilterState.initial() {
    return FilterState(
      selectedIndex: 0,
      selectedFilterName: '',
      selectedPrice: 0.0,
      minPrice: 0.0,
      maxPrice: 0.0,
      selectedCheckboxes: [],
    );
  }

  FilterState copyWith({
    int? selectedIndex,
    String? selectedFilterName,
    double? selectedPrice,
    double? minPrice,
    double? maxPrice,
    List<int>? selectedCheckboxes,
  }) {
    return FilterState(
        selectedIndex: selectedIndex ?? this.selectedIndex,
        selectedFilterName: selectedFilterName ?? this.selectedFilterName,
        selectedPrice: selectedPrice ?? this.selectedPrice,
        minPrice: minPrice ?? this.minPrice,
        maxPrice: maxPrice ?? this.maxPrice,
        selectedCheckboxes: selectedCheckboxes ?? this.selectedCheckboxes);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
        selectedIndex,
        selectedFilterName,
        selectedPrice,
        minPrice,
        maxPrice,
        selectedCheckboxes
      ];
}
