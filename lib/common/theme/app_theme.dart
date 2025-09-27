import 'package:flutter/material.dart';

enum ThemeType {
  light,
  dark,
}

class AppTheme {
  static ThemeType defaultTheme = ThemeType.light;

//Theme Colors

  bool isDark;
  Color primary;
  Color darkText;
  Color lightText;
  Color elementBg;

  ///AppkartMain Screen Color
  Color appkartBottomColor;
  Color appkartUnselectedBottomColor;
  Color appkartHomeTitleColor;
  Color appkartThemeColor1;
  Color appkartThemeColor2;
  Color appkartThemeColor3;
  Color appkartThemeColor4;
  Color appkartThemeColor5;
  Color appkartThemeColor6;
  Color appkartThemeColor7;
  Color appkartThemeColor8;
  Color appkartThemeColor9;
  Color appkartThemeColor10;
  Color appkartThemeColor11;
  Color appkartThemeColor12;
  Color appkartThemeColor13;
  Color appkartThemeColor14;
  Color appkartThemeColor15;
  Color appkartTopAppBarColor;
  Color appkartTopSubTitleColor;
  Color appkartBtnColor;

  //food order
  Color foodPrimaryColor;
  Color foodDarkColor;
  Color foodLightColor;
  Color foodElementBgColor;
  Color foodRatingColors;
  Color foodShadowColors;
  Color foodSettingColors;

  //Ecommerce app
  Color ecommercePrimaryColor;
  Color ecommerceDarkColor;
  Color ecommerceLightColor;
  Color ecommerceElementBgColor;
  Color ecommerceBorderColor;
  Color ecommerceTextColor;
  Color ecommerceTitleColor;
  Color ecommerceBottomUnselectedTextColor;
  Color ecommerceAddressBackColor;
  Color ecommerceBottomNavigationBarColor;
  Color ecommerceOrderDetailsColor;
  Color ecommerceDarKWhiteColor;
  Color ecommerceCategoryColor;
  Color ecommerceSeeAllColor;
  Color ecommerceAddWishlistColor;

  //chatting theme
  Color chattingPrimaryShadow1Color;
  Color chattingPrimaryShadow2Color;
  Color chattingSplashShadowColor;
  Color chattingDarkColor;
  Color chattingLightColor;
  Color chattingElementBgColor;
  Color chattingBorderColor;
  Color chattingTextColor;
  Color chattingTextFormFieldColor;
  Color chattinngBackgroundColor;
  Color chattinngDarkWhiteColor;

  //Grocery app
  Color groceryPrimaryColor;
  Color groceryDarkColor;
  Color groceryLightColor;
  Color groceryElementBgColor;
  Color groceryBorderColor;
  Color groceryCartTextColor;
  Color groceryProductDetailsTextColor;
  Color groceryProductDetailsGreyTextColor;
  Color groceryFaceBookTextColor;
  Color groceryGrandTotalTextColor;
  Color groceryDarkBackColor;
  Color groceryProfileMenuColor;
  Color groceryImageColor;

  //hotel booking theme
  //Grocery app
  Color hotelBookingPrimaryColor;
  Color hotelBookingElementBgColor;
  Color hotelBoxShadowColor;
  Color hotelTitleColor;
  Color hotelHomeTitleColor;
  Color hotelHomeLightColor;
  Color hotelDashColor;
  Color hotelDetailsColor;
  Color hotelWifiBgColor;
  Color hotelCalenderBgColor;
  Color hotelTextColor;
  Color hotelRadioBtnColor;
  Color hotelSortByColor;
  Color hotelDarkModeColor;
  Color hotelDarkColor;

  //Fitness app
  Color fitnessPrimaryColor;
  Color fitnessDarkColor;
  Color fitnessLightColor;
  Color fitnessElementBgColor;
  Color fitnessBackgroundColor;
  Color fitnessBorderColor;
  Color fitnessReportTextColor;
  Color fitnessHomeTextColor;

  //Blog app
  Color blogPrimaryColor;
  Color blogElementBgColor;
  Color blogSignInTextColor;
  Color blogBorderColor;
  Color blogNotificationTitleColor;
  Color blogNotificationSubTitleColor;

  //Plant app
  Color plantPrimaryColor;
  Color plantElementBgColor;
  Color plantDividerColor;
  Color plantVerticalDividerColor;

  //Pet Theme
  Color petPrimaryColor;
  Color petElementBgColor;
  Color petProfileBgColor;
  Color petDarkColor;
  Color petDarkElementBgColor;

