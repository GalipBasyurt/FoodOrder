import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/bottom_bloc/setting_bloc/setting_bloc.dart';
import 'package:food_order/bloc/password_visibility_bloc/password_visibility_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/comman_square_check_box_widget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/hotel_comman_title_with_textformField.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class HotelSigninSignupWidget {
  Widget horizontalLineAndTextGif(
    BuildContext context,
    String? title,
    String? subTitle, {
    bool? isBackArrow,
    TextStyle? titleStyle,
    subTitleStyle,
    double? vSpace,
  }) {
    final color = appColor(context).appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isBackArrow == false
            ? SizedBox.shrink()
            : SvgPicture.asset(
                isArabic(context)
                    ? hotelSvgAssets.rightArrowIcon
                    : hotelSvgAssets.backIconSvg,
                color: appColor(context).isDarkMode == false
                    ? appTheme.black
                    : appTheme.white,
              ).inkWell(onTap: () => route.pop(context)),
        VSpace(Insets.i20),
        Transform.scale(
          scaleX: 1.2,
          scaleY: 0.3,
          child: Image.asset(
            hotelGifAssets.authContainer,
            color: appColor(context).isDarkMode == false ? null : color.white,
            height: Sizes.s25,
            width: Sizes.s100,
          ),
        ),
        TextWidgetsCommon(
          text: title ?? hotelFont.letsYouIn,
          style:
              titleStyle ??
              AppCss.mulishBold22
                  .textHeight(1.5)
                  .textColor(color.ecommerceDarkColor),
        ),
        TextWidgetsCommon(
          text: subTitle,
          style:
              subTitleStyle ??
              AppCss.mulishMedium14.textHeight(1.5).textColor(color.lightText),
        ),
        VSpace(vSpace ?? Insets.i20),
      ],
    );
  }

  Widget socialLogoWithName(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...hotelArray.socialLogoWithNameList.map((item) {
          return Expanded(
            flex: 1,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: Sizes.s6),
              height: Sizes.s100,
              width: Sizes.s100,
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.s14,
                vertical: Sizes.s18,
              ),
              decoration: CommanWidget().hotelBoxShadowRoundedCorner(
                context,
                borderColor: appColor(context).isDarkMode == false
                    ? null
                    : appColor(context).appTheme.hotelDarkModeColor,
                colors: appColor(context).isDarkMode == false
                    ? null
                    : appColor(context).appTheme.hotelDarkModeColor,
              ),
              child: Column(
                children: [
                  Image.asset(
                    item["imageName"],
                    height: Sizes.s34,
                    width: Sizes.s34,
                  ),
                  VSpace(Insets.i7),
                  TextWidgetsCommon(
                    text: item["socialName"],
                    style: AppCss.mulishSemiBold14.textColor(
                      appColor(context).isDarkMode == false
                          ? appColor(context).appTheme.ecommerceDarkColor
                          : appColor(context).appTheme.white,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget remeberMeAndForgotPassword(
    BuildContext context, {
    TextStyle? textStyle,
    TextStyle? textStyleRemeber,
    Color? checkFillContainerColor,
    Color? borderColor,
    Color? checkFillColor,
    GestureTapCallback? ontap,
  }) {
    final color = appColor(context).appTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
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
                  checkFillContainerColor:
                      checkFillContainerColor ?? color.hotelBookingPrimaryColor,
                  borderColor:
                      borderColor ??
                      color.hotelBookingPrimaryColor.withValues(alpha: 0.1),
                  checkFillColor: checkFillColor ?? color.white,
                  unSelectedConWidth: Sizes.s20,
                  unSelectedConHeight: Sizes.s20,
                );
              },
            ),
            HSpace(Insets.i8),
            TextWidgetsCommon(
              text: hotelFont.rememberMe,
              style:
                  textStyleRemeber ??
                  AppCss.mulishMedium12
                      .textHeight(1.5)
                      .textColor(color.ecommerceDarkColor),
            ),
          ],
        ),
        TextWidgetsCommon(
          text: appFonts.foodForgotPassword,
          style:
              textStyle ??
              AppCss.mulishMedium12
                  .textHeight(1.5)
                  .textColor(color.hotelBookingPrimaryColor),
        ).inkWell(
          onTap:
              ontap ??
              () =>
                  route.pushNamed(context, routeName.hotelResetPasswordScreen),
        ),
      ],
    );
  }

  Widget dontHaveAccount(
    BuildContext context,
    firstTilte,
    secondSpanTitle,
    secondSpanRouteName,
  ) {
    final color = appColor(context).appTheme;
    return CommanRichtextWidget(
      titleTxt1: firstTilte ?? chattingFont.dontHaveAccount,
      style1: AppCss.poppinsRegular14
          .textHeight(1.5)
          .textColor(color.ecommerceLightColor),
      titleTxt2: secondSpanTitle ?? appFonts.signUp,
      recognizerSecondText: TapGestureRecognizer()
        ..onTap = () =>
            route.pushReplacementNamed(context, secondSpanRouteName),
      style2: AppCss.poppinsMedium14
          .textHeight(1.5)
          .textColor(color.ecommerceDarkColor),
    ).alignment(Alignment.center);
  }

  Widget passwordUi(
    context,
    prefixImageName,
    passwordType,
    titleText,
    hintText,
  ) {
    return BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
      builder: (context, state) {
        return HotelCommanTitleWithTextformfield(
          obscureText: state.isObscured,
          prefixImageName: prefixImageName ?? hotelImageAssets.keyIcon,
          sufixIcon: GestureDetector(
            onTap: () => context.read<PasswordVisibilityBloc>().add(
              ShowPassword(passwordType ?? "password"),
            ),
            child: Image.asset(
              state.isObscured
                  ? hotelImageAssets.inVisiblePwd
                  : hotelImageAssets.visiblePwd,
              height: Sizes.s20,
              width: Sizes.s20,
            ).padding(vertical: Sizes.s15, right: Sizes.s8),
          ),
          titleText: titleText ?? chattingFont.password,
          hintText: hintText ?? hotelFont.hotelStarPwd,
        );
      },
    );
  }

  Widget loginTextFormFieldUI(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HotelCommanTitleWithTextformfield(
          prefixImageName: groceryImageAssets.sms,
          titleText: hotelFont.emailId,
          hintText: language(context, hotelFont.esampleUser),
        ),
        HotelSigninSignupWidget().passwordUi(
          context,
          hotelImageAssets.keyIcon,
          "password",
          chattingFont.password,
          language(context, hotelFont.hotelStarPwd),
        ),
      ],
    );
  }
}
