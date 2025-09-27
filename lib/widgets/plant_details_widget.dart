import 'dart:ui';

import 'package:food_order/config.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/rating_with_star_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class PlantDetailsWidget {
  Widget topProductDetailsData(
    context, {
    String? title,
    String? subTitle,
    String? firstPrice,
    String? secondPrice,
    String? offPrice,
    bool? isSpace,
    isAddToCart,
    Color? imagePlusMinusColor,
    quantityColor,
    borderColor,
    backColors,
    double? richTextTopPadding,
    TextStyle? titleStyle,
    quantityStyle,
    subTitleStyle,
    firstPriceStyle,
    secondPriceStyle,
    offPriceStyle,
    inclusiveStyle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidgetsCommon(
              text: title ?? eThemeFont.floralPrintSkirt,
              style: titleStyle ?? AppCss.latoSemiBold16.textHeight(1.4),
            ),
            RatingWithStarWidgets(
              ratingText: eThemeFont.ratingNo,
              color: appTheme.foodPrimaryColor.withValues(alpha: 0.15),
            ).paddingOnly(right: Sizes.s5),
          ],
        ).paddingOnly(top: Sizes.s25, bottom: Sizes.s2),
        TextWidgetsCommon(
          text: subTitle ?? eThemeFont.floralDescription,
          style:
              subTitleStyle ??
              AppCss.latoRegular14
                  .textHeight(1.4)
                  .textColor(appTheme.lightText),
        ).paddingOnly(
          top: Sizes.s5,
          bottom: Sizes.s10,
          right: isArabic(context) ? Sizes.s0 : Sizes.s58,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CommanRichtextWidget(
                      isSpace: isSpace ?? false,
                      titleTxt1:
                          "${language(context, firstPrice ?? eThemeFont.firstPrice)}  ",
                      style1:
                          firstPriceStyle ??
                          AppCss.latoRegular16
                              .textHeight(1.5)
                              .textColor(
                                appColor(context).appTheme.ecommerceDarkColor,
                              ),
                      titleTxt2: language(
                        context,
                        secondPrice ?? eThemeFont.secondPrice,
                      ),
                      style2:
                          secondPriceStyle ??
                          AppCss.latoRegular16
                              .textHeight(1.5)
                              .textDecoration(
                                TextDecoration.lineThrough,
                                color: appColor(
                                  context,
                                ).appTheme.ecommerceLightColor,
                              )
                              .textColor(
                                appColor(context).appTheme.ecommerceLightColor,
                              ),
                    ).paddingOnly(
                      right: Sizes.s8,
                      top: richTextTopPadding ?? Sizes.s0,
                    ),
                    TextWidgetsCommon(
                      text: offPrice ?? eThemeFont.offPrice,
                      style:
                          offPriceStyle ??
                          AppCss.latoRegular16.textColor(appTheme.red),
                    ),
                  ],
                ),
                VSpace(Insets.i4),
                TextWidgetsCommon(
                  text: eThemeFont.inclusivetax,
                  style:
                      inclusiveStyle ??
                      AppCss.latoRegular12.textColor(appTheme.green),
                ),
              ],
            ),
            isAddToCart == true
                ? SizedBox(
                    height: Sizes.s35,
                    child: CommanRemoveQuantityAddWidget(
                      indexData: 1,
                      imagePlusMinusColor:
                          imagePlusMinusColor ?? appTheme.ecommerceTitleColor,
                      quantityColor:
                          quantityColor ?? appTheme.plantPrimaryColor,
                      quantityStyle: quantityStyle,
                      backColor: backColors,
                      boxShadows: [],
                      borderColor:
                          borderColor ??
                          appTheme.groceryPrimaryColor.withValues(alpha: 0.09),
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
      ],
    );
  }

  Widget PlantDetailDes(context) {
    return PlantDetailsWidget().topProductDetailsData(
      context,
      title: plantFont.goldenMoneyLuckyJadePlant,
      titleStyle: AppCss.nunitoBold16
          .textHeight(1.0)
          .textColor(appColor(context).appTheme.ecommerceDarkColor),
      subTitle: plantFont.freeParaben,
      subTitleStyle: AppCss.nunitoRegular14
          .textHeight(1.4)
          .textColor(appTheme.lightText),
      isSpace: false,
      richTextTopPadding: Sizes.s6,
      firstPrice: "${language(context, eThemeFont.firstPrice)} ",
      firstPriceStyle: AppCss.nunitoSemiBold16.textColor(
        appColor(context).appTheme.ecommerceDarkColor,
      ),
      secondPrice: eThemeFont.secondPrice,
      secondPriceStyle: AppCss.nunitoRegular16
          .textDecoration(TextDecoration.lineThrough, color: appTheme.lightText)
          .textColor(appTheme.lightText),
      offPriceStyle: AppCss.nunitoRegular16.textColor(appTheme.red),
      inclusiveStyle: AppCss.nunitoRegular12.textColor(appTheme.green),
    );
  }

  Widget plantDescriptionUi(context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: plantArray.descriptionDetailsList.asMap().entries.map((item) {
          final data = item.value;
          final isLast =
              item.key == plantArray.descriptionDetailsList.length - 1;
          return IntrinsicHeight(
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidgetsCommon(
                      text: data["topTitle"] ?? '',
                      style: AppCss.nunitoRegular14
                          .textHeight(1.4)
                          .textColor(appTheme.lightText),
                    ),
                    TextWidgetsCommon(
                      text: data["bottomTitle"] ?? '',
                      style: AppCss.nunitoSemiBold14
                          .textHeight(1.4)
                          .textColor(
                            appColor(context).appTheme.ecommerceDarkColor,
                          ),
                    ),
                  ],
                ),
                if (!isLast)
                  VerticalDivider(
                    width: 20,
                    thickness: 1,
                    color: appTheme.plantVerticalDividerColor,
                  ).paddingSymmetric(horizontal: Sizes.s15),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // Widget mostPopularUiData(context) {
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     child: Row(
  //       children: plantArray.plantMostPopularList.asMap().entries.map((entry) {
  //         int index = entry.key;
  //         var data = entry.value;
  //         return PlantHomeWidget()
  //             .mostPopularUi(
  //               context,
  //               index,
  //               data["imageName"],
  //               data["title"],
  //               data["subtitle"],
  //               data["price"],
  //               data["offer"],
  //             )
  //             .inkWell(
  //               onTap: () =>
  //                   route.pushNamed(context, routeName.plantDetailsMostPopular),
  //             )
  //             .paddingOnly(right: Sizes.s15);
  //       }).toList(),
  //     ),
  //   );
  // }

  // Widget bottomFilterUi(context, {Color? colors}) {
  //   return BackdropFilter(
  //     filter: ImageFilter.blur(sigmaX: Sizes.s2, sigmaY: Sizes.s0),
  //     child: HotelTopDestinationWidget().hotelFilterUi(
  //       context,
  //       isPlantTheme: true,
  //       title: plantFont.sortFilter,
  //       rangeSliderTitle: plantFont.priceRange,
  //       activeColor: colors ?? appTheme.plantPrimaryColor,
  //       circelColor: colors ?? appTheme.plantPrimaryColor,
  //       valueIndicatorTextStyle: AppCss.nunitoSemiBold10.textColor(
  //         appTheme.white,
  //       ),
  //       secondTitle: blogFont.categories,
  //       startRatingColor: colors ?? appTheme.plantPrimaryColor,
  //       fourTitle: plantFont.sortBy,
  //       checkFillContainerColor: colors ?? appTheme.plantPrimaryColor,
  //       list: plantArray.facilityList,
  //       checkBoxNameStyle: AppCss.nunitoRegular16
  //           .textHeight(1.5)
  //           .textColor(appColor(context).appTheme.ecommerceDarkColor),
  //       categoriesUi: PlantHomeWidget()
  //           .chooseCategories(
  //             context,
  //             colors: colors,
  //             selectedStyle: AppCss.nunitoMedium14.textColor(appTheme.white),
  //             unSelectedStyle: AppCss.nunitoRegular14.textColor(
  //               appTheme.lightText,
  //             ),
  //           )
  //           .padding(vertical: Sizes.s10),
  //       resetBtnColor: appTheme.plantPrimaryColor,
  //       buttonUi: PlantCommanButtonWidget(
  //         color: colors,
  //         text: hotelFont.applyfilter,
  //         style: AppCss.montserratMedium16.textColor(appTheme.white),
  //       ),
  //       dividerUi: Divider(
  //         color: appTheme.lightText.withValues(alpha: 0.21),
  //         thickness: 1,
  //       ),
  //     ),
  //   );
  // }
}
