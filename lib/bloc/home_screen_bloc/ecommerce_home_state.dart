part of 'ecommerce_home_bloc.dart';

class EcommerceHomeState extends Equatable {
  final int selectedIndexData;
  final Map<int, bool> likedItems;
  final int hours;
  final int minutes;
  final int seconds;
  final List<Map<String, dynamic>> filteredCategories;
  final List<Map<String, dynamic>> filteredSubCategoryList;

  EcommerceHomeState({
    List<Map<String, dynamic>>? filteredCategories,
    List<Map<String, dynamic>>? filteredSubCategoryList,
    this.hours = 0,
    this.minutes = 0,
    this.seconds = 0,
    required this.likedItems,
    this.selectedIndexData = 0,
  })  : filteredCategories =
            filteredCategories ?? List.from(eAppArray.categoryList ?? []),
        filteredSubCategoryList = filteredSubCategoryList ??
            List.from(eAppArray.findStyleSubCategoryList ?? []);

  EcommerceHomeState copyWith(
      {List<Map<String, dynamic>>? filteredCategories,
      List<Map<String, dynamic>>? filteredSubCategoryList,
      int? hours,
      int? minutes,
      int? seconds,
      Map<int, bool>? likedItems,
      int? selectedIndexData}) {
    return EcommerceHomeState(
      filteredCategories: filteredCategories ?? this.filteredCategories,
      filteredSubCategoryList:
          filteredSubCategoryList ?? this.filteredSubCategoryList,
      hours: hours ?? this.hours,
      minutes: minutes ?? this.minutes,
      seconds: seconds ?? this.seconds,
      likedItems: likedItems ?? this.likedItems,
      selectedIndexData: selectedIndexData ?? this.selectedIndexData,
    );
  }

  @override
  List<Object?> get props => [
        filteredCategories,
        filteredSubCategoryList,
        hours,
        minutes,
        seconds,
        likedItems,
        selectedIndexData
      ];
}
