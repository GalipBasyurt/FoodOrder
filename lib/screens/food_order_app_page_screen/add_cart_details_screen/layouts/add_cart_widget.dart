import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/config.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/comman_text_with_text_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class AddCartWidget {
  Widget cardDataUi(
    context,
    indexs,
    imageName,
    title,
    subtitle,
    price, {
    bool? isAddToCart,
    String? btnText,
  }) {
    final color = appColor(context).appTheme;
    return Container(
      padding: EdgeInsets.all(Sizes.s10),
      decoration: CommanWidget().boxShadowRoundedCorner(
        context,
        10,
        colors: appColor(context).appTheme.foodWhiteColor,
      ),
      child: Row(
        children: [
          Container(
            height: Sizes.s72,
            width: Sizes.s72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.r10)),
              image: DecorationImage(
                image: AssetImage(imageName ?? eImageAssets.burgerFries),
                fit: BoxFit.fill,
              ),
            ),
          ),
          HSpace(Sizes.s12),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidgetsCommon(
                  text: title,
                  style: AppCss.metrophobicSemiBold14
                      .letterSpace(0.7)
                      .textColor(color.darkText),
                ),
                TextWidgetsCommon(
                  text: subtitle,
                  style: AppCss.metrophobicRegular12
                      .letterSpace(0.5)
                      .textColor(color.lightText),
                ).paddingOnly(top: Sizes.s6, bottom: Sizes.s10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    isAddToCart == true
                        ? SizedBox(
                            height: Sizes.s30,
                            child: CommanRemoveQuantityAddWidget(
                              backColor: appColor(
                                context,
                              ).appTheme.foodWhiteColor,
                              indexData: indexs,
                            ),
                          )
                        : CommanButton(
                            text: btnText,
                            style: AppCss.metrophobicMedium12
                                .letterSpace(0.5)
                                .textColor(appTheme.darkText),
                            height: Sizes.s25,
                            padding: EdgeInsets.symmetric(
                              horizontal: Sizes.s12,
                              vertical: Sizes.s6,
                            ),
                          ).inkWell(
                            onTap: () {
                              if (btnText == appFonts.trackOrder) {
                                route.pushNamed(
                                  context,
                                  routeName.trackingOrderScreen,
                                );
                              }
                            },
                          ),
                    TextWidgetsCommon(
                      text: price,
                      style: AppCss.metrophobicSemiBold16.textColor(
                        color.foodPrimaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget deliveryAddressUi(context, {String? minuts, bool? isLocationMarker}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadius.r10),
            topRight: Radius.circular(AppRadius.r10),
          ),
          child: isLocationMarker == true
              ? Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      eImageAssets.map,
                      width: double.infinity,
                      height: minuts == null ? Sizes.s95 : Sizes.s150,
                      fit: BoxFit.fill,
                    ),
                    AvatarGlow(
                      animate: true,
                      glowColor: appColor(
                        context,
                      ).appTheme.foodPrimaryColor.withValues(alpha: 0.8),
                      duration: const Duration(seconds: 8),
                      child: Material(
                        color: Colors.transparent,
                        shape: const CircleBorder(),
                        child: CircleAvatar(
                          radius: Sizes.s13,
                          backgroundColor: Colors.transparent,
                          backgroundImage: AssetImage(
                            eImageAssets.locationBlack,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Image.asset(
                  eImageAssets.map,
                  width: double.infinity,
                  height: minuts == null ? Sizes.s95 : Sizes.s150,
                  fit: BoxFit.fill,
                ),
        ),
        Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: minuts == null
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidgetsCommon(
                        text: language(context, appFonts.deliveryAddress),
                        style: AppCss.metrophobicSemiBold14
                            .letterSpace(0.5)
                            .textColor(
                              appColor(context).appTheme.foodDarkColor,
                            ),
                      ).padding(bottom: Sizes.s7),
                      TextWidgetsCommon(
                        text: language(context, appFonts.addressDetails),
                        style: AppCss.metrophobicRegular12
                            .textHeight(1.3)
                            .letterSpace(0.5)
                            .textColor(appColor(context).appTheme.lightText),
                      ).paddingOnly(
                        right: minuts == null
                            ? (isArabic(context) ? Sizes.s0 : Sizes.s100)
                            : Sizes.s15,
                      ),
                    ],
                  ),
                ),
                minuts == null
                    ? SvgPicture.asset(eSvgAssets.editIcon).inkWell(
                        onTap: () =>
                            route.pushNamed(context, routeName.myAddressScreen),
                      )
                    : TextWidgetsCommon(
                            text: language(context, minuts),
                            style: AppCss.metrophobicMedium12
                                .letterSpace(0.4)
                                .textColor(appTheme.darkText),
                          )
                          .paddingSymmetric(
                            horizontal: Sizes.s8,
                            vertical: Sizes.s7,
                          )
                          .decorated(
                            color: appColor(context).appTheme.foodPrimaryColor,
                            borderRadius: BorderRadius.all(
                              Radius.circular(AppRadius.r6),
                            ),
                          ),
              ],
            )
            .paddingSymmetric(horizontal: Sizes.s13, vertical: Sizes.s14)
            .decorated(
              color: appColor(context).appTheme.foodWhiteColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(AppRadius.r15),
                bottomRight: Radius.circular(AppRadius.r15),
              ),
              boxShadow: [
                BoxShadow(
                  color: Color.fromRGBO(211, 209, 216, 0.25),
                  blurRadius: appColor(context).isDarkMode == false ? 30 : 2,
                  offset: Offset(
                    appColor(context).isDarkMode == false ? 15 : 2,
                    appColor(context).isDarkMode == false ? 15 : 2,
                  ),
                ),
              ],
            )
            .padding(bottom: Sizes.s20),
      ],
    );
  }

  Widget couponApplyUi(context) {
    return Column(
          children: [
            CommanRichtextWidget(
              titleTxt1: "\$75.00  ",
              style1: AppCss.metrophobicMedium14
                  .textHeight(1.5)
                  .textColor(appColor(context).appTheme.foodPrimaryColor),
              titleTxt2: language(context, appFonts.savingsOnThisOrder),
              style2: AppCss.metrophobicMedium14
                  .textHeight(1.5)
                  .letterSpace(0.5)
                  .textColor(appColor(context).appTheme.white),
            ).paddingOnly(top: Sizes.s20),
            CommanRichtextWidget(
              titleTxt1: "\$16.00  ",
              style1: AppCss.metrophobicMedium14
                  .textHeight(1.5)
                  .textColor(appColor(context).appTheme.foodPrimaryColor),
              titleTxt2: language(context, appFonts.withFoodOne),
              style2: AppCss.metrophobicMedium14
                  .textHeight(1.5)
                  .letterSpace(0.5)
                  .textColor(appColor(context).appTheme.white),
            ),
            Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidgetsCommon(
                          text: language(context, appFonts.applyCoupon),
                          style: AppCss.metrophobicExtraBold14
                              .textHeight(1.5)
                              .letterSpace(0.4)
                              .textColor(appTheme.foodDarkColor),
                        ),
                        TextWidgetsCommon(
                          text: language(context, appFonts.saveMoreWithCoupons),
                          style: AppCss.metrophobicRegular12
                              .textHeight(1.5)
                              .letterSpace(0.3)
                              .textColor(appColor(context).appTheme.lightText),
                        ),
                      ],
                    ),
                    SvgPicture.asset(eSvgAssets.leftArrow),
                  ],
                )
                .inkWell(
                  onTap: () =>
                      route.pushNamed(context, routeName.applyCouponScreen),
                )
                .padding(horizontal: Sizes.s30, top: Sizes.s22),
          ],
        )
        .height(Sizes.s135)
        .width(MediaQuery.of(context).size.width)
        .decorated(
          borderRadius: BorderRadius.all(Radius.circular(AppRadius.r10)),
          image: DecorationImage(
            image: AssetImage(eImageAssets.payCouponBg),
            fit: BoxFit.fill,
          ),
        );
  }

  Widget billingUi(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidgetsCommon(
          text: language(context, appFonts.foodOrderDetails),
          style: AppCss.metrophobicSemiBold16.letterSpace(0.8),
        ).paddingOnly(bottom: Sizes.s15, top: Sizes.s25),
        ...appArray.otherDetailsList(context).map((item) {
          return CommanTextWithTextWidget(
            title: language(context, item['titleLeft']),
            price: language(context, item['titleRight']),
            styleLeft: AppCss.metrophobicMedium14
                .letterSpace(0.3)
                .textColor(appTheme.lightText),
            styleRight: item['styleRight'],
          ).paddingOnly(bottom: Sizes.s20);
        }),
        VSpace(Insets.i6),
        CommanTextWithTextWidget(
              title: language(context, appFonts.totalAmount),
              price: "\$288.00",
              styleLeft: AppCss.mulishBold15
                  .textHeight(1.5)
                  .letterSpace(0.5)
                  .textColor(appColor(context).appTheme.darkText),
              styleRight: AppCss.mulishExtraBold14.textColor(
                appColor(context).appTheme.darkText,
              ),
            )
            .paddingSymmetric(vertical: Sizes.s15, horizontal: Sizes.s11)
            .decorated(
              color: appColor(context).appTheme.foodElementBgColor,
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.r7)),
            ),
        TextWidgetsCommon(
          text: language(context, appFonts.deliveryAddress),
          style: AppCss.metrophobicSemiBold16.letterSpace(0.5),
        ).paddingOnly(bottom: Sizes.s15, top: Sizes.s30),
      ],
    );
  }
}
