part of 'allow_location_bloc.dart';

class AllowLocationState extends Equatable {
  final String locationMessage;
  final String currentAddressTxt;
  final String locationCoordinates;
  final double jumpHeight;
  final bool isJumping;

  const AllowLocationState({
    required this.locationMessage,
    required this.currentAddressTxt,
    required this.locationCoordinates,
    required this.jumpHeight,
    required this.isJumping,
  });

  factory AllowLocationState.initial() {
    return const AllowLocationState(
      locationMessage: "Press the button to get location",
      currentAddressTxt: "",
      locationCoordinates: "",
      jumpHeight: 0,
      isJumping: false,
    );
  }

  // CopyWith method to create a new state while keeping previous values
  AllowLocationState copyWith(
      {String? locationMessage,
      String? currentAddressTxt,
      String? locationCoordinates,
      double? jumpHeight,
      bool? isJumping}) {
    return AllowLocationState(
      locationMessage: locationMessage ?? this.locationMessage,
      currentAddressTxt: currentAddressTxt ?? this.currentAddressTxt,
      locationCoordinates: locationCoordinates ?? this.locationCoordinates,
      jumpHeight: jumpHeight ?? this.jumpHeight,
      isJumping: isJumping ?? this.isJumping,
    );
  }

  @override
  List<Object?> get props => [
        locationMessage,
        currentAddressTxt,
        locationCoordinates,
        jumpHeight,
        isJumping
      ];
}
