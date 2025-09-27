import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/hotel_home_bloc/hotel_home_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/comman_text_with_text_widget.dart';
import 'package:food_order/widgets/hotel_aboveSpDottedLineGapBeforeSp_widget.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class HotelDetailsWidget {
  Widget titleText(context, title, {bool? isPlantTheme}) {
    return TextWidgetsCommon(
      text: title ?? hotelFont.location,
      style: isPlantTheme == true
          ? AppCss.nunitoBold18
                .textHeight(1.9)
                .textColor(appColor(context).appTheme.ecommerceDarkColor)
          : AppCss.mulishBold17
                .textHeight(1.9)
                .textColor(appColor(context).appTheme.ecommerceDarkColor),
    );
  }

  final List<Widget> imageSliders = hotelArray.imageUrlsData.map((image) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomRight: Radius.circular(AppRadius.r30),
        bottomLeft: Radius.circular(AppRadius.r30),
      ),
      child: Image.asset(image, fit: BoxFit.cover, width: double.infinity),
    );
  }).toList();

  Widget locationUi(context) {
    return Transform.scale(
      scale: 1.05,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.r10),
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: Sizes.s135,
          child: Image.asset(
            hotelImageAssets.locationHotelMarker,
            height: Sizes.s135,
          ),
        ),
      ),
    );
  }

  Widget imageWithTextUi(context, imageName, title) {
    return Row(
      children: [
        SvgPicture.asset(
          imageName ?? hotelSvgAssets.airplane,
          color: appColor(context).isDarkMode == false ? null : appTheme.white,
          height: Sizes.s20,
          width: Sizes.s20,
        ),
        HSpace(Insets.i10),
        TextWidgetsCommon(
          text: title ?? hotelFont.closestAirpoty,
          style: AppCss.mulishMedium16.textColor(
            appColor(context).appTheme.ecommerceDarkColor,
          ),
        ),
      ],
    );
  }

  Widget textMoreReadAndLessDownArrow(
    context, {
    String? textData,
    TextStyle? textDataStyle,
  }) {
    final color = appColor(context).appTheme;
    return BlocBuilder<HotelHomeBloc, HotelHomeState>(
      builder: (context, state) {
        final isExpanded = state.isExpanded;
        return Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VSpace(Insets.i5),
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: ConstrainedBox(
                    constraints: isExpanded
                        ? const BoxConstraints()
                        : const BoxConstraints(maxHeight: 150),
                    // Adjust height
                    child: TextWidgetsCommon(
                      text: language(
                        context,
                        textData ?? hotelFont.detailsDescription,
                      ),
                      softWrap: true,
                      overflow: TextOverflow.fade,
                      style:
                          textDataStyle ??
                          AppCss.mulishRegular13
                              .textHeight(1.6)
                              .textColor(color.lightText),
                    ),
                  ),
                ),
              ],
            ),
            if (!isExpanded)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        appColor(context).isDarkMode == false
                            ? Colors.white60
                            : appColor(
                                context,
                              ).appTheme.hotelDarkColor.withValues(alpha: 0.2),
                        appColor(context).isDarkMode == false
                            ? Colors.white
                            : appColor(context).appTheme.hotelDarkColor,
                      ],
                    ),
                  ),
                ),
              ),
            Positioned(
              bottom: isExpanded ? -20 : -15,
              left: 0,
              right: 0,
              child: Center(
                child: IconButton(
                  icon: Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: appColor(context).isDarkMode == false
                        ? color.lightText.withValues(alpha: 0.3)
                        : Colors.white,
                    size: 30,
                  ),
                  onPressed: () {
                    context.read<HotelHomeBloc>().add(ToggleExpandEventData());
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget offersUi(context) {
    final color = appColor(context).appTheme;
    return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  hotelImageAssets.welcomeOfferIcon,
                  height: Sizes.s22,
                  width: Sizes.s22,
                ),
                HSpace(Insets.i4),
                TextWidgetsCommon(
                  text: hotelFont.welcomeOffer,
                  style: AppCss.mulishBold14.textColor(
                    color.hotelBookingPrimaryColor,
                  ),
                ),
              ],
            ),
            VSpace(Insets.i4),
            CommanRichtextWidget(
              titleTxt1: hotelFont.useCodeWelcome,
              style1: AppCss.mulishRegular13
                  .textHeight(1.5)
                  .textColor(color.lightText),
              titleTxt2: hotelFont.seetc,
              style2: AppCss.mulishMedium14
                  .textHeight(1.5)
                  .textDecoration(
                    TextDecoration.underline,
                    color: color.hotelBookingPrimaryColor,
                  )
                  .textColor(color.hotelBookingPrimaryColor),
            ),
          ],
        )
        .padding(horizontal: Sizes.s15, vertical: Sizes.s12)
        .decorated(
          color: color.hotelBookingPrimaryColor.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(AppRadius.r10),
        );
  }

  // Widget contactDetailsUi(context) {
  //   final color = appColor(context).appTheme;
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       Row(
  //         children: [
  //           ImageWithCircleWidgets(
  //             image: hotelImageAssets.hotelPersonIcon,
  //             backColor: appColor(context).isDarkMode == false
  //                 ? color.ecommerceElementBgColor
  //                 : color.hotelDarkModeColor,
  //             imgColor: appColor(context).isDarkMode == false
  //                 ? null
  //                 : color.white,
  //             cHeight: Sizes.s36,
  //             cWidth: Sizes.s36,
  //             paddingSizeHorizontal: Sizes.s7,
  //             paddingSizeVertical: Sizes.s7,
  //           ).padding(right: Sizes.s6),
  //           Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               TextWidgetsCommon(
  //                 text: hotelFont.devonLane,
  //                 style: AppCss.mulishBold16
  //                     .textHeight(1.5)
  //                     .textColor(color.ecommerceDarkColor),
  //               ),
  //               TextWidgetsCommon(
  //                 text: hotelFont.receptionist,
  //                 style: AppCss.mulishLight13
  //                     .textHeight(1.3)
  //                     .textColor(color.hotelHomeLightColor),
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //       Row(
  //         children: hotelArray.imageIconsList!.map((item) {
  //           return ImageWithCircleWidgets(
  //             image: item["imageName"],
  //             imgColor: color.white,
  //             backColor: color.hotelBookingPrimaryColor,
  //             cHeight: Sizes.s36,
  //             cWidth: Sizes.s36,
  //             paddingSizeHorizontal: Sizes.s8,
  //             paddingSizeVertical: Sizes.s8,
  //           ).padding(horizontal: Sizes.s5);
  //         }).toList(),
  //       ),
  //     ],
  //   );
  // }

  Widget transportDetailsDataUi(context) {
    final color = appColor(context).appTheme;
    return Column(
      children: [
        VSpace(Insets.i10),
        CommanTextWithTextWidget(
          title: hotelFont.equitiMetroStation,
          styleLeft: AppCss.mulishMedium14.textColor(color.lightText),
          price: hotelFont.km1,
          styleRight: AppCss.mulishMedium14.textColor(color.lightText),
        ),
        VSpace(Insets.i10),
        CommanTextWithTextWidget(
          title: hotelFont.dubaiInternetCityStation,
          styleLeft: AppCss.mulishMedium14.textColor(color.lightText),
          price: hotelFont.km2,
          styleRight: AppCss.mulishMedium14.textColor(color.lightText),
        ),
        VSpace(Insets.i20),
        HotelDetailsWidget().imageWithTextUi(
          context,
          hotelSvgAssets.airplane,
          hotelFont.closestAirpoty,
        ),
        VSpace(Insets.i10),
        CommanTextWithTextWidget(
          title: hotelFont.dubaiInternationalAirport,
          styleLeft: AppCss.mulishMedium14.textColor(color.lightText),
          price: hotelFont.km3,
          styleRight: AppCss.mulishMedium14.textColor(color.lightText),
        ),
        HotelAbovespdottedlinegapbeforespWidget(
          aboveSp: Insets.i28,
          beforeSp: Insets.i28,
        ),
      ],
    );
  }
}
