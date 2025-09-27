import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/food_restaurants_details/food_restaurants_details_bloc.dart';
import 'package:food_order/bloc/home_screen_bloc/ecommerce_home_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/hotel_home_widget.dart';
import 'package:food_order/widgets/hotel_image_with_text_widget.dart';
import 'package:food_order/widgets/hotel_top_destination_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class HotelChooseRoomWidget {
  Widget imageData(
    context,
    image, {
    BoxFit? fit,
    double? imageHeight,
    double? width,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(AppRadius.r9),
        topRight: Radius.circular(AppRadius.r9),
      ),
      child: Image.asset(
        image,
        fit: fit ?? BoxFit.cover,
        height: imageHeight,
        width: width ?? double.infinity,
      ),
    );
  }

  Widget freeCancellationWithPrice(context, cancelPrice) {
    final color = appColor(context).appTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                TextWidgetsCommon(
                  text: "● ",
                  style: AppCss.mulishMedium14
                      .textHeight(1.5)
                      .textColor(color.lightText),
                ),
                TextWidgetsCommon(
                  text: hotelFont.freeCancellation,
                  style: AppCss.mulishMedium12
                      .textHeight(1.5)
                      .textColor(color.hotelBookingPrimaryColor),
                ),
              ],
            ),
            SizedBox(height: 2),
            TextWidgetsCommon(
              text: hotelFont.freeCancellationBefore,
              style: AppCss.mulishMedium12
                  .textHeight(1.5)
                  .textColor(
                    appColor(context).isDarkMode == false
                        ? color.lightText
                        : color.white,
                  ),
            ),
          ],
        ).padding(right: Sizes.s20),
        TextWidgetsCommon(
          text:
              "+${language(context, cancelPrice)}" ??
              " +${language(context, hotelFont.dollerPrice4)}",
          style: AppCss.mulishMedium12
              .textHeight(1.5)
              .textColor(
                appColor(context).isDarkMode == false
                    ? color.lightText
                    : color.white,
              ),
        ).padding(top: Sizes.s10),
      ],
    );
  }

  Widget sliderWithIndicatorUi(
    context,
    imageSliders,
    dotCountArrayList,
    dotSize, {
    Size? activeSize,
    double? imageHeight,
    double? spceingBetweenDot,
    Color? activeColor,
    Color? inactiveColor,
  }) {
    final color = appColor(context).appTheme;
    return BlocBuilder<FoodRestaurantsDetailsBloc, FoodRestaurantsDetailsState>(
      builder: (context, state) {
        return Column(
          children: [
            CarouselSlider(
              items: imageSliders,
              options: CarouselOptions(
                height: MediaQuery.of(context).size.height * imageHeight!,
                autoPlay: true,
                viewportFraction: 1.0,
                onPageChanged: (index, reason) => context
                    .read<FoodRestaurantsDetailsBloc>()
                    .add(UpdateIndexEvent(index)),
              ),
            ),
            VSpace(Insets.i8),
            DotsIndicator(
              dotsCount: hotelArray.imageUrlsData.length,
              position: state.currentIndex.toDouble(),
              decorator: DotsDecorator(
                size: Size.square(dotSize ?? 7.0),
                activeSize: activeSize ?? Size(24.0, 6.0),
                activeColor: activeColor ?? color.hotelBookingPrimaryColor,
                color: inactiveColor ?? color.hotelDashColor,
                spacing: EdgeInsets.symmetric(
                  horizontal: spceingBetweenDot ?? 1.0,
                ),
                activeShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(34.0),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget hotelSpceialFacilityUi(context, Map<String, dynamic> item) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: (item['icons'] as List<Map<String, dynamic>>)
            .map(
              (iconItem) => HotelImageWithTextWidget(
                imageName: iconItem["imageName"],
                imageColor: appColor(context).isDarkMode == false
                    ? null
                    : appTheme.white,
                imageHeight: Sizes.s16,
                imageWidth: Sizes.s16,
                spaceBetween: Sizes.s6,
                title: iconItem["title"],
                titleStyle: AppCss.mulishMedium14.textColor(
                  appColor(context).isDarkMode == false
                      ? appColor(context).appTheme.hotelHomeLightColor
                      : appTheme.white,
                ),
              ).padding(right: Sizes.s18),
            )
            .toList(),
      ).padding(horizontal: Sizes.s13, bottom: Sizes.s10),
    );
  }

  Widget facilitiesTypesUi(context) {
    final color = appColor(context).appTheme;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: hotelArray.hotelFeatureType.map((item) {
          return TextWidgetsCommon(
                text: item,
                style: AppCss.interRegular14.textColor(color.lightText),
              )
              .alignment(Alignment.center)
              .paddingSymmetric(vertical: Sizes.s8, horizontal: Sizes.s12)
              .decorated(
                color: appColor(context).isDarkMode == false
                    ? color.hotelCalenderBgColor
                    : color.hotelDarkModeColor,
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.r8)),
              )
              .height(Sizes.s36)
              .padding(right: Sizes.s6);
        }).toList(),
      ),
    );
  }

  Widget hotelNamePriceRating(
    context, {
    String? title,
    TextStyle? titleStyle,
    bool? isNotSubTitleCommanRichText,
    double? imageWidth,
    imageHeight,
  }) {
    final color = appColor(context).appTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidgetsCommon(
              text: title ?? hotelFont.emeraldBayRetreat,
              style:
                  titleStyle ??
                  AppCss.mulishBold16
                      .textHeight(1.4)
                      .textColor(color.ecommerceDarkColor),
            ),
            VSpace(Insets.i5),
            isNotSubTitleCommanRichText == true
                ? HotelHomeWidget().priceAndTypeUi(
                    context,
                    hotelFont.price1,
                    hotelFont.night,
                    priceStyle: AppCss.mulishBold14.textColor(
                      color.hotelBookingPrimaryColor,
                    ),
                    typeStyle: AppCss.mulishBold14.textColor(
                      color.hotelHomeLightColor,
                    ),
                  )
                : TextWidgetsCommon(
                    text: hotelFont.minaRoadBur,
                    style: AppCss.mulishMedium12
                        .letterSpace(0.3)
                        .textColor(color.lightText),
                  ),
          ],
        ),
        HotelHomeWidget().starAndRatingUi(
          context,
          hotelFont.rating1,
          imageWidth: imageWidth ?? 12.0,
          imageHeight: imageHeight ?? 12.0,
          ratingStyle: AppCss.mulishBold12.textColor(
            appColor(context).isDarkMode == false
                ? appTheme.black
                : appTheme.white,
          ),
        ),
      ],
    );
  }

  Widget transportUi(context) {
    final color = appColor(context).appTheme;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Sizes.s5, vertical: Sizes.s13),
      height: Sizes.s42,
      alignment: Alignment.center,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: appColor(context).isDarkMode == false
            ? color.white
            : color.hotelDarkModeColor,
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.r25)),
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            offset: Offset(0, 2),
            color: color.black.withValues(alpha: 0.03),
          ),
        ],
      ),
      child: imageAndTextSelected(
        context,
        hotelArray.locationTypeList!,
        showActionOnTap: false,
      ),
    );
  }

  void showHotelFilterBottomSheet(BuildContext context, Widget child) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r50),
        ),
      ),
      builder: (_) => child,
    );
  }

  Widget imageAndTextSelected(
    context,
    arrayList, {
    bool? isImageDisplay,
    TextStyle? isSelectedTextStyle,
    TextStyle? unSelectedTextStyle,
    bool showActionOnTap = false,
  }) {
    return BlocBuilder<EcommerceHomeBloc, EcommerceHomeState>(
      builder: (context, state) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: arrayList!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            bool isSelected = state.selectedIndexData == index;
            bool isLastIndex = index == arrayList!.length - 1;
            var data = arrayList![index];
            return GestureDetector(
              onTap: () {
                context.read<EcommerceHomeBloc>().add(TabSelectedData(index));
                print("Krishna");
                if (showActionOnTap) {
                  if (index == 0) {
                    showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(AppRadius.r50),
                        ),
                      ),
                      builder: (BuildContext context) {
                        return HotelTopDestinationWidget().sortUi(context);
                      },
                    );
                  } else if (index == 1) {
                    showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(AppRadius.r50),
                        ),
                      ),
                      builder: (BuildContext context) {
                        return HotelTopDestinationWidget().hotelFilterUi(
                          context,
                        );
                      },
                    );
                  } else if (index == 2) {
                    route.pushNamed(context, routeName.hotelMapScreen);
                  }
                }
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  isImageDisplay == true
                      ? Row(
                          children: [
                            SvgPicture.asset(
                              data["imageName"] ?? hotelSvgAssets.map,
                              color: isSelected
                                  ? appTheme.hotelBookingPrimaryColor
                                  : appColor(context).isDarkMode == false
                                  ? appColor(
                                      context,
                                    ).appTheme.ecommerceDarkColor
                                  : appTheme.white,
                            ).padding(right: Sizes.s4),
                            TextWidgetsCommon(
                              text: data["locationName"],
                              style: isSelected
                                  ? isSelectedTextStyle ??
                                        AppCss.montserratMedium14.textColor(
                                          appTheme.hotelBookingPrimaryColor,
                                        )
                                  : unSelectedTextStyle ??
                                        AppCss.mulishMedium14.textColor(
                                          appColor(
                                            context,
                                          ).appTheme.ecommerceDarkColor,
                                        ),
                            ),
                          ],
                        ).paddingSymmetric(horizontal: Sizes.s12)
                      : TextWidgetsCommon(
                          text: data["locationName"],
                          style: isSelected
                              ? isSelectedTextStyle ??
                                    AppCss.montserratMedium14.textColor(
                                      appTheme.hotelBookingPrimaryColor,
                                    )
                              : unSelectedTextStyle ??
                                    AppCss.mulishMedium14.textColor(
                                      appColor(context).isDarkMode == false
                                          ? appColor(
                                              context,
                                            ).appTheme.ecommerceDarkColor
                                          : appTheme.white,
                                    ),
                        ).paddingSymmetric(horizontal: Sizes.s10),
                  if (!isLastIndex)
                    Image.asset(
                      hotelImageAssets.lineIcon,
                      height: Sizes.s20,
                      width: Sizes.s20,
                    ).paddingSymmetric(horizontal: Sizes.s5),
                ],
              ),
            );
          },
        ).height(Sizes.s40);
      },
    );
  }
}
