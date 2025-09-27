import 'dart:ui';

import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanShowdialogWidget {
  show(
    BuildContext context,
    String? title,
    String? subTitle,
    String? buttonName,
    bool? isTextFormFieldShow,
    double? imgHeight,
    double? imgWidth, {
    Widget? widgetData,
    bool? isYesNoBtn,
    Color? colorBtn,
    String? yesBtnName,
    imageName,
    String? noBtnName,
    GestureTapCallback? onTapYes,
    GestureTapCallback? onTapNo,
    Color? yesBtnColor,
    Color? noBtnColor,
    Color? textFieldBackColor,
    textFieldBorderColor,
    alertBackGroundColor,
    TextStyle? styleBtn,
    TextStyle? titleStyle,
    textStyle,
    TextStyle? subTitleStyle,
  }) async {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: Sizes.s10, sigmaY: Sizes.s10),
        child: PopScope(
          canPop: true,
          child: AlertDialog(
            backgroundColor: appColor(context).isDarkMode == false
                ? null
                : alertBackGroundColor,
            insetPadding: EdgeInsets.symmetric(
              vertical: Sizes.s15,
              horizontal: Sizes.s15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r25),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                VSpace(Sizes.s15),
                TextWidgetsCommon(
                  text: title,
                  style: titleStyle ?? AppCss.metrophobicSemiBold20,
                ),
                TextWidgetsCommon(
                  textAlign: TextAlign.center,
                  text: subTitle,
                  style:
                      subTitleStyle ??
                      AppCss.metrophobicRegular12
                          .textHeight(1.3)
                          .textColor(appColor(context).appTheme.lightText),
                ).padding(
                  horizontal: Sizes.s35,
                  top: Sizes.s10,
                  bottom: isTextFormFieldShow == false ? Sizes.s40 : Sizes.s16,
                ),
                widgetData ??
                    Image.asset(
                      imageName ?? eImageAssets.feedbackImg,
                      height: imgHeight,
                      width: imgWidth,
                      fit: BoxFit.fill,
                    ),
                isTextFormFieldShow == true
                    ? CommanTextFormFieldWidget(
                        hintText: appFonts.addComment,
                        obscureText: false,
                        maxLines: 3,
                        readOnly: false,
                        color: textFieldBackColor,
                        hintStyle:
                            textStyle ??
                            AppCss.metrophobicRegular14.textColor(
                              appColor(context).appTheme.lightText,
                            ),
                        style:
                            textStyle ??
                            AppCss.metrophobicRegular14.textColor(
                              appColor(context).appTheme.lightText,
                            ),
                      ).paddingOnly(top: Sizes.s16, bottom: Sizes.s15)
                    : SizedBox.shrink(),
                isYesNoBtn == true
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 1,
                            child: CommanButton(
                              color: yesBtnColor,
                              text: yesBtnName,
                              style: styleBtn,
                              onTap: onTapYes,
                            ),
                          ),
                          HSpace(Insets.i10),
                          Expanded(
                            flex: 1,
                            child: CommanButton(
                              style: styleBtn,
                              color: noBtnColor,
                              text: noBtnName,
                              onTap: onTapNo,
                            ),
                          ),
                        ],
                      )
                    : CommanButton(
                        color: colorBtn,
                        text: buttonName ?? appFonts.submitNow,
                        style: styleBtn,
                        onTap: () {
                          if (buttonName == appFonts.submitNow) {
                            Navigator.pop(context);
                          } else if (buttonName == appFonts.backToHome) {
                            route.pushNamedAndRemoveUntil(
                              context,
                              routeName.foodOrderDashboardScreen,
                            );
                          }
                        },
                      ).paddingOnly(
                        top: isTextFormFieldShow == false
                            ? Sizes.s40
                            : Sizes.s0,
                        left: Sizes.s20,
                        right: Sizes.s20,
                        bottom: Sizes.s15,
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
