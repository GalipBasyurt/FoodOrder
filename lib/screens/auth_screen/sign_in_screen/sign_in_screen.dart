import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/image_with_square_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../../../config.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String phoneNumber = "";
    String phoneNumberFormatted = "";
    String countryCode = "";
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) return;
          route.pushReplacementNamed(context, routeName.appkartMainDashboard);
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                eImageAssets.signInTop,
                fit: BoxFit.fill,
                height: Sizes.s220,
                width: MediaQuery.of(context).size.width,
              ),
              TextWidgetsCommon(
                text: language(context, appFonts.welcome),
                style: AppCss.metrophobicBold24
                    .letterSpace(0.5)
                    .textHeight(1.7),
              ).padding(horizontal: Sizes.s20, top: Sizes.s35),
              TextWidgetsCommon(
                text: language(context, appFonts.pleaseLoginYourAccount),
                style: AppCss.metrophobicRegular18
                    .textHeight(1.5)
                    .letterSpace(0.3)
                    .textColor(appColor(context).appTheme.lightText),
              ).padding(left: Sizes.s20, bottom: Sizes.s34),
              TextWidgetsCommon(
                text: language(context, appFonts.mobileNumber),
                style: AppCss.metrophobicSemiBold16
                    .letterSpace(0.3)
                    .textColor(appColor(context).appTheme.darkText),
              ).padding(horizontal: Sizes.s20, bottom: Sizes.s10),
              Container(
                margin: EdgeInsets.symmetric(horizontal: Sizes.s20),
                decoration: BoxDecoration(
                  color: appColor(context).isDarkMode == false
                      ? appColor(context).appTheme.elementBg
                      : appColor(context).appTheme.foodBottomColor,
                  borderRadius: BorderRadius.circular(AppRadius.r6),
                ),
                child: IntlPhoneField(
                  flagsButtonPadding: EdgeInsets.all(Sizes.s8),
                  dropdownIconPosition: IconPosition.trailing,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(vertical: Sizes.s10),
                    hintText: language(context, appFonts.hintMobileNo),
                    hintStyle: AppCss.metrophobicMedium14
                        .letterSpace(0.3)
                        .textColor(appColor(context).appTheme.lightText),
                    border: InputBorder.none,
                  ),
                  cursorColor: appColor(context).appTheme.foodPrimaryColor,
                  dropdownIcon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: Sizes.s25,
                    color: appColor(context).isDarkMode == false
                        ? appColor(context).appTheme.darkText
                        : appTheme.white,
                  ),
                  disableLengthCheck: true,
                  initialCountryCode: 'IN',
                  pickerDialogStyle: PickerDialogStyle(
                    backgroundColor: appColor(context).appTheme.white,
                    searchFieldInputDecoration: InputDecoration(
                      hintText: "Search country",
                      hintStyle: TextStyle(
                        color: appColor(context).appTheme.lightText,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(Sizes.s16),
                        borderSide: BorderSide(
                          color: appColor(context).appTheme.lightText,
                          width: 1.5,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(Sizes.s10),
                      ),
                    ),
                    countryCodeStyle: AppCss.metrophobicMedium14.textColor(
                      appColor(context).appTheme.darkText,
                    ),
                    countryNameStyle: AppCss.metrophobicMedium14.textColor(
                      appColor(context).appTheme.darkText,
                    ),
                    listTileDivider: Divider(
                      color: appColor(context).appTheme.lightText,
                    ),
                  ),
                  onCountryChanged: (value) {
                    print("jayshree ram  code:${value.dialCode}");
                    countryCode = value.dialCode;
                  },
                  onChanged: (phone) {
                    String rawNumber = phone.number;
                    if (rawNumber.length == 10) {
                      phoneNumberFormatted =
                          "${rawNumber.substring(0, 3)} ${rawNumber.substring(3, 6)} ${rawNumber.substring(6, 10)}";
                    } else {
                      phoneNumberFormatted = rawNumber;
                    }
                    countryCode = phone.countryCode.split('+')[1];
                    print("jiya$countryCode");

                    phoneNumber = phoneNumberFormatted;
                  },
                ),
              ),
              CommanButton(
                    text: language(context, appFonts.sendOtp),
                    style: AppCss.metrophobicMedium18.textColor(
                      appTheme.darkText,
                    ),
                  )
                  .inkWell(
                    onTap: () => route.pushNamed(
                      context,
                      routeName.sendOtpScreen,
                      arg: {"dialCode": countryCode, "phoneNo": phoneNumber},
                    ),
                  )
                  .padding(
                    horizontal: Sizes.s20,
                    top: Sizes.s34,
                    bottom: Sizes.s45,
                  ),
              TextWidgetsCommon(
                text: language(context, appFonts.loginWith),
                style: AppCss.metrophobicSemiBold18
                    .letterSpace(0.3)
                    .textColor(appColor(context).appTheme.darkText),
              ).center(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ImageWithSquareWidgets(
                    image: eImageAssets.appleLogo,
                    imageColor: appColor(context).isDarkMode == false
                        ? null
                        : appColor(context).appTheme.white,
                    backColor: appColor(context).isDarkMode == false
                        ? null
                        : appColor(context).appTheme.foodBottomColor,
                  ),
                  HSpace(Sizes.s35),
                  ImageWithSquareWidgets(
                    image: eImageAssets.googleLogo,
                    backColor: appColor(context).isDarkMode == false
                        ? null
                        : appColor(context).appTheme.foodBottomColor,
                  ),
                  HSpace(Sizes.s35),
                  ImageWithSquareWidgets(
                    image: eImageAssets.fbLogo,
                    backColor: appColor(context).isDarkMode == false
                        ? null
                        : appColor(context).appTheme.foodBottomColor,
                  ),
                ],
              ).padding(top: Sizes.s25, bottom: Sizes.s40),
            ],
          ),
        ),
      ),
    );
  }
}
