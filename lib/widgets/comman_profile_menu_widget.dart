import 'package:dotted_line/dotted_line.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanProfileMenuWidget extends StatelessWidget {
  final bool? isCircelImage;
  final List? arrayListName;
  final double? dividerVerticalPadding, imageHeight, imageWidth;
  final double? imageRightArrowPadding, dashLength, dashGapLength;
  final Color? imageBackColor, imageColor;
  final Color? rightArrowColor;
  final Color? dottedDividerColor;
  final bool? isDivider;
  final bool? isDottedLineDivider;
  final bool? isImageNotDisplay;
  final bool? containerData,
      isRightArrowDisplay,
      isSubTitleDisplay,
      isRoundRectangle;
  final double? isPaddingVertical, borderRadius;
  final double? isPaddinghorizontal;
  final TextStyle? textStyle, subTitleStyle;
  final GestureTapCallback? onTap;
  final Color? colorBack, imgColors;
  final Color? borderColor, boxShadowColor, roundRectangleColor, dividerColor;
  final EdgeInsetsGeometry? containerPadding;

  const CommanProfileMenuWidget({
    super.key,
    this.isCircelImage,
    this.arrayListName,
    this.dividerVerticalPadding,
    this.imageRightArrowPadding,
    this.imageBackColor,
    this.isDivider = true,
    this.containerData = false,
    this.textStyle,
    this.rightArrowColor,
    this.onTap,
    this.isDottedLineDivider,
    this.dottedDividerColor,
    this.isImageNotDisplay = true,
    this.isPaddingVertical,
    this.isPaddinghorizontal,
    this.borderColor,
    this.colorBack,
    this.borderRadius,
    this.isRightArrowDisplay,
    this.subTitleStyle,
    this.isSubTitleDisplay = false,
    this.isRoundRectangle = false,
    this.containerPadding,
    this.imageColor,
    this.boxShadowColor,
    this.imageHeight,
    this.dashLength,
    this.imgColors,
    this.dashGapLength,
    this.imageWidth,
    this.roundRectangleColor,
    this.dividerColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: arrayListName!.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        var data = arrayListName![index];
        bool isLastIndex = index == arrayListName!.length - 1;
        return Container(
          decoration: containerData == true
              ? BoxDecoration(
                  color: containerData == true
                      ? (colorBack ?? color.elementBg)
                      : null,
                  borderRadius: containerData == true
                      ? BorderRadius.circular(borderRadius ?? Sizes.s9)
                      : null,
                  border: containerData == true
                      ? Border.all(
                          color:
                              borderColor ??
                              color.lightText.withValues(alpha: 0.1),
                        )
                      : null,
                  boxShadow: [
                    containerData == true
                        ? BoxShadow(
                            color:
                                boxShadowColor ??
                                color.lightText.withValues(alpha: 0.1),
                            blurRadius: 4, // Amount of blur
                            offset: Offset(0, 0),
                          )
                        : BoxShadow(),
                  ],
                )
              : null,
          margin: containerData == true
              ? EdgeInsets.only(bottom: Sizes.s20)
              : null,
          padding: containerData == true
              ? containerPadding ??
                    EdgeInsets.symmetric(
                      horizontal: Sizes.s15,
                      vertical: Sizes.s8,
                    )
              : null,
          child: Column(
            children: [
              Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Row(
                          children: [
                            if (isImageNotDisplay == true) ...[
                              isCircelImage == true
                                  ? ImageWithCircleWidgets(
                                      image: data["menuImage"],
                                      backColor:
                                          imageBackColor ?? color.elementBg,
                                      cHeight: Sizes.s35,
                                      imgColor: imgColors,
                                      cWidth: Sizes.s35,
                                      paddingSizeHorizontal: Sizes.s7,
                                      paddingSizeVertical: Sizes.s7,
                                    ).padding(
                                      right: Sizes.s10,
                                      left: isArabic(context)
                                          ? Sizes.s8
                                          : Sizes.s0,
                                    )
                                  : Container(
                                      padding: EdgeInsets.all(Sizes.s10),
                                      decoration: isRoundRectangle == false
                                          ? null
                                          : BoxDecoration(
                                              color:
                                                  roundRectangleColor ??
                                                  color.petElementBgColor,
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(AppRadius.r8),
                                              ),
                                            ),
                                      child:
                                          Image.asset(
                                            data["menuImage"],
                                            color: imageColor,
                                            height: imageHeight ?? Sizes.s24,
                                            width: imageWidth ?? Sizes.s24,
                                          ).padding(
                                            right: isRoundRectangle == true
                                                ? Sizes.s0
                                                : Sizes.s10,
                                          ),
                                    ),
                            ],
                            HSpace(
                              isRoundRectangle == true
                                  ? Sizes.s10
                                  : (isArabic(context) ? Sizes.s10 : Sizes.s0),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidgetsCommon(
                                    textAlign: TextAlign.left,
                                    text: data["menuName"],
                                    style:
                                        textStyle ??
                                        AppCss.metrophobicMedium14.textColor(
                                          color.darkText,
                                        ),
                                  ),
                                  isSubTitleDisplay == false
                                      ? SizedBox.shrink()
                                      : TextWidgetsCommon(
                                          textAlign: TextAlign.left,
                                          text: data["menuSubTitle"],
                                          overflow: TextOverflow.ellipsis,
                                          softWrap: true,
                                          maxLines: 2,
                                          style:
                                              subTitleStyle ??
                                              AppCss.metrophobicMedium14
                                                  .textColor(color.darkText),
                                        ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      isRightArrowDisplay == false
                          ? SizedBox.shrink()
                          : Image.asset(
                              eImageAssets.rightArrow,
                              height: Sizes.s20,
                              width: Sizes.s20,
                              color: rightArrowColor,
                            ).paddingOnly(
                              right: imageRightArrowPadding ?? Sizes.s12,
                            ),
                    ],
                  )
                  .paddingSymmetric(
                    vertical: isPaddingVertical ?? Sizes.s0,
                    horizontal: isPaddinghorizontal ?? Sizes.s0,
                  )
                  .inkWell(
                    onTap:
                        onTap ??
                        () {
                          final routeOrAction =
                              data["menuAction"] ??
                              data["menuRoute"] ??
                              data["menuWidget"];
                          final arguments = data["menuArguments"];

                          if (routeOrAction is String) {
                            route.pushNamed(
                              context,
                              routeOrAction,
                              arg: arguments,
                            );
                          } else if (routeOrAction is VoidCallback) {
                            routeOrAction();
                          }
                        },
                  ),
              if (!isLastIndex)
                if (isDivider == true) ...[
                  Divider(
                    color: dividerColor ?? color.dividerClr,
                    thickness: 1,
                  ).paddingSymmetric(
                    vertical: dividerVerticalPadding ?? Sizes.s6,
                  ),
                ] else if (isDottedLineDivider == true) ...[
                  DottedLine(
                    dashLength: dashLength ?? Sizes.s8,
                    dashGapLength: dashGapLength ?? Sizes.s8,
                    dashColor: dottedDividerColor ?? color.hotelDashColor,
                  ).paddingSymmetric(
                    vertical: dividerVerticalPadding ?? Sizes.s6,
                  ),
                ],
            ],
          ),
        );
      },
    );
  }
}
