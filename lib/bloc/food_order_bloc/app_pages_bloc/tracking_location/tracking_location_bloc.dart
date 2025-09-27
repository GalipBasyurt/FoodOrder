import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as location_package;
import 'package:permission_handler/permission_handler.dart';
import '../../../../config.dart';

part 'tracking_location_event.dart';
part 'tracking_location_state.dart';

class TrackingLocationBloc
    extends Bloc<TrackingLocationEvent, TrackingLocationState> {
  final location_package.Location location = location_package.Location();
  StreamSubscription<location_package.LocationData>? locationSubscription;
  TrackingLocationBloc() : super(TrackingLocationState.initial()) {
    on<StartLocationTracking>((event, emit) async {
      try {
        // Future operation
        Future<bool> checkServiceFuture = location.serviceEnabled();
        await checkServiceFuture.whenComplete(() async {
          bool serviceEnabled = await location.serviceEnabled();
          if (!serviceEnabled) {
            serviceEnabled = await location.requestService();
            if (!serviceEnabled) return;
          }
          location_package.PermissionStatus permissionGranted = await location
              .hasPermission();
          if (permissionGranted == PermissionStatus.denied) {
            permissionGranted = await location.requestPermission();
            if (permissionGranted != PermissionStatus.granted) return;
          }
          Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
          );
          location_package.LocationData locData = await location.getLocation();
          final newPosition = LatLng(
            locData.latitude ?? 0.0,
            locData.longitude ?? 0.0,
          );
          emit(
            state.copyWith(
              currentPosition: LatLng(position.latitude, position.longitude),
            ),
          );
          print("djfhhfhfhf $newPosition");
          emit(
            state.copyWith(
              currentPosition: LatLng(position.latitude, position.longitude),
            ),
          );
          // Emit new state when future completes
          emit(
            state.copyWith(
              currentPosition: newPosition,
              markers: {
                Marker(
                  markerId: const MarkerId('currentLocation'),
                  position: newPosition,
                  infoWindow: const InfoWindow(title: "You are here"),
                ),
              },
            ),
          );
        });
      } catch (e) {
        // Handle any errors
        print('Error getting location: $e');
      }
    });
  }
}
