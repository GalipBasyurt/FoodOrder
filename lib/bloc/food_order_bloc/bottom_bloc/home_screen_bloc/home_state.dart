part of 'home_bloc.dart';

class HomeState extends Equatable {
  final int selectedIndex;
  final List<Map<String, dynamic>> filteredFoodCategories;
  final bool isLiked;
  final TextEditingController searchFoodCategoriesParticularController;
  final String? selectedText;
  final int selectedIndexFoods;
  final Map<int, bool> likedItems; // Track liked state per index
  final int selectedList1Index;
  final Map<int, int?> selectedList2Items;

  const HomeState({
    required this.selectedIndex,
    required this.filteredFoodCategories,
    required this.searchFoodCategoriesParticularController,
    required this.isLiked,
    required this.selectedText,
    required this.likedItems,
    required this.selectedIndexFoods,
    required this.selectedList1Index,
    required this.selectedList2Items,
  });

  // Initial State
  factory HomeState.initial() {
    return HomeState(
      selectedIndex: 0,
      filteredFoodCategories: List.from(appArray.foodParticularCategoriesList),
      searchFoodCategoriesParticularController: TextEditingController(),
      isLiked: false,
      selectedText: "",
      likedItems: {},
      selectedIndexFoods: -1,
      selectedList1Index: -1,
      selectedList2Items: {},
    );
  }

  HomeState copyWith({
    int? selectedIndex,
    List<Map<String, dynamic>>? filteredFoodCategories,
    TextEditingController? searchFoodCategoriesParticularController,
    bool? isLiked,
    String? selectedText,
    int? selectedIndexFoods,
    Map<int, bool>? likedItems,
    int? selectedList1Index,
    Map<int, int?>? selectedList2Items,
  }) {
    return HomeState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      filteredFoodCategories:
          filteredFoodCategories ?? this.filteredFoodCategories,
      searchFoodCategoriesParticularController:
          searchFoodCategoriesParticularController ??
              this.searchFoodCategoriesParticularController,
      isLiked: isLiked ?? this.isLiked,
      selectedText: selectedText ?? this.selectedText,
      selectedIndexFoods: selectedIndexFoods ?? this.selectedIndexFoods,
      likedItems: likedItems ?? this.likedItems,
      selectedList1Index: selectedList1Index ?? this.selectedList1Index,
      selectedList2Items: selectedList2Items ?? this.selectedList2Items,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
        selectedIndex,
        filteredFoodCategories,
        searchFoodCategoriesParticularController,
        isLiked,
        selectedText,
        selectedIndexFoods,
        likedItems,
        selectedList1Index,
        selectedList2Items
      ];
}
