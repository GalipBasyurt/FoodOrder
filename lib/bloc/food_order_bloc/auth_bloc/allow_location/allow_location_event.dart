part of 'allow_location_bloc.dart';

abstract class AllowLocationEvent extends Equatable {
  const AllowLocationEvent();
  @override
  List<Object> get props => [];
}

class UpdateJumpHeightEvent extends AllowLocationEvent {
  final double jumpHeight;
  const UpdateJumpHeightEvent({required this.jumpHeight});

  @override
  List<Object> get props => [jumpHeight];
}

class GetLocationAddress extends AllowLocationEvent {
  final Completer<void> completer; // No 'late', directly initialized
  const GetLocationAddress(this.completer); // Constructor requires Completer
  @override
  List<Object> get props => [completer];
}
