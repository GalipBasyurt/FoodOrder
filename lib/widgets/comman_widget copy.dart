import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../config.dart';

class CommanWidget {
  AppBar appBar(
    context,
    title, {
    bool showBackButton = true,
    bool? isBottomBarScreen,
    Color? backgroundColor,
    imageBackArrowColor,
    TextStyle? titleStyle,
    VoidCallback? onPressed,
  }) => AppBar(
    backgroundColor: backgroundColor,
    centerTitle: true,
    title: TextWidgetsCommon(
      text: language(context, title),
      style:
          titleStyle ??
          AppCss.metrophobicSemiBold20
              .letterSpace(0.7)
              .textColor(appColor(context).appTheme.darkText),
    ),
    leading: showBackButton
        ? IconButton(
            icon: Image.asset(
              isArabic(context)
                  ? eImageAssets.rightArrow
                  : eImageAssets.backArrow,
              color: imageBackArrowColor ?? appColor(context).appTheme.darkText,
              height: Sizes.s22,
              width: Sizes.s22,
            ),
            onPressed: () {
              if (onPressed != null) {
                onPressed();
              } else {
                route.pop(context);
              }
            },
          )
        : SizedBox.shrink(),
  );

  /*appBar(
    BuildContext context,
    String title, {
    bool showBackButton = true,
    bool? isBottomBarScreen,
    Color? backgroundColor,
    VoidCallback? onPressed,
    List<Widget>? actions,
  }) async {
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.getBool('isUserRTL');
    return AppBar(
      backgroundColor: backgroundColor,
      elevation: 0,
      centerTitle: true,
      title: TextWidgetsCommon(
        text: language(context, title),
        style: AppCss.metrophobicSemiBold20
            .textColor(appColor(context).appTheme.darkText),
      ),
      leading: (showBackButton && (isBottomBarScreen != true))
          ? IconButton(
              icon: Image.asset(
                isRTL ? eImageAssets.rightArrow : eImageAssets.backArrow,
                color: appColor(context).appTheme.darkText,
                height: Sizes.s22,
                width: Sizes.s22,
              ),
              onPressed: onPressed ?? () => route.pop(context),
            )
          : null,
      actions: actions,
    );
  }
*/
  AppBar blogAppBar(
    context,
    title, {
    bool showBackButton = true,
    bool? isSkipShow,
    GestureTapCallback? rightSkipTap,
    String? rightTextName,
    Color? rightTextColor,
    TextStyle? titleStyle,
    rightTextStyle,
    bool? isBottomBarScreen,
    VoidCallback? onPressed,
  }) => AppBar(
    backgroundColor: appColor(context).isDarkMode == false
        ? null
        : appTheme.groceryDarkColor,
    automaticallyImplyLeading: false,
    // Disable default back button
    titleSpacing: 0,
    // Removes default space before title
    centerTitle: true,
    title: TextWidgetsCommon(
      textAlign: TextAlign.left,
      text: title,
      style:
          titleStyle ??
          AppCss.muktaSemiBold26.textColor(appColor(context).appTheme.darkText),
    ),
    leading: showBackButton
        ? IconButton(
            padding: EdgeInsets.zero,
            icon: Image.asset(
              isArabic(context)
                  ? eImageAssets.rightArrow
                  : eImageAssets.backArrow,
              color: appColor(context).appTheme.darkText,
              height: Sizes.s22,
              width: Sizes.s22,
            ),
            onPressed: () {
              if (onPressed != null) {
                onPressed();
              } else {
                route.pop(context);
              }
            },
          )
        : null,
    actions: [
      isSkipShow == true
          ? TextWidgetsCommon(
              text: rightTextName ?? appFonts.skip,
              style:
                  rightTextStyle ??
                  AppCss.muktaMedium16.textColor(
                    rightTextColor ?? appColor(context).appTheme.lightText,
                  ),
            ).padding(right: Sizes.s15).inkWell(onTap: rightSkipTap)
          : SizedBox.shrink(),
    ],
  );

