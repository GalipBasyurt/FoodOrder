import 'package:country_pickers/country_pickers.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/bottom_bloc/setting_bloc/setting_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/comman_square_check_box_widget%20copy.dart';
import 'package:food_order/widgets/grocery_comman_textformfield_prefix_icon_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../config.dart';

class PlantAuthWidget {
  Widget textUi(BuildContext context, String? title, String? subTitle) {
    final color = appColor(context).appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidgetsCommon(
          text: title ?? hotelFont.letsYouIn,
          style: AppCss.nunitoBold22
              .textHeight(1.5)
              .textColor(color.ecommerceDarkColor),
        ),
        TextWidgetsCommon(
          text: subTitle,
          style: AppCss.nunitoMedium14
              .textHeight(1.5)
              .textColor(color.lightText),
        ),
        VSpace(Insets.i20),
      ],
    );
  }

  Widget topImageUi(context, {String? image, double? height}) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomRight: Radius.circular(AppRadius.r30),
        bottomLeft: Radius.circular(AppRadius.r30),
      ),
      child: Image.asset(
        image ?? plantImageAssets.plantLoginTop,
        fit: BoxFit.fill,
        height: height ?? Sizes.s220,
        width: double.infinity,
      ),
    );
  }

  Widget dontReceive(context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: language(context, appFonts.didNotReceiveCode),
        style: AppCss.nunitoMedium14
            .textHeight(1.3)
            .textColor(appColor(context).appTheme.lightText),
        children: <TextSpan>[
          TextSpan(
            text: language(context, appFonts.requestAgain),
            style: AppCss.nunitoSemiBold14
                .textHeight(1.3)
                .textColor(appColor(context).appTheme.darkText),
          ),
        ],
      ),
    );
  }

  Widget textFormFieldUi(
    context, {
    String? hintText,
    String? imageName,
    TextStyle? hintStyle,
    textStyle,
    bool? isPrefixIconDisplay,
    EdgeInsetsGeometry? contentPadding,
    final bool? obscureText,
    final Color? fillColors,
    borderColors,
    final Widget? suffixIcon,
  }) {
    return GroceryCommanTextformfieldPrefixIconWidget(
      contentPaddings: EdgeInsets.symmetric(horizontal: Sizes.s15),
      hintText: hintText ?? groceryFont.enterYourEmailHint,
      imageName: imageName ?? groceryImageAssets.sms,
      imageColor: appColor(context).isDarkMode == false
          ? appTheme.lightText
          : appTheme.white,
      fillColor:
          fillColors ??
          (appColor(context).isDarkMode == false
              ? appTheme.plantElementBgColor
              : appTheme.groceryDarkColor),
      borderColor:
          borderColors ??
          (appColor(context).isDarkMode == false
              ? appTheme.plantElementBgColor
              : appTheme.groceryDarkColor),
      imageHeight: Sizes.s20,
      imageWidth: Sizes.s20,
      obscureTexts: obscureText ?? false,
      suffixIcons: suffixIcon,
      keyboardTypes: TextInputType.number,
      isPrefixIconDisplay: isPrefixIconDisplay,
      courseColor: appTheme.plantPrimaryColor,
      hintStyle:
          hintStyle ??
          AppCss.nunitoRegular14.textColor(
            appColor(context).appTheme.lightText,
          ),
      textStyle:
          textStyle ??
          AppCss.nunitoRegular14.textColor(
            appColor(context).appTheme.ecommerceDarkColor,
          ),
    );
  }

  Widget dontHaveAccount(
    BuildContext context,
    firstSpanTitle,
    secondSpanTitle,
    secondSpanRouteName,
  ) {
    final color = appColor(context).appTheme;
    return CommanRichtextWidget(
      titleTxt1: firstSpanTitle ?? chattingFont.dontHaveAccount,
      style1: AppCss.nunitoRegular14.textHeight(1.5).textColor(color.lightText),
      titleTxt2: secondSpanTitle ?? appFonts.signUp,
      recognizerSecondText: TapGestureRecognizer()
        ..onTap = () => route.pushNamed(context, secondSpanRouteName),
      style2: AppCss.nunitoSemiBold14
          .textHeight(1.5)
          .textColor(color.ecommerceDarkColor),
    ).alignment(Alignment.center);
  }

  Widget socialLoginUi(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: plantArray.socialLogoList.map((item) {
        return Image.asset(
              item['imageName'] ?? eImageAssets.googleLogo,
              height: Sizes.s22,
              width: Sizes.s22,
            )
            .paddingAll(Sizes.s16)
            .decorated(
              color: appColor(context).isDarkMode == false
                  ? Color.fromRGBO(255, 255, 255, 1)
                  : appTheme.groceryDarkColor,
              boxShadow: [
                BoxShadow(
                  offset: Offset(2, 3),
                  blurRadius: 0.6,
                  color: appTheme.hotelDashColor.withOpacity(0.19),
                ),
              ],
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.r14)),
            )
            .paddingSymmetric(horizontal: Sizes.s6);
      }).toList(),
    );
  }

  Widget countryPickerUi(
    context,
    isFlagDisplay, {
    Decoration? decoration,
    Color? countryFillColor,
    double? width,
  }) {
    /* return Container(
        width: width ?? 0,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: Sizes.s10),
        decoration: decoration ??
            BoxDecoration(
                color: countryFillColor ??
                    appColor(context).appTheme.plantElementBgColor,
                borderRadius: BorderRadius.circular(Sizes.s6)),
        child: Theme(
          data: Theme.of(context).copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent),
          child: CountryPickerDropdown(
              initialValue: 'US',
              isExpanded: true,
              itemBuilder: (country) {
                return Row(mainAxisSize: MainAxisSize.min, children: [
                  isFlagDisplay == false
                      ? SizedBox.shrink()
                      : CountryPickerUtils.getDefaultFlagImage(country),
                  SizedBox(width: Sizes.s4),
                  Flexible(
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text('+${country.phoneCode}',
                        style: AppCss.latoRegular14.textColor(isFlagDisplay ==
                                false
                            ? appTheme.lightText
                            : appColor(context).appTheme.ecommerceDarkColor),
                        overflow: TextOverflow.ellipsis),
                  ]))
                ]);
              },
              selectedItemBuilder: (country) {
                return Row(mainAxisSize: MainAxisSize.min, children: [
                  if (isFlagDisplay)
                    CountryPickerUtils.getDefaultFlagImage(country),
                  SizedBox(width: Sizes.s4),
                  Text('+${country.phoneCode}',
                      style: AppCss.latoRegular14.textColor(isFlagDisplay
                          ? appColor(context).appTheme.ecommerceDarkColor
                          : appTheme.lightText),
                      overflow: TextOverflow.ellipsis),
                  SizedBox(width: Sizes.s4),
                  Icon(Icons.keyboard_arrow_down,
                      size: 20,
                      color: isFlagDisplay
                          ? appColor(context).isDarkMode == false
                              ? Colors.black
                              : appTheme.white
                          : appTheme.lightText),
                ]);
              },
              onValuePicked: (value) {},
              icon: SizedBox.shrink()),
        ));*/
    return Container(
      width: width ?? 0,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: Sizes.s10),
      decoration:
          decoration ??
          BoxDecoration(
            color:
                countryFillColor ??
                appColor(context).appTheme.plantElementBgColor,
            borderRadius: BorderRadius.circular(Sizes.s6),
          ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        child: CountryPickerDropdown(
          initialValue: 'US',
          isExpanded: true,
          icon: SizedBox.shrink(),
          onValuePicked: (value) {},
          itemBuilder: (country) {
            return Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isFlagDisplay)
                    CountryPickerUtils.getDefaultFlagImage(country),
                  SizedBox(width: Sizes.s4),
                  Text(
                    '+${country.phoneCode}',
                    style: AppCss.latoRegular14.textColor(
                      isFlagDisplay
                          ? appColor(context).appTheme.ecommerceDarkColor
                          : appTheme.lightText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          },
          selectedItemBuilder: (country) {
            return Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (isFlagDisplay)
                    CountryPickerUtils.getDefaultFlagImage(country),
                  SizedBox(width: Sizes.s4),
                  Text(
                    '+${country.phoneCode}',
                    style: AppCss.latoRegular14.textColor(
                      isFlagDisplay
                          ? appColor(context).appTheme.ecommerceDarkColor
                          : appTheme.lightText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(width: Sizes.s4),
                  Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: isFlagDisplay
                        ? (appColor(context).isDarkMode == false
                              ? Colors.black
                              : appTheme.white)
                        : appTheme.lightText,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget countryFlagCodeAndPhoneNo(
    context, {
    bool? isFlagDisplay,
    String? hintText,
    Color? fillColor,
    borderColor,
    countryFillColors,
    double? widthCoutryPicker,
    TextStyle? hintStyle,
    textStyle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        countryPickerUi(
          context,
          isFlagDisplay,
          width: widthCoutryPicker ?? Sizes.s120,
          countryFillColor: countryFillColors,
        ),
        SizedBox(width: Sizes.s10),
        Expanded(
          flex: 3,
          child: PlantAuthWidget().textFormFieldUi(
            context,
            isPrefixIconDisplay: false,
            imageName: groceryImageAssets.lock,
            fillColors: fillColor,
            borderColors: borderColor,
            hintStyle: hintStyle,
            textStyle: textStyle,
            hintText: hintText ?? plantFont.plantPhoneNo,
          ),
        ),
      ],
    );
  }

  Widget checkBoxWithText(context) {
    return Row(
      children: [
        BlocBuilder<SettingBloc, SettingState>(
          builder: (context, state) {
            final bool isSelected = state.selected == true;
            return CommanSquareCheckBoxWidget(
              onTap: () => context.read<SettingBloc>().add(
                RadioButtonSelect(!isSelected),
              ),
              isSelected: isSelected,
              checkConWidth: Sizes.s20,
              checkConHeight: Sizes.s20,
              shape: BoxShape.rectangle,
              iconColor: appColor(context).appTheme.white,
              checkFillContainerColor: appTheme.plantPrimaryColor,
              borderColor: appTheme.plantPrimaryColor,
              checkFillColor: appTheme.white,
              unSelectedConWidth: Sizes.s20,
              unSelectedConHeight: Sizes.s20,
            );
          },
        ),
        HSpace(Insets.i8),
        TextWidgetsCommon(
          text: plantFont.agreeTerms,
          style: AppCss.nunitoMedium14
              .textHeight(1.5)
              .textColor(appColor(context).appTheme.ecommerceDarkColor),
        ),
      ],
    );
  }

  Widget loginTextFormFieldUI(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PlantAuthWidget().textFormFieldUi(
          context,
          hintText: groceryFont.enterYourEmailHint,
        ),
        VSpace(Insets.i20),
        PlantAuthWidget().textFormFieldUi(
          context,
          imageName: groceryImageAssets.lock,
          hintText: groceryFont.enterYourPasswordHint,
        ),
      ],
    );
  }
}
