part of 'hotel_home_bloc.dart';

abstract class HotelHomeEvent extends Equatable {
  const HotelHomeEvent();
}

class WishListItemSelected extends HotelHomeEvent {
  final int index;
  const WishListItemSelected(this.index);
  @override
  List<Object?> get props => [index];
}

class ToggleExpandEventData extends HotelHomeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}
