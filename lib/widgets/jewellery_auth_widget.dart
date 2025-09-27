import 'package:flutter/gestures.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../config.dart';

class JewelleryAuthWidget {
  Widget commanRichTextUi(
    context, {
    String? title1,
    title2,
    routeNameData,
    arg,
    imageName,
    GestureTapCallback? onTaps,
  }) {
    return Column(
      children: [
        // CommanRichtextWidget(
        //   // titleTxt1: title1 ?? salonFont.ifYouAreNew,
        //   style1: AppCss.poppinsRegular14
        //       .textHeight(1.5)
        //       .textColor(appColor(context).appTheme.lightText),
        //   titleTxt2: title2 ?? appFonts.signUp,
        //   recognizerSecondText: TapGestureRecognizer()..onTap = onTaps,
        //   style2: AppCss.poppinsRegular14
        //       .textHeight(1.5)
        //       .textColor(appColor(context).appTheme.lightText),
        // ),
        // SvgPicture.asset(
        //   imageName ??
        //       (appColor(context).isDarkMode == false
        //           ? jewellerySvgAssets.signWith
        //           : jewellerySvgAssets.jewellerySignWith),
        //   height: Sizes.s25,
        // ).padding(top: Sizes.s20, bottom: Sizes.s20),
        // Column(
        //   children: jewelleryArray.socialLogoList.asMap().entries.map((item) {
        //     return GroceryCommanButtonWidget(
        //       height: Sizes.s55,
        //       hSpaceSize: Sizes.s10,
        //       image: item.value["imageName"],
        //       imageWidth: Sizes.s20,
        //       imageHeight: Sizes.s20,
        //       borderColor: appColor(context).isDarkMode == false
        //           ? appTheme.elementBg
        //           : appTheme.jewelleryElementBgColor,
        //       borderRadius: BorderRadius.all(Radius.circular(AppRadius.r15)),
        //       style: AppCss.poppinsRegular16.textColor(
        //         appColor(context).isDarkMode == false
        //             ? appTheme.groceryFaceBookTextColor
        //             : appTheme.white,
        //       ),
        //       color: appColor(context).isDarkMode == false
        //           ? appTheme.elementBg
        //           : appTheme.jewelleryElementBgColor,
        //       text: item.value["title"],
        //     ).paddingOnly(bottom: Sizes.s15);
        //   }).toList(),
        // ).padding(bottom: Sizes.s20),
      ],
    );
  }

  // Widget jewelleryLoginTab(context) {
  //   return SingleChildScrollView(
  //     child: Column(
  //       children: [
  //         VSpace(Sizes.s30),
  //         loginTextFormFieldUI(context),
  //         TextWidgetsCommon(
  //               text: jewelleryFont.forgotPassword,
  //               style: AppCss.poppinsRegular14.textColor(appTheme.lightText),
  //             )
  //             .alignment(Alignment.topRight)
  //             .padding(top: Sizes.s10, bottom: Sizes.s25),
  //         JewelleryCommanButtonWidget(text: appFonts.signIn)
  //             .inkWell(
  //               onTap: () =>
  //                   route.pushNamed(context, routeName.jewelleryDashboard),
  //             )
  //             .paddingOnly(bottom: Sizes.s25),
  //         Builder(
  //           builder: (tabContext) {
  //             return JewelleryAuthWidget().commanRichTextUi(
  //               context,
  //               title1: salonFont.ifYouAreNew,
  //               title2: salonFont.createNow,
  //               onTaps: () => DefaultTabController.of(tabContext)?.animateTo(1),
  //             );
  //           },
  //         ),
  //       ],
  //     ).paddingSymmetric(horizontal: Sizes.s20),
  //   );
  // }

