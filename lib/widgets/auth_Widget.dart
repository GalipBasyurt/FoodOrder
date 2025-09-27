import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/password_visibility_bloc/password_visibility_bloc.dart';
import 'package:food_order/config.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/widgets/comman_border_with_circle_square_image.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/ecommerce_comman_button_widget.dart';
import 'package:food_order/widgets/ecommerce_comman_textformfieldwidget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class AuthWidget {
  Widget titleAndSubTitle(
    context,
    title,
    subTitle,
    spaceBelow, {
    double? subTitleHorizontalSpace,
  }) {
    return Column(
      children: [
        TextWidgetsCommon(
          text: title ?? eThemeFont.heySignUp,
          style: AppCss.latoBold24
              .textHeight(1.7)
              .letterSpace(0.5)
              .textColor(appColor(context).appTheme.ecommerceDarkColor),
        ),
        TextWidgetsCommon(
          textAlign: TextAlign.center,
          text: subTitle ?? eThemeFont.pleaseSignUpWithYourAccount,
          style: AppCss.latoRegular18
              .letterSpace(0.3)
              .textHeight(1.5)
              .textColor(appColor(context).appTheme.lightText),
        ),
        VSpace(spaceBelow ?? Insets.i42),
      ],
    );
  }

  Widget socialMediaRichText(context, title1, title2, routeNameData) {
    return Column(
      children: [
        SvgPicture.asset(
          appColor(context).isDarkMode == false
              ? eSvgAssets.orSignInWith
              : eCommerceSvgAssets.orSignInWithDark,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CommanBorderWithCircleSquareImage(
              imageName: eImageAssets.googleLogo,
              borderColor: appTheme.lightText.withValues(alpha: 0.20),
            ).paddingOnly(right: Sizes.s11),
            CommanBorderWithCircleSquareImage(
              imageName: eImageAssets.fbLogo,
              borderColor: appTheme.lightText.withValues(alpha: 0.20),
            ).paddingOnly(right: Sizes.s11),
            CommanBorderWithCircleSquareImage(
              imageName: eImageAssets.appleLogo,
              borderColor: appTheme.lightText.withValues(alpha: 0.20),
            ),
          ],
        ).padding(horizontal: Sizes.s58, top: Sizes.s40),
        CommanRichtextWidget(
          titleTxt1: '${title1}   ',
          style1: AppCss.latoRegular14
              .textHeight(1.5)
              .textColor(appColor(context).appTheme.ecommerceLightColor),
          titleTxt2: title2 ?? appFonts.signUp,
          recognizerSecondText: TapGestureRecognizer()
            ..onTap = () => route.pushReplacementNamed(
              context,
              routeNameData ?? routeName.ecommerceSignUpScreen,
            ),
          style2: AppCss.latoRegular14
              .textHeight(1.5)
              .textDecoration(
                TextDecoration.underline,
                color: appColor(context).appTheme.ecommerceDarkColor,
              )
              .textColor(appColor(context).appTheme.ecommerceDarkColor),
        ).paddingOnly(top: Sizes.s32),
      ],
    );
  }

  Widget loginTextFormFieldUi(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EcommerceCommanTextformfieldwidget(
          labelText: language(context, eThemeFont.usernameOrEmail),
        ),
        VSpace(Sizes.s37),
        BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
          builder: (context, state) {
            return EcommerceCommanTextformfieldwidget(
              obscureText: state.isObscured,
              labelText: language(context, eThemeFont.password),
              suffixIcon: GestureDetector(
                onTap: () => context.read<PasswordVisibilityBloc>().add(
                  ShowPassword("password"),
                ),
                child: Image.asset(
                  state.isObscured
                      ? hotelImageAssets.inVisiblePwd
                      : hotelImageAssets.visiblePwd,
                  height: Sizes.s20,
                  width: Sizes.s20,
                ).padding(vertical: Sizes.s15, right: Sizes.s8),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget splashBottom(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          alignment: Alignment.bottomCenter,
          height: Sizes.s10,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: appColor(
                  context,
                ).appTheme.ecommercePrimaryColor.withValues(alpha: 0.6),
                blurRadius: 34,
                spreadRadius: 1,
                offset: Offset(0, -Sizes.s25),
              ),
            ],
          ),
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            VSpace(Sizes.s15),
            TextWidgetsCommon(
              textAlign: TextAlign.center,
              text: eThemeFont.welcomeToBiggestOnlineStore,
              style: AppCss.latoBold20
                  .textHeight(1.0)
                  .letterSpace(0.5)
                  .textColor(appColor(context).appTheme.ecommerceDarkColor),
            ).padding(horizontal: Sizes.s5, bottom: Sizes.s10),
            TextWidgetsCommon(
              textAlign: TextAlign.center,
              text: eThemeFont.exploreTheLatestFashionTrends,
              style: AppCss.latoRegular14
                  .textHeight(1.4)
                  .letterSpace(0.5)
                  .textColor(appColor(context).appTheme.ecommerceTextColor),
            ).padding(horizontal: Sizes.s20),
            EcommerceCommanButtonWidget(
                  text: language(context, eThemeFont.startShopping),
                  style: AppCss.latoSemiBold16.textColor(
                    appColor(context).appTheme.white,
                  ),
                )
                .paddingOnly(top: Sizes.s30, bottom: Sizes.s12)
                .inkWell(
                  onTap: () => route.pushReplacementNamed(
                    context,
                    routeName.ecommerceSignInScreen,
                  ),
                ),
            CommanRichtextWidget(
              titleTxt1: "${language(context, appFonts.alreadyHaveAccount)}  ",
              style1: AppCss.latoSemiBold14
                  .textHeight(1.5)
                  .letterSpace(0.5)
                  .textColor(appColor(context).appTheme.ecommerceLightColor),
              titleTxt2: language(context, appFonts.signIn),
              recognizerSecondText: TapGestureRecognizer()
                ..onTap = () => route.pushReplacementNamed(
                  context,
                  routeName.ecommerceSignInScreen,
                ),
              style2: AppCss.latoSemiBold14
                  .textHeight(1.5)
                  .letterSpace(0.5)
                  .textDecoration(
                    TextDecoration.underline,
                    color: appColor(context).appTheme.ecommerceLightColor,
                  )
                  .textColor(appColor(context).appTheme.ecommerceLightColor),
            ),
          ],
        ).padding(horizontal: Sizes.s15, bottom: Sizes.s30),
      ],
    );
  }
}