  //Movie Theme
  Color movieSplashTextColor;
  Color movieSplashBlueColor;
  Color movieShadow1BlueColor;
  Color movieLoginBgColor;
  Color movieWhiteColor;
  Color movieBoxShadow1Color;
  Color movieBoxShadow2Color;
  Color movieProgressColor;
  Color movieProfileLogoutColor;

  //Salon Theme
  Color salonPrimaryColor;
  Color salonElementBgColor;
  Color salonDarkColor;

  //cab booking theme
  Color cabBtnColor;
  Color cabElementBgColor;
  Color cabDividerColor;
  Color cabBackgroundColor;

  //Learning Theme
  Color learningPrimaryColor;
  Color learningGreenColor;
  Color learningBorderColor;
  Color learningBgColor;
  Color learningHomeTextGreenColor;
  Color learningDividerColor;

  //Jewellery Theme
  Color jewelleryPrimaryColor;
  Color jewellerySecondPrimaryColor;
  Color jewelleryCartBgColor;
  Color jewelleryElementBgColor;
  Color jewelleryDarkColor;

  //Furniture Theme
  Color furniturePrimaryColor;
  Color furnitureBgColor;
  Color furnitureDarkColor;

  Color ratingColor;
  Color dashLineColor;
  Color foodRatingColor;
  Color boxShadowColor;
  Color green;
  Color black;
  Color red;
  Color screenBg;
  Color screenDarkBg;
  Color trans;
  Color yellowIcon;
  Color bgBox;
  Color hintText;

  //borderColor: appTheme.white,
  Color white;
  Color borderColor;
  Color stroke;
  Color alertZone;
  Color online;
  Color success;
  Color dashColor;
  Color activeColor;
  Color onBoardBtnClr;
  Color onBoardDotClr;
  Color onBoardTxtClr;
  Color borderCLr;
  Color hintTextClr;
  Color dividerClr;
  Color supportText;
  Color cashOnDeliveryTextColor;
  Color foodWhiteColor;

  Color foodBottomColor;