  AppBar plantAppBar(
    context,
    title, {
    bool showBackButton = true,
    GestureTapCallback? rightTap,
    bool? isAppBackColor = false,
    String? rightTextName,
    String? leftImageName,
    String? rightImageName,
    TextStyle? titleStyle,
    double? rightImgHeight,
    double? rightImgWidth,
    Color? imageColorRight,
    imageBackLeft,
    VoidCallback? onPressed,
  }) => AppBar(
    backgroundColor: isAppBackColor == true
        ? appTheme.elementBg
        : appColor(context).isDarkMode == false
        ? null
        : appTheme.furnitureDarkColor,
    titleSpacing: 0,
    title: TextWidgetsCommon(
      textAlign: TextAlign.left,
      text: title,
      style:
          titleStyle ??
          AppCss.nunitoBold20.textColor(appColor(context).appTheme.darkText),
    ),
    leading: showBackButton
        ? IconButton(
            color: imageBackLeft,
            padding: EdgeInsets.zero,
            icon: Image.asset(
              leftImageName ??
                  (isArabic(context)
                      ? appColor(context).isDarkMode == false
                            ? plantImageAssets.plantRightArrow
                            : plantImageAssets.plantRightArrowDark
                      : appColor(context).isDarkMode == false
                      ? plantImageAssets.plantBack
                      : plantImageAssets.plantBackDark),
              height: Sizes.s36,
              width: Sizes.s36,
            ),
            onPressed: () {
              if (onPressed != null) {
                onPressed();
              } else {
                route.pop(context);
              }
            },
          )
        : null,
    actions: [
      Image.asset(
        rightImageName ??
            (appColor(context).isDarkMode == false
                ? plantImageAssets.plantSearch
                : plantImageAssets.plantSearchDark),
        color: imageColorRight,
        height: rightImgHeight ?? Sizes.s36,
        width: rightImgWidth ?? Sizes.s36,
      ).paddingOnly(right: Sizes.s20).inkWell(onTap: rightTap),
    ],
  );

  AppBar appBarRightIcon(
    context,
    title,
    imageName,
    onTaps, {
    padding,
    double? svgHeight,
    svgWidth,
    leftHeight,
    leftWidth,
  }) => AppBar(
    centerTitle: true,
    title: TextWidgetsCommon(
      text: title,
      style: AppCss.metrophobicSemiBold20
          .letterSpace(0.5)
          .textColor(appColor(context).appTheme.darkText),
    ),
    leading: title != null
        ? Transform.translate(
            offset: Offset(-25, 0), // Slight shift if needed
            child: IconButton(
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(), // Remove button constraints
              icon: Image.asset(
                isArabic(context)
                    ? eImageAssets.rightArrow
                    : eImageAssets.backArrow,
                color: appColor(context).appTheme.darkText,
                height: leftHeight ?? Sizes.s24,
                width: leftWidth ?? Sizes.s24,
              ),
              onPressed: () {
                route.pop(context);
              },
            ),
          ).paddingOnly(left: Sizes.s20)
        : null,
    actions: [
      SvgPicture.asset(
        imageName,
        color: appColor(context).isDarkMode == false ? null : appTheme.white,
        height: svgHeight,
        width: svgWidth,
      ).paddingOnly(right: padding ?? Sizes.s0).inkWell(onTap: onTaps),
    ],
  );

