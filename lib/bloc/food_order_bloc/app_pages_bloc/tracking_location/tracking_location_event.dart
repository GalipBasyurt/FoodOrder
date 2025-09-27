part of 'tracking_location_bloc.dart';

abstract class TrackingLocationEvent extends Equatable {
  const TrackingLocationEvent();
}

class StartLocationTracking extends TrackingLocationEvent {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}
