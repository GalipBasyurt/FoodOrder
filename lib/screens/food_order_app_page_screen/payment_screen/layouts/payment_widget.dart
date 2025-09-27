import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/commonRadioBtn.dart';
import 'package:food_order/widgets/image_with_circle_transparent.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:widgets_easier/widgets_easier.dart';

import '../../../../../../config.dart';

class PaymentWidget {
  Widget otherPaymentUi(
    context,
    image,
    title,
    GestureTapCallback? onTap,
    bool? radioBtn,
    String? subTitle, {
    Color? selectedColorRadioBtn,
    Color? unSelectedColorRadioBtn,
    Color? colors,
    borderColor,
    Color? cashOnDeliveryBackColor,
    Color? imageBackColor,
    double? cashOnDeliveryHorizontal,
    rowPaddingHorizontal,
    double? cashOnDeliveryVertical,
    rowPaddingVertical,
    height,
    Decoration? decoration,
    TextStyle? titleStyle,
    bool? isLeftRadio,
    isRightRadio,
    TextStyle? subTitleStyle,
  }) {
    final color = appColor(context).appTheme;
    return Container(
      height: height,
      decoration: subTitle == null
          ? decoration ??
                CommanWidget().boxShadowRoundedCorner(
                  context,
                  11.0,
                  borderColors: borderColor,
                )
          : null,
      child:
          Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (isLeftRadio == true)
                    CommonRadioBtn(
                      onTap: onTap,
                      isSelected: radioBtn,
                      isSelectedColor: selectedColorRadioBtn,
                      unSelectedColor: unSelectedColorRadioBtn,
                      colors: colors,
                    ).paddingOnly(right: Sizes.s10),
                  language(context, title) ==
                          language(context, appFonts.cashonDeliveryText)
                      ? SvgPicture.asset(image)
                            .paddingSymmetric(
                              horizontal: cashOnDeliveryHorizontal ?? Sizes.s12,
                              vertical: cashOnDeliveryVertical ?? Sizes.s10,
                            )
                            .decorated(
                              color:
                                  cashOnDeliveryBackColor ??
                                  color.cashOnDeliveryTextColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(AppRadius.r6),
                              ),
                            )
                            .paddingOnly(right: Sizes.s10)
                      : ImageWithCircleTransparent(
                          backColor:
                              imageBackColor ??
                              color.white.withValues(alpha: 0.2),
                          imgSize: Sizes.s30,
                          iconSize: Sizes.s45,
                          imageName: image,
                        ).paddingOnly(right: Sizes.s12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextWidgetsCommon(
                        text: title,
                        style:
                            titleStyle ??
                            AppCss.metrophobicSemiBold14
                                .letterSpace(0.4)
                                .textColor(color.darkText),
                      ),
                      subTitle != null
                          ? TextWidgetsCommon(
                              text: subTitle,
                              style:
                                  subTitleStyle ??
                                  AppCss.metrophobicRegular12
                                      .letterSpace(0.4)
                                      .textColor(color.lightText),
                            ).paddingOnly(top: Sizes.s7)
                          : SizedBox.shrink(),
                    ],
                  ),
                  const Spacer(),
                  isRightRadio == false
                      ? SizedBox.shrink()
                      : CommonRadioBtn(
                          onTap: onTap,
                          isSelected: radioBtn,
                          isSelectedColor: selectedColorRadioBtn,
                          unSelectedColor: unSelectedColorRadioBtn,
                          colors: colors,
                        ),
                ],
              )
              .inkWell(onTap: onTap)
              .paddingSymmetric(
                horizontal:
                    rowPaddingHorizontal ??
                    (subTitle == null ? Sizes.s18 : Sizes.s6),
                vertical: rowPaddingVertical ?? Sizes.s14,
              ),
    );
  }

  Widget addNewCardUi(context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: Sizes.s12),
      decoration: ShapeDecoration(
        shape: DashedBorder(
          dashSize: 4,
          dashSpacing: 3,
          color: appColor(context).appTheme.foodPrimaryColor,
          borderRadius: BorderRadius.circular(AppRadius.r6),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(eSvgAssets.addSquare).paddingOnly(right: Sizes.s6),
          TextWidgetsCommon(
            text: appFonts.foodAddNewCard,
            style: AppCss.metrophobicSemiBold14
                .letterSpace(0.5)
                .textColor(appColor(context).appTheme.foodPrimaryColor),
          ),
        ],
      ),
    );
  }
}
