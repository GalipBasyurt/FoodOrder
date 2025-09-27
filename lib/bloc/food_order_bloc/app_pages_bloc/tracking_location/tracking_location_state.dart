part of 'tracking_location_bloc.dart';

class TrackingLocationState extends Equatable {
  final LatLng? currentPosition;
  final Set<Marker> markers;

  const TrackingLocationState({this.currentPosition, required this.markers});
  factory TrackingLocationState.initial() {
    return const TrackingLocationState(
        currentPosition: LatLng(0.0, 0.0), markers: {});
  }

  TrackingLocationState copyWith(
      {LatLng? currentPosition, Set<Marker>? markers}) {
    return TrackingLocationState(
      currentPosition: currentPosition ?? this.currentPosition,
      markers: markers ?? this.markers,
    );
  }

  @override
  List<Object?> get props => [currentPosition, markers];
}