  BoxDecoration boxShadows(context, double blurRadius) => BoxDecoration(
    border: GradientBoxBorder(
      gradient: LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.bottomLeft,
        colors: [
          appColor(context).appTheme.darkText.withValues(alpha: 0.0),
          appColor(context).appTheme.darkText.withValues(alpha: 0.1),
        ],
      ),
      width: 1,
    ),
    boxShadow: [
      BoxShadow(
        color: appColor(context).appTheme.darkText,
        blurRadius: blurRadius,
        offset: Offset(0, 2),
      ),
    ],
    borderRadius: BorderRadius.circular(AppRadius.r14),
    color: appColor(context).appTheme.white,
  );

  BoxDecoration boxShadowSquare(context, double blurRadius) => BoxDecoration(
    boxShadow: [
      BoxShadow(
        color: appColor(context).appTheme.darkText,
        blurRadius: blurRadius,
        offset: Offset(0, 2),
      ),
    ],
    border: Border.all(
      color: appColor(context).appTheme.darkText.withValues(alpha: 0.05),
      width: Sizes.s1,
    ),
    borderRadius: BorderRadius.circular(AppRadius.r8),
    color: appColor(context).appTheme.white,
  );

  BoxDecoration petDecoration(context) => BoxDecoration(
    borderRadius: BorderRadius.circular(AppRadius.r10),
    color: appColor(context).appTheme.petElementBgColor,
  );

  BoxDecoration jewelleryTopDecoration(context) => BoxDecoration(
    color: appColor(context).isDarkMode == false
        ? appTheme.jewelleryPrimaryColor
        : appTheme.jewelleryElementBgColor,
    borderRadius: BorderRadius.only(
      bottomRight: Radius.circular(AppRadius.r22),
      bottomLeft: Radius.circular(AppRadius.r22),
    ),
  );

  BoxDecoration cabDecoration(
    context, {
    double? radius,
    Color? colorFill,
    borderColor,
  }) => BoxDecoration(
    color: colorFill ?? appTheme.white,
    borderRadius: BorderRadius.all(Radius.circular(radius ?? AppRadius.r8)),
    border: Border.all(color: borderColor ?? appTheme.borderCLr, width: 1),
    boxShadow: [
      BoxShadow(
        color: Color.fromRGBO(23, 28, 38, 0.03),
        blurRadius: 20,
        spreadRadius: 0,
        offset: Offset(0, 4),
      ),
    ],
  );

  BoxDecoration boxShadowRoundedCorner(
    context,
    double blurRadius, {
    Color? colors,
    boxShadowColor,
    Color? borderColors,
    double? radius,
    Offset? offset,
    double? spreadRadius,
  }) => BoxDecoration(
    boxShadow: [
      BoxShadow(
        color:
            boxShadowColor ??
            appColor(context).appTheme.boxShadowColor.withValues(alpha: 0.2),
        blurRadius: blurRadius ?? 10,
        spreadRadius: spreadRadius ?? 1,
        offset: offset ?? Offset(0, 0),
      ),
    ],
    border: Border.all(
      color:
          borderColors ??
          appColor(context).appTheme.black.withValues(alpha: 0.05),
      width: Sizes.s1,
    ),
    borderRadius: BorderRadius.circular(radius ?? AppRadius.r12),
    color: colors ?? appColor(context).appTheme.foodWhiteColor,
  );

  BoxDecoration boxShadowRoundedCornerAppkartMain(
    context, {
    double? blurRadius,
    Color? colors,
    boxShadowColor,
    Color? borderColors,
    double? borderRadius,
    double? spreadRadius,
    Offset? offset,
  }) => BoxDecoration(
    color: colors ?? appColor(context).appTheme.white,
    borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.r6),
    border: Border.all(color: borderColors ?? appTheme.borderCLr, width: 1),
    boxShadow: [
      BoxShadow(
        offset: offset ?? Offset(0, 4),
        blurRadius: blurRadius ?? 20,
        spreadRadius: spreadRadius ?? 0,
        color: boxShadowColor ?? appTheme.screenDarkBg.withValues(alpha: 0.03),
      ),
    ],
  );

  BoxDecoration chattingBoxShadows(context, double blurRadius) => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      colors: [
        appColor(context).appTheme.chattingPrimaryShadow1Color,
        appColor(context).appTheme.chattingPrimaryShadow2Color,
      ],
    ),
    boxShadow: [
      BoxShadow(
        color: appColor(
          context,
        ).appTheme.chattingSplashShadowColor.withValues(alpha: 0.8),
        blurRadius: blurRadius,
        offset: Offset(0, 2),
      ),
    ],
    borderRadius: BorderRadius.circular(AppRadius.r14),
  );

  BoxDecoration groceryBoxShadowRoundedCorner(
    context,
    double blurRadius,
    double spreadRadius,
    Offset offset, {
    Color? colors,
    Color? borderColor,
    boxshadowColors,
    double? radius,
  }) => BoxDecoration(
    boxShadow: [
      BoxShadow(
        color:
            boxshadowColors ??
            appColor(context).appTheme.black.withValues(alpha: 0.03),
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
        offset: offset ?? Offset(0, 0),
      ),
    ],
    border: Border.all(
      color: borderColor ?? appColor(context).appTheme.groceryBorderColor,
      width: Sizes.s1,
    ),
    borderRadius: BorderRadius.circular(radius ?? AppRadius.r12),
    color: colors ?? appColor(context).appTheme.white,
  );

  BoxDecoration hotelBoxShadowRoundedCorner(
    context, {
    double? blurRadius,
    double? spreadRadius,
    Offset? offset,
    Color? colors,
    borderColor,
    double? radius,
    BorderRadiusGeometry? borderRadius,
  }) => BoxDecoration(
    boxShadow: [
      BoxShadow(
        color: appColor(
          context,
        ).appTheme.hotelBoxShadowColor.withValues(alpha: 0.04),
        blurRadius: blurRadius ?? 12,
        spreadRadius: spreadRadius ?? 0,
        offset: offset ?? Offset(0, 2),
      ),
    ],
    border: Border.all(
      color:
          borderColor ??
          appColor(
            context,
          ).appTheme.hotelBookingPrimaryColor.withValues(alpha: 0.1),
      width: Sizes.s1,
    ),
    borderRadius:
        borderRadius ?? BorderRadius.circular(radius ?? AppRadius.r10),
    color: colors ?? appColor(context).appTheme.white,
  );

  BoxDecoration learningBoxShadowRoundedCorner(
    context, {
    double? blurRadius,
    double? spreadRadius,
    Offset? offset,
    Color? colors,
    boxShadowColor,
    double? radius,
    BorderRadiusGeometry? borderRadius,
  }) => BoxDecoration(
    boxShadow: [
      BoxShadow(
        color: boxShadowColor ?? appTheme.black,
        blurRadius: blurRadius ?? 0,
        spreadRadius: spreadRadius ?? 0,
        offset: offset ?? Offset(2, 2),
      ),
    ],
    borderRadius: borderRadius ?? BorderRadius.circular(radius ?? AppRadius.r8),
    color: colors ?? appColor(context).appTheme.ecommerceElementBgColor,
  );

  BoxDecoration movieBoxShadowRoundedCorner(
    context, {
    double? blurRadius,
    double? spreadRadius,
    Offset? offset,
    Color? colors,
    double? radius,
    BorderRadiusGeometry? borderRadius,
  }) => BoxDecoration(
    boxShadow: [
      BoxShadow(
        blurRadius: blurRadius ?? 0.04,
        spreadRadius: spreadRadius ?? 0,
        offset: offset ?? Offset(0, 0),
      ),
    ],
    border: Border.all(
      color: appColor(context).appTheme.trans,
      width: Sizes.s1,
    ),
    borderRadius: borderRadius ?? BorderRadius.circular(radius ?? AppRadius.r6),
    color:
        colors ??
        appColor(context).appTheme.movieLoginBgColor.withValues(alpha: 0.06),
  );

  BoxDecoration fitnessRoundedCorner(
    context, {
    Color? colors,
    Color? borderColor,
    double? radius,
    BorderRadiusGeometry? borderRadius,
  }) => BoxDecoration(
    border: Border.all(
      color: borderColor ?? appColor(context).appTheme.fitnessBorderColor,
      width: Sizes.s1,
    ),
    borderRadius:
        borderRadius ?? BorderRadius.circular(radius ?? AppRadius.r40),
    color:
        colors ??
        (appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.groceryDarkColor),
  );

  BoxDecoration salonRoundedCorner(
    context, {
    Color? colors,
    Color? borderColor,
    double? radius,
    BorderRadiusGeometry? borderRadius,
  }) => BoxDecoration(
    border: Border.all(
      color: borderColor ?? appColor(context).appTheme.ecommerceBorderColor,
      width: Sizes.s1,
    ),
    borderRadius: borderRadius ?? BorderRadius.circular(radius ?? AppRadius.r8),
    color: colors ?? appColor(context).appTheme.white,
  );

  // AppBar appBarFitness(
  //   context,
  //   title, {
  //   bool showBackButton = true,
  //   bool? isBottomBarScreen,
  //   VoidCallback? onPressed,
  // }) => AppBar(
  //   backgroundColor: appTheme.fitnessBackgroundColor,
  //   centerTitle: true,
  //   title: TextWidgetsCommon(
  //     text: title,
  //     style: AppCss.outfitSemiBold20.textColor(
  //       appColor(context).appTheme.white,
  //     ),
  //   ),
  //   leading: showBackButton
  //       ? IconButton(
  //           icon: Image.asset(
  //             isArabic(context)
  //                 ? fitnessImageAssets.fitnessRightArrow
  //                 : fitnessImageAssets.fitnessBack,
  //             height: Sizes.s40,
  //             width: Sizes.s40,
  //           ),
  //           onPressed: () {
  //             if (onPressed != null) {
  //               onPressed();
  //             } else {
  //               route.pop(context);
  //             }
  //           },
  //         )
  //       : null,
  // );

  Widget squareCheckBox(
    context,
    onTaps,
    isSelected,
    checkConWidth,
    checkConHeight,
    shapes,
    checkFillContainerColor,
    unSelectedConHeight,
    unSelectedConWidth,
  ) {
    return GestureDetector(
      onTap: onTaps,
      child: isSelected
          ? Container(
              width: checkConWidth,
              height: checkConHeight,
              decoration: BoxDecoration(
                color: checkFillContainerColor,
                shape: shapes,
                borderRadius: BorderRadius.all(Radius.circular(Sizes.s6)),
                border: Border.all(color: checkFillContainerColor, width: 1),
              ),
              child: Icon(
                Icons.check,
                color: appColor(context).appTheme.white,
                size: Sizes.s14,
              ),
            )
          : Container(
              width: unSelectedConWidth,
              height: unSelectedConHeight,
              decoration: BoxDecoration(
                border: Border.all(
                  color: appColor(context).appTheme.lightText,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(AppRadius.r6),
                color: appColor(context).appTheme.white,
              ),
            ),
    );
  }

  Widget leftCloseTitle(context, imageName, textName, {stylesData}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SvgPicture.asset(imageName).inkWell(onTap: () => route.pop(context)),
        Expanded(
          child: Align(
            alignment: Alignment.center,
            child: TextWidgetsCommon(
              text: textName,
              style:
                  stylesData ??
                  AppCss.metrophobicBold18.textColor(
                    appColor(context).appTheme.darkText,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
