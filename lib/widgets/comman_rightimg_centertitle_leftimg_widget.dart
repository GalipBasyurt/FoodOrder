import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanRightimgCentertitleLeftimgWidget extends StatelessWidget {
  final String? title;
  final TextStyle? titleStyle;
  final String? svgImageName, imageName;
  final String? assetImageName;
  final double? assetHeight,
      cRightHeight,
      cRightWidth,
      cSecondHeight,
      svgHeight,
      svgWidth,
      secondPaddingHorizontal,
      secondPaddingVertical,
      cRightPaddingHorizontal,
      cRightPaddingVertical,
      titlePaddingRight;
  final double? assetWidth, cSecondWidth;
  final Color? backImgColor, secondRightImageBackColor, leftImageColor;
  final Color? svgColor;
  final bool? isShowRightImage, isCustomCircle, isSvgDisplayDecoration;
  final GestureTapCallback? onTap;
  final GestureTapCallback? svgOnTap;
  final BoxBorder? secondImageBorder;
  final List<BoxShadow>? secondRightBoxShadow;
  final Decoration? svgDecoration;

  const CommanRightimgCentertitleLeftimgWidget({
    super.key,
    this.title,
    this.svgImageName,
    this.backImgColor,
    this.titleStyle,
    this.isShowRightImage = true,
    this.assetImageName,
    this.onTap,
    this.assetHeight,
    this.assetWidth,
    this.svgColor,
    this.svgOnTap,
    this.isCustomCircle,
    this.imageName,
    this.cSecondHeight,
    this.secondPaddingHorizontal,
    this.secondPaddingVertical,
    this.cSecondWidth,
    this.secondRightImageBackColor,
    this.secondImageBorder,
    this.secondRightBoxShadow,
    this.svgHeight,
    this.svgWidth,
    this.isSvgDisplayDecoration,
    this.leftImageColor,
    this.cRightHeight,
    this.cRightWidth,
    this.cRightPaddingHorizontal,
    this.cRightPaddingVertical,
    this.svgDecoration,
    this.titlePaddingRight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        isCustomCircle == true
            ? ImageWithCircleWidgets(
                image:
                    imageName ??
                    (isArabic(context)
                        ? salonImageAssets.salonRightArrow
                        : salonImageAssets.salonBackCircle),
                backColor:
                    secondRightImageBackColor ??
                    appColor(context).appTheme.white,
                imgColor: leftImageColor,
                cHeight: cSecondHeight ?? Sizes.s36,
                cWidth: cSecondWidth ?? Sizes.s36,
                border: secondImageBorder,
                boxShadow: secondRightBoxShadow,
                paddingSizeHorizontal: secondPaddingHorizontal ?? Sizes.s8,
                paddingSizeVertical: secondPaddingVertical ?? Sizes.s8,
              ).inkWell(onTap: onTap ?? () => route.pop(context))
            : Image.asset(
                assetImageName ??
                    (isArabic(context)
                        ? eImageAssets.rightArrow
                        : eImageAssets.backArrow),
                color:
                    backImgColor ??
                    (assetImageName != null
                        ? null
                        : appColor(context).appTheme.darkText),
                height: assetHeight ?? Sizes.s24,
                width: assetWidth ?? Sizes.s24,
              ).inkWell(onTap: onTap ?? () => route.pop(context)),
        TextWidgetsCommon(
          text: title ?? "filter",
          style:
              titleStyle ??
              AppCss.metrophobicSemiBold20.textColor(
                appColor(context).appTheme.darkText,
              ),
        ).padding(right: titlePaddingRight ?? Sizes.s0),
        isShowRightImage == true
            ? Container(
                height: cRightHeight,
                width: cRightWidth,
                padding: isSvgDisplayDecoration == false
                    ? null
                    : EdgeInsets.symmetric(
                        vertical: cRightPaddingVertical ?? Sizes.s8,
                        horizontal: cRightPaddingHorizontal ?? Sizes.s8,
                      ),
                decoration: isSvgDisplayDecoration == false
                    ? null
                    : svgDecoration ??
                          BoxDecoration(
                            color: appTheme.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  svgColor ??
                                  appColor(context).appTheme.ecommerceDarkColor
                                      .withValues(alpha: 0.1),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: appColor(context)
                                    .appTheme
                                    .ecommerceDarkColor
                                    .withValues(alpha: 0.1),
                                blurRadius: Sizes.s12,
                                offset: Offset(Sizes.s0, Sizes.s2),
                                spreadRadius: Sizes.s0,
                              ),
                            ],
                          ),
                child:
                    SvgPicture.asset(
                      svgImageName ?? eSvgAssets.closeCircle,
                      height: svgHeight,
                      width: svgWidth,
                      color: svgColor,
                    ).inkWell(
                      onTap:
                          svgOnTap ??
                          () {
                            if (svgImageName == eSvgAssets.closeCircle) {
                            } else {
                              route.pop(context);
                            }
                          },
                    ),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
