import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
// import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../config.dart';

part 'allow_location_event.dart';
part 'allow_location_state.dart';

class AllowLocationBloc extends Bloc<AllowLocationEvent, AllowLocationState> {
  late AnimationController _controller;
  AllowLocationBloc() : super(AllowLocationState.initial()) {
    on<GetLocationAddress>(fetchTheLocation);
    on<UpdateJumpHeightEvent>((event, emit) {
      emit(state.copyWith(jumpHeight: event.jumpHeight));
    });
  }
  void startJumping(TickerProvider vsync) {
    _controller = AnimationController(
      vsync: vsync,
      duration: Duration(milliseconds: 200),
      lowerBound: 0,
      upperBound: 1,
    )..repeat(reverse: true); // Jump continuously

    _controller.addListener(() {
      add(
        UpdateJumpHeightEvent(jumpHeight: _controller.value * -40),
      ); // Emit new jump height
    });
  }

  void stopJumping() {
    _controller.dispose();
  }

  Future<void> _onGetLocationAddress(
    GetLocationAddress event,
    Emitter<AllowLocationState> emit,
  ) async {
    // Simulating fetching location
    await Future.delayed(Duration(seconds: 2));
    event.completer.complete(); // Mark as completed
  }

  fetchTheLocation(
    GetLocationAddress event,
    Emitter<AllowLocationState> emit,
  ) async {
    var status = await Permission.location.status;
    if (status.isDenied || status.isPermanentlyDenied) {
      // Request permission if it's denied
      PermissionStatus permissionStatus = await Permission.location.request();
      if (permissionStatus.isDenied || permissionStatus.isPermanentlyDenied) {
        emit(
          state.copyWith(locationMessage: "Location permission is required!"),
        );
        return;
      }
    }
    // If permission is granted, fetch the location
    if (status.isGranted) {
      try {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        // Update location coordinates
        emit(
          state.copyWith(
            locationCoordinates:
                "Latitude: ${position.latitude}, Longitude: ${position.longitude}",
          ),
        );
        print("Current Address     yewey   ${state.locationCoordinates}");
        // Get the address from the coordinates
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        // Check if placemarks are found and update address
        if (placemarks.isNotEmpty) {
          emit(
            state.copyWith(
              currentAddressTxt:
                  "${placemarks[0].street}, ${placemarks[0].locality}, ${placemarks[0].country}",
            ),
          );
          session.currentAddres = state.currentAddressTxt;
          print("Current Address get the address${state.currentAddressTxt}");
        } else {
          emit(state.copyWith(currentAddressTxt: "No address found"));
        }
        event.completer.complete(); // Mark the task as completed
        print("Current Address get the address${state.currentAddressTxt}");
        emit(state.copyWith(locationMessage: "Location fetched successfully!"));
      } catch (e) {
        emit(state.copyWith(locationMessage: "Error fetching location: $e"));
        event.completer.completeError(e); // Mark as error if failed
      }
    }
  }
}
