import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:pinput/pinput.dart';

import '../../../../../config.dart';

class SendOtpScreen extends StatelessWidget {
  const SendOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final dialCode = args?["dialCode"];
    final phoneNumber = args?["phoneNo"];
    final FocusNode _pinFocusNode = FocusNode();
    final TextEditingController _pinController = TextEditingController();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(
              context,
              onPressed: () {
                route.pushNamed(context, routeName.signInScreen);
              },
              language(context, appFonts.otpVerificaTitle),
            )
            .paddingOnly(top: Sizes.s10),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextWidgetsCommon(
            text: language(context, appFonts.aCodeForVerification),
            style: AppCss.metrophobicRegular16
                .letterSpace(0.3)
                .textColor(appColor(context).appTheme.lightText),
          ).paddingOnly(top: Sizes.s6, bottom: Sizes.s11),
          TextWidgetsCommon(
            /*text: (dialCode == "" || phoneNumber == "")
                      ? "+91 635 546 2309"
                      : "+ ${dialCode}  ${phoneNumber}",*/
            text: "+91 635 546 2309",
            style: AppCss.metrophobicSemiBold16
                .letterSpace(0.5)
                .textColor(appColor(context).appTheme.darkText),
          ),
          VSpace(Insets.i53),
          Pinput(
            length: 5,
            focusNode: _pinFocusNode,
            controller: _pinController,
            autofocus: true,
            preFilledWidget: Text(
              language(context, '0'),
              style: AppCss.metrophobicRegular20.textColor(appTheme.lightText),
            ),
            defaultPinTheme: PinTheme(
              width: Sizes.s56,
              height: Sizes.s56,
              padding: EdgeInsets.symmetric(
                vertical: Sizes.s10,
                horizontal: Sizes.s12,
              ),
              margin: EdgeInsets.only(right: Sizes.s5),
              textStyle: AppCss.metrophobicSemiBold20.textColor(
                appColor(context).appTheme.darkText,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(Sizes.s10)),
                color: appColor(context).appTheme.foodElementBgColor,
              ),
            ),
            focusedPinTheme: PinTheme(
              width: Sizes.s56,
              height: Sizes.s56,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              margin: EdgeInsets.only(right: Sizes.s5),
              textStyle: AppCss.metrophobicSemiBold20.textColor(
                appColor(context).appTheme.darkText,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(Sizes.s10)),
                color: appColor(context).appTheme.foodElementBgColor,
                border: Border.all(
                  color: appColor(context).appTheme.foodPrimaryColor,
                  width: 1,
                ),
              ),
            ),
            submittedPinTheme: PinTheme(
              width: Sizes.s56,
              height: Sizes.s56,
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              margin: EdgeInsets.only(right: Sizes.s5),
              textStyle: AppCss.metrophobicSemiBold20.textColor(
                appColor(context).appTheme.darkText,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: appColor(context).appTheme.foodPrimaryColor,
                  width: 1,
                ),
                borderRadius: BorderRadius.all(Radius.circular(Sizes.s10)),
                color: appColor(context).appTheme.foodElementBgColor,
              ),
            ),
          ),
          VSpace(Insets.i53),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: language(context, appFonts.didNotReceiveCode),
              style: AppCss.metrophobicMedium16
                  .textHeight(1.3)
                  .letterSpace(0.5)
                  .textColor(appColor(context).appTheme.lightText),
              children: <TextSpan>[
                TextSpan(
                  text: language(context, appFonts.requestAgain),
                  style: AppCss.metrophobicSemiBold16
                      .textHeight(1.3)
                      .letterSpace(0.5)
                      .textColor(appColor(context).appTheme.darkText),
                ),
              ],
            ),
          ).padding(horizontal: Sizes.s40),
          VSpace(Insets.i60),
          CommanButton(
            text: language(context, appFonts.sendOtp),
            style: AppCss.metrophobicMedium18.textColor(appTheme.darkText),
          ).inkWell(
            onTap: () {
              route.pushNamed(context, routeName.allowLocationScreen);
              FocusScope.of(context).unfocus();
            },
          ),
        ],
      ).padding(all: Sizes.s20),
    );
  }
}
