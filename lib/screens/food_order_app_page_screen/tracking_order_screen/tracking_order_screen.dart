import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_order_track_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class TrackingOrderScreen extends StatelessWidget {
  const TrackingOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(Sizes.s70),
            child: CommanWidget()
                .appBar(context, appFonts.trackingOrder)
                .paddingOnly(top: Sizes.s10),
          ),
          body: SingleChildScrollView(
            // physics: NeverScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AddCartWidget()
                    .deliveryAddressUi(
                      context,
                      minuts: "15-20 Min",
                      isLocationMarker: true,
                    )
                    .inkWell(
                      onTap: () => route.pushNamed(
                        context,
                        routeName.trackingLocationScreen,
                      ),
                    ),
                TextWidgetsCommon(
                  text: appFonts.orderStatus,
                  style: AppCss.metrophobicSemiBold16
                      .letterSpace(0.5)
                      .textHeight(1.9),
                ).paddingOnly(bottom: Sizes.s20),
                CommanOrderTrackWidget(
                  trackActiveImageName: eSvgAssets.trackOrderYellow,
                  trackInActiveImageName: eSvgAssets.trackOrderGray,
                  offsetYSize: -6,
                  activeDottedLineColor: appColor(
                    context,
                  ).appTheme.foodPrimaryColor,
                  inActiveDottedLineColor: Colors.grey,
                  statusTextStyle: AppCss.metrophobicMedium14
                      .textHeight(1.2)
                      .letterSpace(0.7)
                      .textColor(appColor(context).appTheme.darkText),
                  timeTextStyle: AppCss.metrophobicMedium14.textColor(
                    appColor(context).appTheme.lightText,
                  ),
                ),
                /* Container(
                      height: Sizes.s100,
                      margin: EdgeInsets.symmetric(
                          vertical: Sizes.s15, horizontal: Sizes.s15),
                      decoration: CommanWidget().boxShadowRoundedCorner(
                          context, 0,
                          colors: appTheme.black, radius: Sizes.s20),
                      child: Row(children: [
                        Container(
                            height: Sizes.s72,
                            width: Sizes.s72,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                    Radius.circular(AppRadius.r10)),
                                image: DecorationImage(
                                    image: AssetImage(eImageAssets.peopleImg),
                                    fit: BoxFit.fill))),
                        HSpace(Sizes.s10),
                        Expanded(
                            flex: 2,
                            child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidgetsCommon(
                                      text: language(
                                          context, appFonts.marvinMcKinney),
                                      style: AppCss.metrophobicBold16.textColor(
                                          appTheme.foodPrimaryColor)),
                                  TextWidgetsCommon(
                                          text: language(
                                              context, appFonts.ID73KBJ0393),
                                          style: AppCss.metrophobicRegular14
                                              .textColor(appTheme.white))
                                      .paddingOnly(top: Sizes.s8),
                                  TextWidgetsCommon(
                                          text: language(
                                              context, appFonts.foodCourier),
                                          style: AppCss.metrophobicRegular14
                                              .textColor(appTheme.white))
                                      .paddingOnly(top: Sizes.s8),
                                ])),
                        Row(children: [
                          SvgPicture.asset(eSvgAssets.chattIcon).inkWell(
                              onTap: () => route.pushNamed(
                                  context, routeName.chattingScreen)),
                          HSpace(Sizes.s10),
                          SvgPicture.asset(eSvgAssets.callIcon).inkWell(
                              onTap: () async {
                            final Uri phoneUri = Uri.parse(
                                'tel:+1234567890'); // Convert String to Uri
                            await launchUrl(phoneUri);
                          }),
                        ]),
                      ]).paddingAll(Sizes.s10)),*/
              ],
            ).padding(horizontal: Sizes.s15, top: Sizes.s15),
          ),
          bottomNavigationBar: CommanButton(text: appFonts.confirmDelivery)
              .inkWell(
                onTap: () =>
                    route.pushNamed(context, routeName.foodDeliveredScreen),
              )
              .marginOnly(left: Sizes.s15, right: Sizes.s15, bottom: Sizes.s20),
        ),
      ),
    );
  }
}
