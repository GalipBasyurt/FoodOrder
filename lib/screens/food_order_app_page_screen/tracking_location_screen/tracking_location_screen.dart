import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/tracking_location/tracking_location_bloc.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../config.dart';

class TrackingLocationScreen extends StatelessWidget {
  const TrackingLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    GoogleMapController? mapController;
    void moveCamera(GoogleMapController? mapController, LatLng position) {
      mapController?.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: position, zoom: 18.0),
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        top: true,
        bottom: false,
        child: Scaffold(
          extendBodyBehindAppBar: false,
          resizeToAvoidBottomInset: false,
          body: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              BlocConsumer<TrackingLocationBloc, TrackingLocationState>(
                listener: (context, state) {
                  if (state.currentPosition != null &&
                      state.currentPosition!.latitude != 0.0 &&
                      state.currentPosition!.longitude != 0.0) {
                    moveCamera(mapController, state.currentPosition!);
                  }
                },
                builder: (context, state) {
                  print("Current position: ${state.currentPosition}");
                  return (state.currentPosition != null &&
                          state.currentPosition!.latitude != 0.0 &&
                          state.currentPosition!.longitude != 0.0)
                      ? GoogleMap(
                          zoomGesturesEnabled: true,
                          initialCameraPosition: CameraPosition(
                            target:
                                state.currentPosition ??
                                const LatLng(20.5937, 78.9629),
                            zoom: state.currentPosition != null ? 18.0 : 4.0,
                          ),
                          onMapCreated: (GoogleMapController controller) {
                            mapController = controller;
                            if (state.currentPosition != null) {
                              moveCamera(mapController, state.currentPosition!);
                            }
                            context.read<TrackingLocationBloc>().add(
                              StartLocationTracking(),
                            );
                          },
                          myLocationEnabled: true,
                          myLocationButtonEnabled: true,
                          markers: state.markers,
                        )
                      : SafeArea(
                          child: Stack(
                            children: [
                              Container(
                                height: MediaQuery.of(context).size.height,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                      eImageAssets.trackScooter,
                                    ),
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              Image.asset(
                                    eImageAssets.backArrow,
                                    color: Colors.black,
                                    height: Sizes.s22,
                                    width: Sizes.s22,
                                  )
                                  .paddingOnly(top: Sizes.s52, left: Sizes.s21)
                                  .inkWell(onTap: () => route.pop(context)),
                            ],
                          ),
                        );
                },
              ),
              Container(
                height: Sizes.s100,
                margin: EdgeInsets.symmetric(
                  vertical: Sizes.s15,
                  horizontal: Sizes.s15,
                ),
                decoration: CommanWidget().boxShadowRoundedCorner(
                  context,
                  0,
                  colors: color.black,
                  radius: Sizes.s20,
                ),
                child: Row(
                  children: [
                    Container(
                      height: Sizes.s72,
                      width: Sizes.s72,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppRadius.r10),
                        ),
                        image: DecorationImage(
                          image: AssetImage(eImageAssets.peopleImg),
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                    HSpace(Sizes.s10),
                    Expanded(
                      flex: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidgetsCommon(
                            text: language(context, appFonts.marvinMcKinney),
                            style: AppCss.metrophobicBold16.textColor(
                              color.foodPrimaryColor,
                            ),
                          ),
                          TextWidgetsCommon(
                            text: language(context, appFonts.ID73KBJ0393),
                            style: AppCss.metrophobicRegular14.textColor(
                              color.white,
                            ),
                          ).paddingOnly(top: Sizes.s8),
                          TextWidgetsCommon(
                            text: language(context, appFonts.foodCourier),
                            style: AppCss.metrophobicRegular14.textColor(
                              color.white,
                            ),
                          ).paddingOnly(top: Sizes.s8),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        SvgPicture.asset(eSvgAssets.chattIcon).inkWell(
                          onTap: () => route.pushNamed(
                            context,
                            routeName.chattingScreen,
                          ),
                        ),
                        HSpace(Sizes.s10),
                        SvgPicture.asset(eSvgAssets.callIcon).inkWell(
                          onTap: () async {
                            final Uri phoneUri = Uri.parse(
                              'tel:+1234567890',
                            ); // Convert String to Uri
                            await launchUrl(phoneUri);
                          },
                        ),
                      ],
                    ),
                  ],
                ).paddingAll(Sizes.s10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
