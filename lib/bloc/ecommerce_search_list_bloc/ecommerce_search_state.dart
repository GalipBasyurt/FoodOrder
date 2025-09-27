part of 'ecommerce_search_bloc.dart';

class EcommerceSearchState extends Equatable {
  final List<Map<String, dynamic>> recentSearches;

  EcommerceSearchState({List<Map<String, dynamic>>? recentSearches})
    : recentSearches =
          recentSearches ?? List.from(eAppArray.searchListData ?? []);

  EcommerceSearchState copyWith({List<Map<String, dynamic>>? recentSearches}) {
    return EcommerceSearchState(
      recentSearches: recentSearches ?? this.recentSearches,
    );
  }

  @override
  List<Object?> get props => [recentSearches]; // Corrected props implementation
}
