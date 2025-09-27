import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class CommanTopBrandsOffer extends StatelessWidget {
  final String? imageName;
  final double? imageWidth;
  final double? imageHeight;
  final String? offerText;
  final String? price;
  final String? titleName;
  final bool? isVerticalList;

  const CommanTopBrandsOffer({
    super.key,
    this.imageName,
    this.offerText,
    this.price,
    this.imageWidth,
    this.imageHeight,
    this.titleName,
    this.isVerticalList,
  });

  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      log("TopBran Offer ${appColor(context).isDarkMode}");
    }
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        isVerticalList == true
            ? Image.asset(
                eImageAssets.todayOfferBg,
                width: MediaQuery.of(context).size.width,
                height: Sizes.s195,
                fit: BoxFit.fill,
              )
            : Image.asset(
                (titleName == language(context, appFonts.topBrandOffer))
                    ? (appColor(context).isDarkMode == true
                          ? eImageAssets.darkTodayOfferBg
                          : eImageAssets.todayBrandOfferBg)
                    : (appColor(context).isDarkMode == true
                          ? eImageAssets.todayOfferBgDetails
                          : eImageAssets.todayOfferBg),
                height: titleName == language(context, appFonts.topBrandOffer)
                    ? Sizes.s120
                    : Sizes.s100,
                width: titleName == language(context, appFonts.topBrandOffer)
                    ? Sizes.s105
                    : Sizes.s170,
                fit: BoxFit.fill,
              ),
        Positioned(
          bottom: titleName == language(context, appFonts.topBrandOffer)
              ? Sizes.s8
              : Sizes.s24,
          left: 0,
          right: 0,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              TextWidgetsCommon(
                text: offerText,
                style: AppCss.metrophobicSemiBold12
                    .letterSpace(0.3)
                    .textColor(appColor(context).appTheme.foodDarkColor),
              ).paddingOnly(bottom: Sizes.s4, top: Sizes.s8),
              TextWidgetsCommon(
                text: price,
                style: AppCss.metrophobicRegular12
                    .letterSpace(0.5)
                    .textColor(appColor(context).appTheme.lightText),
              ).padding(bottom: Sizes.s1),
            ],
          ),
        ),
        if (imageName != null)
          Positioned(
            top: titleName == language(context, appFonts.topBrandOffer)
                ? Sizes.s4
                : Sizes.s20,
            left: 0,
            right: 0,
            child: Align(
              alignment: Alignment.center,
              child: Image.asset(
                imageName!,
                height: titleName == language(context, appFonts.topBrandOffer)
                    ? Sizes.s36
                    : Sizes.s32,
                width: titleName == language(context, appFonts.topBrandOffer)
                    ? Sizes.s36
                    : Sizes.s32,
                fit: BoxFit.fill,
              ),
            ),
          ),
      ],
    );
  }
}