  /// Default constructor
  AppTheme({
    required this.isDark,
    required this.primary,
    required this.darkText,
    required this.lightText,

    ///Appkart Main  Screen Color
    required this.appkartBottomColor,
    required this.appkartUnselectedBottomColor,
    required this.appkartHomeTitleColor,
    required this.appkartThemeColor1,
    required this.appkartThemeColor2,
    required this.appkartThemeColor3,
    required this.appkartThemeColor4,
    required this.appkartThemeColor5,
    required this.appkartThemeColor6,
    required this.appkartThemeColor7,
    required this.appkartThemeColor8,
    required this.appkartThemeColor9,
    required this.appkartThemeColor10,
    required this.appkartThemeColor11,
    required this.appkartThemeColor12,
    required this.appkartThemeColor13,
    required this.appkartThemeColor14,
    required this.appkartThemeColor15,
    required this.appkartTopAppBarColor,
    required this.appkartTopSubTitleColor,
    required this.appkartBtnColor,

    //food order
    required this.foodPrimaryColor,
    required this.foodDarkColor,
    required this.foodLightColor,
    required this.foodElementBgColor,
    required this.foodRatingColors,
    required this.foodShadowColors,
    required this.foodSettingColors,

    //Ecommerce app
    required this.ecommercePrimaryColor,
    required this.ecommerceDarkColor,
    required this.ecommerceLightColor,
    required this.ecommerceElementBgColor,
    required this.ecommerceBorderColor,
    required this.ecommerceTextColor,
    required this.ecommerceTitleColor,
    required this.ecommerceBottomUnselectedTextColor,
    required this.ecommerceAddressBackColor,
    required this.ecommerceBottomNavigationBarColor,
    required this.ecommerceOrderDetailsColor,
    required this.ecommerceDarKWhiteColor,
    required this.ecommerceCategoryColor,
    required this.ecommerceSeeAllColor,
    required this.ecommerceAddWishlistColor,

    //chatting theme
    required this.chattingPrimaryShadow1Color,
    required this.chattingPrimaryShadow2Color,
    required this.chattingSplashShadowColor,
    required this.chattingDarkColor,
    required this.chattingLightColor,
    required this.chattingElementBgColor,
    required this.chattingBorderColor,
    required this.chattingTextColor,
    required this.chattingTextFormFieldColor,
    required this.chattinngBackgroundColor,
    required this.chattinngDarkWhiteColor,

    //Grocery theme
    required this.groceryPrimaryColor,
    required this.groceryDarkColor,
    required this.groceryLightColor,
    required this.groceryElementBgColor,
    required this.groceryBorderColor,
    required this.groceryCartTextColor,
    required this.groceryProductDetailsTextColor,
    required this.groceryProductDetailsGreyTextColor,
    required this.groceryFaceBookTextColor,
    required this.groceryGrandTotalTextColor,
    required this.groceryDarkBackColor,
    required this.groceryProfileMenuColor,
    required this.groceryImageColor,

    //hotel Booking theme
    required this.hotelBookingPrimaryColor,
    required this.hotelBookingElementBgColor,
    required this.hotelBoxShadowColor,
    required this.hotelTitleColor,
    required this.hotelHomeTitleColor,
    required this.hotelHomeLightColor,
    required this.hotelDashColor,
    required this.hotelDetailsColor,
    required this.hotelWifiBgColor,
    required this.hotelCalenderBgColor,
    required this.hotelTextColor,
    required this.hotelRadioBtnColor,
    required this.hotelSortByColor,
    required this.hotelDarkModeColor,
    required this.hotelDarkColor,

    //Firtness theme
    required this.fitnessPrimaryColor,
    required this.fitnessDarkColor,
    required this.fitnessLightColor,
    required this.fitnessElementBgColor,
    required this.fitnessBackgroundColor,
    required this.fitnessBorderColor,
    required this.fitnessReportTextColor,
    required this.fitnessHomeTextColor,
    //Blog app
    required this.blogPrimaryColor,
    required this.blogElementBgColor,
    required this.blogSignInTextColor,
    required this.blogBorderColor,
    required this.blogNotificationTitleColor,
    required this.blogNotificationSubTitleColor,

    //Plant Theme
    required this.plantPrimaryColor,
    required this.plantElementBgColor,
    required this.plantDividerColor,
    required this.plantVerticalDividerColor,

    //Pet Theme
    required this.petPrimaryColor,
    required this.petElementBgColor,
    required this.petProfileBgColor,
    required this.petDarkColor,
    required this.petDarkElementBgColor,

    //Movie Theme
    required this.movieSplashTextColor,
    required this.movieSplashBlueColor,
    required this.movieShadow1BlueColor,
    required this.movieLoginBgColor,
    required this.movieWhiteColor,
    required this.movieBoxShadow1Color,
    required this.movieBoxShadow2Color,
    required this.movieProgressColor,
    required this.movieProfileLogoutColor,

    //salon theme
    required this.salonPrimaryColor,
    required this.salonElementBgColor,
    required this.salonDarkColor,

    //cab booking theme
    required this.cabBtnColor,
    required this.cabElementBgColor,
    required this.cabDividerColor,
    required this.cabBackgroundColor,

    //Learning Theme
    required this.learningPrimaryColor,
    required this.learningGreenColor,
    required this.learningBorderColor,
    required this.learningBgColor,
    required this.learningHomeTextGreenColor,
    required this.learningDividerColor,

    //Jewellery Theme
    required this.jewelleryPrimaryColor,
    required this.jewellerySecondPrimaryColor,
    required this.jewelleryCartBgColor,
    required this.jewelleryElementBgColor,
    required this.jewelleryDarkColor,

    //Furniture Theme
    required this.furniturePrimaryColor,
    required this.furnitureBgColor,
    required this.furnitureDarkColor,
    required this.elementBg,
    required this.ratingColor,
    required this.dashLineColor,
    required this.foodRatingColor,
    required this.boxShadowColor,
    required this.green,
    required this.black,
    required this.red,
    required this.screenBg,
    required this.trans,
    required this.screenDarkBg,
    required this.yellowIcon,
    required this.bgBox,
    required this.hintText,
    required this.white,
    required this.borderColor,
    required this.stroke,
    required this.alertZone,
    required this.online,
    required this.success,
    required this.dashColor,
    required this.activeColor,
    required this.onBoardBtnClr,
    required this.onBoardDotClr,
    required this.onBoardTxtClr,
    required this.hintTextClr,
    required this.borderCLr,
    required this.dividerClr,
    required this.supportText,
    required this.cashOnDeliveryTextColor,
    required this.foodWhiteColor,
    required this.foodBottomColor,
  });

