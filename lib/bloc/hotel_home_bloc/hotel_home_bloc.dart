import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'hotel_home_event.dart';
part 'hotel_home_state.dart';

class HotelHomeBloc extends Bloc<HotelHomeEvent, HotelHomeState> {
  HotelHomeBloc() : super(HotelHomeState(isExpanded: false, wishItem: {})) {
    on<HotelHomeEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<WishListItemSelected>((event, emit) {
      final newLikedItemsData = Map<int, bool>.from(state.wishItem);
      // Toggle the like state for the specific index
      newLikedItemsData[event.index] =
          !(newLikedItemsData[event.index] ?? false);
      print("Updated likedItems: $newLikedItemsData"); // Debugging output
      // Emit a new state to trigger UI update
      emit(state.copyWith(wishItem: newLikedItemsData));
    });
    on<ToggleExpandEventData>((event, emit) {
      emit(HotelHomeState(isExpanded: !state.isExpanded, wishItem: {}));
    });
  }
}
