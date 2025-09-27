import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/password_visibility_bloc/password_visibility_bloc.dart';
import 'package:food_order/config.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/comman_rightimg_centertitle_leftimg_widget.dart';
import 'package:food_order/widgets/image_with_text_widgets.dart';
import 'package:food_order/widgets/learning_comman_title_with_textformField.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class LearningAuthWidget {
  Widget textWithText(context, {String? title, subTitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidgetsCommon(
          textAlign: TextAlign.center,
          text: language(context, title.toString().toUpperCase()),
          style: AppCss.outfitSemiBold20
              .textHeight(1.5)
              .textColor(appColor(context).appTheme.ecommerceDarkColor),
        ),
        TextWidgetsCommon(
          textAlign: TextAlign.center,
          text: subTitle ?? learningFont.youHaveBeenMissed,
          style: AppCss.outfitRegular14
              .textHeight(1.5)
              .textColor(appTheme.lightText),
        ),
      ],
    );
  }

  Widget dontHaveAccount(
    context,
    firstSpanTitle,
    secondSpanTitle,
    secondSpanRouteName,
  ) {
    final color = appColor(context).appTheme;
    return CommanRichtextWidget(
      titleTxt1: firstSpanTitle ?? chattingFont.dontHaveAccount,
      style1: AppCss.outfitRegular14.textHeight(1.5).textColor(color.lightText),
      titleTxt2: secondSpanTitle ?? appFonts.signUp,
      recognizerSecondText: TapGestureRecognizer()
        ..onTap = () => route.pushNamed(context, secondSpanRouteName),
      style2: AppCss.outfitSemiBold14
          .textHeight(1.5)
          .textColor(color.ecommerceDarkColor),
    ).alignment(Alignment.center);
  }

  Widget socialBtnUi(context, imageName, title) {
    return ImageWithTextWidgets(
          imageName: imageName,
          imageHeight: Sizes.s20,
          imageWidth: Sizes.s20,
          textName: title,
          hSpace: Sizes.s10,
          textStyle: AppCss.outfitRegular14.textColor(
            appColor(context).isDarkMode == false
                ? appColor(context).appTheme.ecommerceDarkColor
                : appTheme.white,
          ),
        )
        .paddingSymmetric(vertical: Sizes.s12, horizontal: Sizes.s36)
        .decorated(
          color: appColor(context).isDarkMode == false
              ? appTheme.white
              : appTheme.blogNotificationTitleColor,
          borderRadius: BorderRadius.circular(Sizes.s5),
        );
  }

  Widget learningAppBarSingalTitle(
    context,
    title, {
    GestureTapCallback? onTap,
  }) {
    return CommanRightimgCentertitleLeftimgWidget(
      assetImageName: salonImageAssets.salonBackCircle,
      isCustomCircle: true,
      title: title ?? appFonts.search,
      onTap: onTap,
      titleStyle: AppCss.outfitSemiBold20.textColor(
        appColor(context).appTheme.darkText,
      ),
      isShowRightImage: false,
      cSecondHeight: Sizes.s42,
      cSecondWidth: Sizes.s42,
      imageName: isArabic(context)
          ? learningImageAssets.rightSideArrow
          : salonImageAssets.salonBackCircle,
      secondRightImageBackColor: appColor(context).isDarkMode == false
          ? appTheme.white
          : appTheme.blogNotificationTitleColor,
      leftImageColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.white,
      secondPaddingVertical: Sizes.s8,
      secondPaddingHorizontal: Sizes.s8,
      secondImageBorder: Border.all(
        color: appColor(
          context,
        ).appTheme.ecommerceDarkColor.withValues(alpha: 0.1),
        width: 1,
      ),
    );
  }

  Widget loginTextFormFieldUI(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LearningCommanTitleWithTextformfield(
          prefixImageName: groceryImageAssets.sms,
          hintText: hotelFont.esampleUser,
        ),
        VSpace(Insets.i20),
        BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
          builder: (context, state) {
            return LearningCommanTitleWithTextformfield(
              prefixImageName: groceryImageAssets.lock,
              obscureText: state.isObscured,
              sufixIcon: GestureDetector(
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
              hintText: chattingFont.passwordHint,
            );
          },
        ),
      ],
    );
  }
}