  /// fromType factory constructor
  factory AppTheme.fromType(ThemeType t) {
    switch (t) {
      case ThemeType.light:
        return AppTheme(
          isDark: false,

          primary: const Color(0xffFFC72F),
          darkText: const Color(0xff2F3032),
          lightText: const Color(0xFF8D8F8D),
          elementBg: const Color(0xFFF5F5F5),

          //appkart Main Screen Cololor
          appkartBottomColor: const Color(0xff4F61FB),
          appkartUnselectedBottomColor: const Color(0xff8D8D8D),
          appkartHomeTitleColor: const Color(0xff3C3C3C),
          appkartThemeColor1: const Color(0xffFFC72F),
          appkartThemeColor2: const Color(0xff526866),
          appkartThemeColor3: const Color(0xff3E80FF),
          appkartThemeColor4: const Color(0xff41A7A7),
          appkartThemeColor5: const Color(0xff007AC4),
          appkartThemeColor6: const Color(0xff6CDFC3),
          appkartThemeColor7: const Color(0xffA5634D),
          appkartThemeColor8: const Color(0xff0A84FF),
          appkartThemeColor9: const Color(0xffFF9B5C),
          appkartThemeColor10: const Color(0xff439278),
          appkartThemeColor11: const Color(0xff064BB5),
          appkartThemeColor12: const Color(0xffE48900),
          appkartThemeColor13: const Color(0xff0E333C),
          appkartThemeColor14: const Color(0xff898970),
          appkartThemeColor15: const Color(0xff205DEE),
          appkartTopAppBarColor: const Color(0xff282828),
          appkartTopSubTitleColor: const Color(0xffC2C2C2),
          appkartBtnColor: const Color(0xffF4F4F4),

          //food order
          foodPrimaryColor: const Color(0xffFFC72F),
          foodWhiteColor: const Color(0xffFFFFFF),
          foodDarkColor: const Color(0xff2F3032),
          foodLightColor: const Color(0xFF8D8F8D),
          foodElementBgColor: const Color(0xFFF5F5F5),
          foodRatingColors: const Color(0xFFFFF9EC),
          foodShadowColors: const Color(0xFFD3D1D8),
          foodSettingColors: const Color(0xff2F3032),

          //Ecommerce app
          ecommercePrimaryColor: const Color(0xff526866),
          ecommerceDarkColor: const Color(0xff313131),
          ecommerceLightColor: const Color(0xFF8D8F8D),
          ecommerceElementBgColor: const Color(0xFFF3F3F3),
          ecommerceBorderColor: const Color(0xFFDDDDDD),
          ecommerceTextColor: const Color(0xFF777777),
          ecommerceTitleColor: const Color(0xFF222222),
          ecommerceBottomUnselectedTextColor: const Color(0xFFBCBCBC),
          ecommerceAddressBackColor: const Color(0xFFF6F6F6),
          ecommerceBottomNavigationBarColor: const Color(0xFF293332),
          ecommerceOrderDetailsColor: const Color(0xFFF6F6F6),
          ecommerceDarKWhiteColor: const Color(0xFFFFFFFF),
          ecommerceCategoryColor: const Color(0xFF526866),
          ecommerceSeeAllColor: const Color(0xFFFF4C3B),
          ecommerceAddWishlistColor: const Color(0xFFAFAFAF),
          //chatting theme
          chattingPrimaryShadow1Color: const Color(0xff5F95FF),
          chattingPrimaryShadow2Color: const Color(0xff226DFF),
          chattingSplashShadowColor: const Color(0xff2C2C2C),
          chattingDarkColor: const Color(0xff313131),
          chattingLightColor: const Color(0xFF8D8F8D),
          chattingElementBgColor: const Color(0xFFF3F3F3),
          chattingBorderColor: const Color(0xFF7F8384),
          chattingTextColor: const Color(0xFF989898),
          chattingTextFormFieldColor: const Color(0xFF888888),
          chattinngBackgroundColor: const Color(0xFF0E1F40),
          chattinngDarkWhiteColor: const Color(0xFFFFFFFF),

          //Grocery theme
          groceryPrimaryColor: const Color(0xff41A7A7),
          groceryDarkColor: const Color(0xff313131),
          groceryLightColor: const Color(0xFF8D8F8D),
          groceryElementBgColor: const Color(0xFFF3F3F3),
          groceryBorderColor: const Color(0xFFEBEBEB),
          groceryCartTextColor: const Color(0xFFFAFAFA),
          groceryProductDetailsTextColor: const Color(0xFF1B1B3E),
          groceryProductDetailsGreyTextColor: const Color(0xFF929592),
          groceryFaceBookTextColor: const Color(0xFF3E3E3E),
          groceryGrandTotalTextColor: const Color(0xFF414449),
          groceryDarkBackColor: const Color(0xFF102727),
          groceryProfileMenuColor: const Color(0xFF00162E),
          groceryImageColor: const Color(0xFFFF9C54),

          //hotel booking theme
          hotelBookingPrimaryColor: const Color(0xff007AC4),
          hotelBookingElementBgColor: const Color(0xffF2F2F2),
          hotelBoxShadowColor: const Color(0xff051E47),
          hotelTitleColor: const Color(0xff4A4A4A),
          hotelHomeTitleColor: const Color(0xff101010),
          hotelHomeLightColor: const Color(0xff939393),
          hotelDashColor: const Color(0xffD4D4D4),
          hotelDetailsColor: const Color(0xffA3A3A3),
          hotelWifiBgColor: const Color(0xffF8F8F8),
          hotelCalenderBgColor: const Color(0xffF2F2F2),
          hotelTextColor: const Color(0xff101010),
          hotelRadioBtnColor: const Color(0xff0A84FF),
          hotelSortByColor: const Color(0xffEEEEEE),
          hotelDarkModeColor: const Color(0xff212121),
          hotelDarkColor: const Color(0xff313131),

          //Fitness theme
          fitnessPrimaryColor: const Color(0xff6CDFC3),
          fitnessDarkColor: const Color(0xff313131),
          fitnessLightColor: const Color(0xFF8D8F8D),
          fitnessElementBgColor: const Color(0xFFF2F2F2),
          fitnessBackgroundColor: const Color(0xFF242424),
          fitnessBorderColor: const Color(0xFF4D4D4D),
          fitnessReportTextColor: const Color(0xFFA0A0A0),
          fitnessHomeTextColor: const Color(0xFFA4ACB9),

          //Blog theme
          blogPrimaryColor: const Color(0xffA5634D),
          blogElementBgColor: const Color(0xffF2F2F2),
          blogSignInTextColor: const Color(0xff6E7179),
          blogBorderColor: const Color(0xff313131),
          blogNotificationTitleColor: const Color(0xff222222),
          blogNotificationSubTitleColor: const Color(0xff858585),

          //Plant Theme
          plantPrimaryColor: const Color(0xff0D9769),
          plantElementBgColor: const Color(0xffF3F3F3),
          plantDividerColor: const Color(0xffEAEAEA),
          plantVerticalDividerColor: const Color(0xffE1E1E1),

          //Pet Theme
          petPrimaryColor: const Color(0xff064BB5),
          petElementBgColor: const Color(0xffF3F3F3),
          petProfileBgColor: const Color(0xffEEF2FA),
          petDarkColor: const Color(0xff0F1B2C),
          petDarkElementBgColor: const Color(0xff1C2E45),

          //Movie Theme
          movieSplashTextColor: const Color(0xff848485),
          movieSplashBlueColor: const Color(0xff205DEE),
          movieShadow1BlueColor: const Color(0xff6794FF),
          movieLoginBgColor: const Color(0xffD9D9D9),
          movieWhiteColor: const Color(0xffF8F8F8),
          movieBoxShadow1Color: const Color(0xff19A1BE),
          movieBoxShadow2Color: const Color(0xff7D4192),
          movieProgressColor: const Color(0xff3C3842),
          movieProfileLogoutColor: const Color(0xffFF5A5A),

          //salon theme
          salonPrimaryColor: const Color(0xff898970),
          salonElementBgColor: const Color(0xffF6F5F5),
          salonDarkColor: const Color(0xff262626),

          //Cab Booking Theme
          cabBtnColor: const Color(0xff0A84FF),
          cabElementBgColor: const Color(0xffF3F4F6),
          cabDividerColor: const Color(0xffE8E8E9),
          cabBackgroundColor: const Color(0xff2D2E2C),

          //Learning Theme
          learningPrimaryColor: const Color(0xffFF9B5C),
          learningGreenColor: const Color(0xff99BB4E),
          learningBorderColor: const Color(0xffECEDEE),
          learningBgColor: const Color(0xffF7F8F8),
          learningHomeTextGreenColor: const Color(0xff7FA134),
          learningDividerColor: const Color(0xffD1D1D1),

          //Jewellery ?Theme
          jewelleryPrimaryColor: const Color(0xff0E333C),
          jewellerySecondPrimaryColor: const Color(0xffC59671),
          jewelleryCartBgColor: const Color(0xffF4EbE4),
          jewelleryElementBgColor: const Color(0xff0E333C),
          jewelleryDarkColor: const Color(0xff092228),

          //Furniture Theme
          furniturePrimaryColor: const Color(0xffE48900),
          furnitureBgColor: const Color(0xffFCF3E5),
          furnitureDarkColor: const Color(0xff202020),

          red: Colors.red,
          boxShadowColor: Color(0xFFB7B7B7),
          ratingColor: Color(0xFFF8990A),
          cashOnDeliveryTextColor: Color(0xFFF9F9F9),
          black: Colors.black,
          dashLineColor: const Color(0xffD7D7D7),
          foodRatingColor: const Color(0xffFFF9EC),
          green: const Color(0xff089853),
          screenBg: const Color(0xffFFFFFF),
          screenDarkBg: const Color(0xff171C26),
          trans: Colors.transparent,
          yellowIcon: const Color(0xFFFFBA49),
          bgBox: const Color(0xFFF3F4F6),
          hintText: const Color(0xFFA2A4A8),
          white: const Color(0xffFFFFFF),
          borderColor: const Color(0xFFEFEFEF),
          stroke: const Color(0xFFE8E8E9),
          alertZone: const Color(0xFFFF4B4B),
          online: Colors.green,
          success: const Color(0xFF20B149),
          dashColor: const Color(0xFF96989B),
          activeColor: const Color(0xFF3F8FDA),
          onBoardBtnClr: Color(0xff199675),
          onBoardDotClr: Color(0xffE5E8EA),
          onBoardTxtClr: Color(0xff808B97),
          hintTextClr: Color(0xff797D83),
          borderCLr: const Color(0xffE9E9E9),
          supportText: const Color(0xff8f8f8f),
          dividerClr: const Color(0xffEEEEEE),
          foodBottomColor: Color(0xffFFFFFF),
        );

      case ThemeType.dark:
        return AppTheme(
            isDark: true,
            primary: const Color(0xffFFC72F),
            darkText: const Color(0xffFFFFFF),
            lightText: const Color(0xFF8D8F8D),
            elementBg: const Color(0xFFF5F5F5),

            //appkart Main Screen Cololor
            appkartBottomColor: const Color(0xff4F61FB),
            appkartUnselectedBottomColor: const Color(0xff8D8D8D),
            appkartHomeTitleColor: const Color(0xffFFFFFF),
            appkartThemeColor1: const Color(0xffFFC72F),
            appkartThemeColor2: const Color(0xff526866),
            appkartThemeColor3: const Color(0xff3E80FF),
            appkartThemeColor4: const Color(0xff41A7A7),
            appkartThemeColor5: const Color(0xff007AC4),
            appkartThemeColor6: const Color(0xff6CDFC3),
            appkartThemeColor7: const Color(0xffA5634D),
            appkartThemeColor8: const Color(0xff0A84FF),
            appkartThemeColor9: const Color(0xffFF9B5C),
            appkartThemeColor10: const Color(0xff439278),
            appkartThemeColor11: const Color(0xff064BB5),
            appkartThemeColor12: const Color(0xffE48900),
            appkartThemeColor13: const Color(0xff0E333C),
            appkartThemeColor14: const Color(0xff898970),
            appkartThemeColor15: const Color(0xff205DEE),
            appkartTopAppBarColor: const Color(0xff282828),
            appkartTopSubTitleColor: const Color(0xffC2C2C2),
            appkartBtnColor: const Color(0xffF4F4F4),

            //food order
            foodPrimaryColor: const Color(0xffFFC72F),
            foodDarkColor: const Color(0xffFFFFFF),
            foodLightColor: const Color(0xFF8D8F8D),
            foodElementBgColor: const Color(0xFF222325),
            foodBottomColor: Color(0xff222325),
            foodRatingColors: Color(0xff2F3032),
            foodShadowColors: const Color(0xFFD3D1D8),
            foodSettingColors: const Color(0xff2F3032),

            //Ecommerce app
            ecommercePrimaryColor: const Color(0xff526866),
            ecommerceDarkColor: const Color(0xffFFFFFF),
            ecommerceLightColor: const Color(0xFF8D8F8D),
            ecommerceElementBgColor: const Color(0xFF1D2625),
            ecommerceBorderColor: const Color(0xFFDDDDDD),
            ecommerceTextColor: const Color(0xFF777777),
            ecommerceTitleColor: const Color(0xFFFFFFFF),
            ecommerceBottomUnselectedTextColor: const Color(0xFFBCBCBC),
            ecommerceAddressBackColor: const Color(0xFFF6F6F6),
            ecommerceBottomNavigationBarColor: const Color(0xFF293332),
            ecommerceOrderDetailsColor: const Color(0xFF1D2625),
            ecommerceDarKWhiteColor: const Color(0xFF293332),
            ecommerceCategoryColor: const Color(0xFF526866),
            ecommerceSeeAllColor: const Color(0xFFFF4C3B),
            ecommerceAddWishlistColor: const Color(0xFFAFAFAF),
            //chatting theme
            chattingPrimaryShadow1Color: const Color(0xff5F95FF),
            chattingPrimaryShadow2Color: const Color(0xff226DFF),
            chattingSplashShadowColor: const Color(0xff2C2C2C),
            chattingDarkColor: const Color(0xffFFFFFF),
            chattingLightColor: const Color(0xFF8D8F8D),
            chattingElementBgColor: const Color(0xFFF3F3F3),
            chattingBorderColor: const Color(0xFF7F8384),
            chattingTextColor: const Color(0xFF989898),
            chattingTextFormFieldColor: const Color(0xFF888888),
            chattinngBackgroundColor: const Color(0xFF0E1F40),
            chattinngDarkWhiteColor: const Color(0xFF1C376B),
            //Grocery theme
            groceryPrimaryColor: const Color(0xff41A7A7),
            groceryDarkColor: const Color(0xff313131),
            groceryLightColor: const Color(0xFF8D8F8D),
            groceryElementBgColor: const Color(0xFF063838),
            groceryBorderColor: const Color(0xFFEBEBEB),
            groceryCartTextColor: const Color(0xFFFAFAFA),
            groceryProductDetailsTextColor: const Color(0xFF1B1B3E),
            groceryProductDetailsGreyTextColor: const Color(0xFF929592),
            groceryFaceBookTextColor: const Color(0xFF3E3E3E),
            groceryGrandTotalTextColor: const Color(0xFF414449),
            groceryDarkBackColor: const Color(0xFF102727),
            groceryProfileMenuColor: const Color(0xFF00162E),
            groceryImageColor: const Color(0xFFFF9C54),
            //hotel booking theme
            hotelBookingPrimaryColor: const Color(0xff007Ac4),
            hotelBookingElementBgColor: const Color(0xffF2F2F2),
            hotelBoxShadowColor: const Color(0xff051E47),
            hotelTitleColor: const Color(0xff4A4A4A),
            hotelHomeTitleColor: const Color(0xffFFFFFF),
            hotelHomeLightColor: const Color(0xff939393),
            hotelDashColor: const Color(0xffD4D4D4),
            hotelDetailsColor: const Color(0xffA3A3A3),
            hotelWifiBgColor: const Color(0xffF8F8F8),
            hotelCalenderBgColor: const Color(0xffF2F2F2),
            hotelTextColor: const Color(0xffFFFFFF),
            hotelRadioBtnColor: const Color(0xff0A84FF),
            hotelSortByColor: const Color(0xffEEEEEE),
            hotelDarkModeColor: const Color(0xff212121),
            hotelDarkColor: const Color(0xff313131),

            //Fitness theme
            fitnessPrimaryColor: const Color(0xff6CDFC3),
            fitnessDarkColor: const Color(0xff313131),
            fitnessLightColor: const Color(0xFF8D8F8D),
            fitnessElementBgColor: const Color(0xFFF2F2F2),
            fitnessBackgroundColor: const Color(0xFF242424),
            fitnessBorderColor: const Color(0xFF4D4D4D),
            fitnessReportTextColor: const Color(0xFFA0A0A0),
            fitnessHomeTextColor: const Color(0xFFA4ACB9),

            //Blog theme
            blogPrimaryColor: const Color(0xffA5634D),
            blogElementBgColor: const Color(0xffF2F2F2),
            blogSignInTextColor: const Color(0xff6E7179),
            blogBorderColor: const Color(0xff313131),
            blogNotificationTitleColor: const Color(0xff222222),
            blogNotificationSubTitleColor: const Color(0xff858585),

            //Plant Theme
            plantPrimaryColor: const Color(0xff0D9769),
            plantElementBgColor: const Color(0xffF3F3F3),
            plantDividerColor: const Color(0xffEAEAEA),
            plantVerticalDividerColor: const Color(0xffE1E1E1),

            //Pet Theme
            petPrimaryColor: const Color(0xff064BB5),
            petElementBgColor: const Color(0xff1C2E45),
            petProfileBgColor: const Color(0xffEEF2FA),
            petDarkColor: const Color(0xff0F1B2C),
            petDarkElementBgColor: const Color(0xff1C2E45),

            //Movie Theme
            movieSplashTextColor: const Color(0xff848485),
            movieSplashBlueColor: const Color(0xff205DEE),
            movieShadow1BlueColor: const Color(0xff6794FF),
            movieLoginBgColor: const Color(0xffD9D9D9),
            movieWhiteColor: const Color(0xffF8F8F8),
            movieBoxShadow1Color: const Color(0xff19A1BE),
            movieBoxShadow2Color: const Color(0xff7D4192),
            movieProgressColor: const Color(0xff3C3842),
            movieProfileLogoutColor: const Color(0xffFF5A5A),

            //salon theme
            salonPrimaryColor: const Color(0xff898970),
            salonElementBgColor: const Color(0xffF6F5F5),
            salonDarkColor: const Color(0xff262626),

            //Cab Booking Theme
            cabBtnColor: const Color(0xff0A84FF),
            cabElementBgColor: const Color(0xff212220),
            cabDividerColor: const Color(0xffE8E8E9),
            cabBackgroundColor: const Color(0xff2D2E2C),

            //Learning Theme
            learningPrimaryColor: const Color(0xffFF9B5C),
            learningGreenColor: const Color(0xff99BB4E),
            learningBorderColor: const Color(0xffECEDEE),
            learningBgColor: const Color(0xffF7F8F9),
            learningHomeTextGreenColor: const Color(0xff7FA134),
            learningDividerColor: const Color(0xffD1D1D1),

            //Jewellery ?Theme
            jewelleryPrimaryColor: const Color(0xff0E333C),
            jewellerySecondPrimaryColor: const Color(0xffC59671),
            jewelleryCartBgColor: const Color(0xffF4EbE4),
            jewelleryElementBgColor: const Color(0xff0E333C),
            jewelleryDarkColor: const Color(0xff092228),

            //Furniture Theme
            furniturePrimaryColor: const Color(0xffE48900),
            furnitureBgColor: const Color(0xffFCF3E5),
            furnitureDarkColor: const Color(0xff202020),
            screenBg: const Color(0xFF17161B),
            red: Colors.red,
            cashOnDeliveryTextColor: Color(0xFFF9F9F9),
            ratingColor: Color(0xFFF8990A),
            dashLineColor: const Color(0xffD7D7D7),
            foodRatingColor: const Color(0xffFFF9EC),
            green: const Color(0xff089853),
            boxShadowColor: Color(0xFFB7B7B7),
            black: Colors.black,
            screenDarkBg: const Color(0xff171C26),
            trans: Colors.transparent,
            yellowIcon: const Color(0xFFFFBA49),
            bgBox: const Color(0xFFF3F4F6),
            hintText: const Color(0xFFA2A4A8),
            white: const Color(0xffFFFFFF),
            borderColor: const Color(0xFFEFEFEF),
            stroke: const Color(0xFFE8E8E9),
            online: Colors.green,
            alertZone: const Color(0xFFFF4B4B),
            success: const Color(0xFF20B149),
            dashColor: const Color(0xFF96989B),
            activeColor: const Color(0xFF3F8FDA),
            onBoardBtnClr: Color(0xff199675),
            onBoardDotClr: Color(0xffE5E8EA),
            onBoardTxtClr: Color(0xff808B97),
            hintTextClr: Color(0xff797D83),
            borderCLr: const Color(0xffE9E9E9),
            supportText: const Color(0xff8f8f8f),
            dividerClr: const Color(0xffEEEEEE),
            foodWhiteColor: const Color(0xff2F3032));
    }
  }

  ThemeData get themeData {
    var t = ThemeData.from(
        textTheme: (isDark ? ThemeData.dark() : ThemeData.light()).textTheme,
        useMaterial3: true,
        colorScheme: ColorScheme(
            brightness: isDark ? Brightness.dark : Brightness.light,
            primary: primary,
            secondary: primary,
            surface: screenBg,
            onSurface: screenBg,
            onError: Colors.red,
            onPrimary: primary,
            tertiary: screenBg,
            onInverseSurface: screenBg,
            tertiaryContainer: screenBg,
            surfaceTint: screenBg,
            surfaceContainerHighest: screenBg,
            onSecondary: primary,
            error: Colors.red));
    return t.copyWith(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      textSelectionTheme: TextSelectionThemeData(
          selectionHandleColor: Colors.transparent, cursorColor: primary),
      buttonTheme: ButtonThemeData(buttonColor: primary),
      highlightColor: primary,
    );
  }
}
