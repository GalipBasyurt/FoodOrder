import 'package:flutter/gestures.dart';
import 'package:food_order/bloc/password_visibility_bloc/password_visibility_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../config.dart';

class FurnitureAuthWidget {
  Widget commanRichTextUi(
    context, {
    String? title2,
    GestureTapCallback? onTaps,
  }) {
    return CommanRichtextWidget(
      titleTxt1: chattingFont.dontHaveAccount,
      style1: AppCss.poppinsRegular13
          .textHeight(1.5)
          .textColor(appColor(context).appTheme.lightText),
      titleTxt2: title2 ?? appFonts.signUp,
      recognizerSecondText: TapGestureRecognizer()..onTap = onTaps,
      style2: AppCss.poppinsRegular13
          .textHeight(1.5)
          .textColor(appColor(context).appTheme.ecommerceDarkColor),
    );
  }

  // Widget socialLoginUi(context) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.center,
  //     children: [
  //       ...furnitureArray.socialLogoWithNameList.map((item) {
  //         return Expanded(
  //           flex: 1,
  //           child: Container(
  //             margin: EdgeInsets.symmetric(horizontal: Sizes.s8),
  //             height: Sizes.s65,
  //             width: Sizes.s100,
  //             padding: EdgeInsets.symmetric(
  //               horizontal: Sizes.s36,
  //               vertical: Sizes.s18,
  //             ),
  //             decoration: BoxDecoration(
  //               color: appColor(context).isDarkMode == false
  //                   ? appColor(
  //                       context,
  //                     ).appTheme.ecommerceDarkColor.withValues(alpha: 0.06)
  //                   : appTheme.groceryDarkColor,
  //               borderRadius: BorderRadius.all(Radius.circular(AppRadius.r6)),
  //             ),
  //             child: Image.asset(
  //               item["imageName"],
  //               height: Sizes.s34,
  //               width: Sizes.s34,
  //             ),
  //           ),
  //         );
  //       }),
  //     ],
  //   );
  // }

  Widget topTextUi(context, {String? title, subTitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidgetsCommon(
          text: title ?? hotelFont.letsYouIn,
          style: AppCss.poppinsSemiBold22
              .textHeight(1.5)
              .textColor(
                appColor(context).isDarkMode == false
                    ? appColor(context).appTheme.ecommerceDarkColor
                    : appTheme.white,
              ),
        ),
        TextWidgetsCommon(
          text: hotelFont.heyYouMissed,
          style: AppCss.poppinsRegular14
              .textHeight(1.2)
              .textColor(appTheme.lightText),
        ),
      ],
    ).paddingOnly(bottom: Sizes.s20);
  }

  // Widget loginTextFormFieldUI(context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       FurnitureCommanTitleWithTextformfield(
  //         prefixImageName: groceryImageAssets.sms,
  //         titleText: hotelFont.emailId,
  //         hintText: hotelFont.enterEmailId,
  //       ),
  //       BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
  //         builder: (context, state) {
  //           return FurnitureCommanTitleWithTextformfield(
  //             prefixImageName: hotelImageAssets.keyIcon,
  //             obscureText: state.isObscured,
  //             sufixIcon: GestureDetector(
  //               onTap: () => context.read<PasswordVisibilityBloc>().add(
  //                 ShowPassword("password"),
  //               ),
  //               child: Image.asset(
  //                 state.isObscured
  //                     ? hotelImageAssets.inVisiblePwd
  //                     : hotelImageAssets.visiblePwd,
  //                 height: Sizes.s20,
  //                 width: Sizes.s20,
  //               ).padding(vertical: Sizes.s15, right: Sizes.s8),
  //             ),
  //             titleText: jewelleryFont.password,
  //             hintText: appFonts.enterYourPassword,
  //           );
  //         },
  //       ),
  //     ],
  //   );
  // }
}
