part of 'hotel_home_bloc.dart';

class HotelHomeState extends Equatable {
  final Map<int, bool> wishItem;
  final bool isExpanded;

  const HotelHomeState({
    required this.isExpanded,
    required this.wishItem,
  });

  HotelHomeState copyWith({
    bool? isExpanded,
    Map<int, bool>? wishItem,
  }) {
    return HotelHomeState(
      isExpanded: isExpanded ?? this.isExpanded,
      wishItem: wishItem ?? this.wishItem,
    );
  }

  @override
  List<Object?> get props => [isExpanded, wishItem];
}
