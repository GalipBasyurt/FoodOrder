import 'package:flutter_svg/flutter_svg.dart';

import '../../../../config.dart';

class SalonAuthWidget {
  Widget commanRichTextUi(
    context,
    title2,
    routeNameData, {
    String? title1,
    arg,
  }) {
    return Column(
      children: [
        // SvgPicture.asset(
        //   appColor(context).isDarkMode == false
        //       ? eSvgAssets.orSignInWith
        //       : salonSvgAssets.orSignInWithDarkMode,
        // ),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: salonArray.socialLogoList.asMap().entries.map((item) {
        //     return CommanBorderWithCircleSquareImage(
        //       imageName: item.value["imageName"],
        //       borderColor: appTheme.lightText.withValues(alpha: 0.20),
        //     ).padding(horizontal: Sizes.s4);
        //   }).toList(),
        // ).padding(top: Sizes.s40, bottom: Sizes.s35),
        // CommanRichtextWidget(
        //   titleTxt1: title1 ?? salonFont.ifYouAreNew,
        //   style1: AppCss.latoRegular14
        //       .textHeight(1.5)
        //       .textColor(appColor(context).appTheme.ecommerceLightColor),
        //   titleTxt2: title2 ?? appFonts.signUp,
        //   recognizerSecondText: TapGestureRecognizer()
        //     ..onTap = () => route.pushReplacementNamed(
        //       context,
        //       routeNameData ?? routeName.ecommerceSignUpScreen,
        //     ),
        //   style2: AppCss.latoRegular14
        //       .textHeight(1.5)
        //       .textDecoration(
        //         TextDecoration.underline,
        //         color: appColor(context).appTheme.salonPrimaryColor,
        //       )
        //       .textColor(appColor(context).appTheme.salonPrimaryColor),
        // ),
      ],
    );
  }

  // Widget loginTextFormFieldUI(context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       SalonCommanTitleWithTextformfield(
  //         titleText: salonFont.emailId,
  //         hintText: salonFont.emailId,
  //       ),
  //       BlocBuilder<PasswordVisibilityBloc, PasswordVisibilityState>(
  //         builder: (context, state) {
  //           return SalonCommanTitleWithTextformfield(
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
  //             titleText: chattingFont.password,
  //             hintText: chattingFont.password,
  //           );
  //         },
  //       ),
  //     ],
  //   );
  // }
}