  // Widget jewellerySignUpTab(context) {
  //   return SingleChildScrollView(
  //     child: Column(
  //       children: [
  //         VSpace(Sizes.s30),
  //         JewelleryCommanTextformfieldSufixIconWidget(
  //           isPrefixIconDisplay: false,
  //           suffixImageName: jewelleryImageAssets.user,
  //           rightImageColor: appColor(context).appTheme.lightText,
  //           hintText: hotelFont.fullName,
  //         ),
  //         VSpace(Insets.i20),
  //         JewelleryCommanTextformfieldSufixIconWidget(
  //           isPrefixIconDisplay: false,
  //           suffixImageName: jewelleryImageAssets.jewelleryEmail,
  //           rightImageColor: appColor(context).appTheme.lightText,
  //           hintText: fitnessFont.emailAddress,
  //         ),
  //         VSpace(Insets.i20),
  //         BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
  //           builder: (context, state) {
  //             return JewelleryCommanTextformfieldSufixIconWidget(
  //               isPrefixIconDisplay: false,
  //               obscureTexts: state.isObscured,
  //               suffixIcon: GestureDetector(
  //                 onTap: () => context.read<PasswordVisibilityBloc>().add(
  //                   ShowPassword("password"),
  //                 ),
  //                 child: Image.asset(
  //                   state.isObscured
  //                       ? jewelleryImageAssets.lock
  //                       : groceryImageAssets.lock,
  //                   height: Sizes.s20,
  //                   width: Sizes.s20,
  //                 ).padding(vertical: Sizes.s15, right: Sizes.s8),
  //               ),
  //               // suffixImageName: jewelleryImageAssets.lock,
  //               rightImageColor: appColor(context).appTheme.lightText,
  //               hintText: jewelleryFont.password,
  //             );
  //           },
  //         ),
  //         Builder(
  //           builder: (tabContext) {
  //             return JewelleryCommanButtonWidget(text: appFonts.signUp)
  //                 .inkWell(
  //                   onTap: () =>
  //                       DefaultTabController.of(tabContext)?.animateTo(0),
  //                 )
  //                 .padding(vertical: Sizes.s25);
  //           },
  //         ),
  //         Builder(
  //           builder: (tabContext) {
  //             return JewelleryAuthWidget().commanRichTextUi(
  //               context,
  //               title1: appFonts.alreadyHaveAccount,
  //               title2: appFonts.signIn,
  //               imageName: appColor(context).isDarkMode == false
  //                   ? jewellerySvgAssets.signWith
  //                   : jewellerySvgAssets.jewellerySignWith,
  //               onTaps: () => DefaultTabController.of(tabContext)?.animateTo(0),
  //             );
  //           },
  //         ),
  //       ],
  //     ).paddingSymmetric(horizontal: Sizes.s20),
  //   );
  // }

  // Widget loginTextFormFieldUI(context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       JewelleryCommanTextformfieldSufixIconWidget(
  //         isPrefixIconDisplay: false,
  //         suffixImageName: jewelleryImageAssets.jewelleryEmail,
  //         rightImageColor: appColor(context).appTheme.lightText,
  //         hintText: fitnessFont.emailAddress,
  //       ),
  //       VSpace(Insets.i20),
  //       BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
  //         builder: (context, state) {
  //           return JewelleryCommanTextformfieldSufixIconWidget(
  //             isPrefixIconDisplay: false,
  //             obscureTexts: state.confirmObscured,
  //             suffixIcon: GestureDetector(
  //               onTap: () => context.read<PasswordVisibilityBloc>().add(
  //                 ShowPassword("confirm"),
  //               ),
  //               child: Image.asset(
  //                 state.confirmObscured
  //                     ? jewelleryImageAssets.lock
  //                     : groceryImageAssets.lock,
  //                 height: Sizes.s20,
  //                 width: Sizes.s20,
  //               ).padding(vertical: Sizes.s15, right: Sizes.s8),
  //             ),
  //             // suffixImageName: jewelleryImageAssets.lock,
  //             rightImageColor: appColor(context).appTheme.lightText,
  //             hintText: jewelleryFont.password,
  //           );
  //         },
  //       ),
  //     ],
  //   );
  // }
}
