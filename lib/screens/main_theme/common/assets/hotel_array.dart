import 'package:food_order/screens/main_theme/common/assets/index.dart';

import '/../../config.dart';

class HotelArray {
  final List<Map<String, dynamic>> socialLogoWithNameList = [
    {
      "imageName": hotelImageAssets.fbFillLogo,
      "socialName": hotelFont.facebook,
    },
    {"imageName": eImageAssets.googleLogo, "socialName": hotelFont.google},
    {"imageName": eImageAssets.appleLogo, "socialName": hotelFont.apple},
  ];

  final List<Map<String, dynamic>> hotelBottomNavItems = [
    {
      'title': appFonts.homeTxt,
      'image': hotelImageAssets.hotelHomeIcon,
      'index': 0,
    },
    {
      'title': hotelFont.bookings,
      'image': hotelImageAssets.hotelBookIcon,
      'index': 1,
    },
    {
      'title': hotelFont.wishlist,
      'image': hotelImageAssets.hotelWishlistIcon,
      'index': 2,
    },
    {
      'title': appFonts.profileTxt,
      'image': hotelImageAssets.hotelProfileIcon,
      'index': 3,
    },
  ];

  final List<Map<String, dynamic>> hotelRecommendedItemsList = [
    {
      "imageName": hotelImageAssets.moonStoneLoft,
      "title": hotelFont.theMoonstoneLoft,
      "subtitle": hotelFont.address1,
      "rating": hotelFont.rating1,
      "totalRating": hotelFont.totalRatings,
      "price": hotelFont.price,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.rosewoodRetreat,
      "title": hotelFont.theRosewoodRetreat,
      "subtitle": hotelFont.address2,
      "rating": hotelFont.rating2,
      "totalRating": hotelFont.totalRatings,
      "price": hotelFont.price,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.horizoneSuite,
      "title": hotelFont.theHorizonSuite,
      "subtitle": hotelFont.address3,
      "rating": hotelFont.rating1,
      "totalRating": hotelFont.totalRatings,
      "price": hotelFont.price,
      "type": hotelFont.night,
    },
  ];

  final List<Map<String, dynamic>> hotelBookingList = [
    {
      "imageName": hotelImageAssets.booking1,
      "title": hotelFont.hotelBooking1,
      "subtitle": hotelFont.hotelBookingDetailsSub,
      "rating": hotelFont.rating1,
      "totalRating": hotelFont.totalRatings,
      "price": hotelFont.price,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.booking2,
      "title": hotelFont.hotelBooking2,
      "subtitle": hotelFont.hotelBookingDetailsSub,
      "rating": hotelFont.rating2,
      "totalRating": hotelFont.totalRatings,
      "price": hotelFont.price,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.booking3,
      "title": hotelFont.hotelBooking3,
      "subtitle": hotelFont.hotelBookingDetailsSub,
      "rating": hotelFont.rating1,
      "totalRating": hotelFont.totalRatings,
      "price": hotelFont.price,
      "type": hotelFont.night,
    },
  ];

  final List<Map<String, dynamic>> hotelTopDestinationList = [
    {
      "imageName": hotelImageAssets.velvetOrchid,
      "title": hotelFont.theVelvetOrchidInn,
      "subtitle": hotelFont.address4,
      "rating": hotelFont.rating1,
      "price": hotelFont.price1,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.crystalWaterResort,
      "title": hotelFont.crystalWaterResort,
      "subtitle": hotelFont.address4,
      "rating": hotelFont.rating1,
      "price": hotelFont.price1,
      "type": hotelFont.night,
    },
  ];

  final List<Map<String, dynamic>> hotelTopDestinationAllList = [
    {
      "imageName": hotelImageAssets.category1,
      "title": hotelFont.theSleepSuite,
      "subtitle": hotelFont.addressSleepSuite,
      "rating": hotelFont.ratingSleepSuite,
      "price": hotelFont.priceSleepSuite,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.category2,
      "title": hotelFont.sereneSpaces,
      "subtitle": hotelFont.addressSereneSpaces,
      "rating": hotelFont.ratingSereneSpaces,
      "price": hotelFont.priceSereneSpaces,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.category3,
      "title": hotelFont.qualityQuarters,
      "subtitle": hotelFont.addressQualityQuarters,
      "rating": hotelFont.ratingQualityQuarters,
      "price": hotelFont.priceQualityQuarters,
      "type": hotelFont.night,
    },
    {
      "imageName": hotelImageAssets.category4,
      "title": hotelFont.comfortKeepers,
      "subtitle": hotelFont.addressComfortKeepers,
      "rating": hotelFont.ratingComfortKeepers,
      "price": hotelFont.priceComfortKeepers,
      "type": hotelFont.night,
    },
  ];
  List<Map<String, dynamic>>? stayTypeList = [
    {"imageName": hotelImageAssets.hotelIcon, "stayType": appFonts.hotel},
    {
      "imageName": hotelImageAssets.homeStayIcon,
      "stayType": hotelFont.homeStay,
    },
    {"imageName": hotelImageAssets.apartIcon, "stayType": hotelFont.apart},
    {
      "imageName": hotelImageAssets.rentHouseIcon,
      "stayType": hotelFont.rentHouse,
    },
  ];

  List<Map<String, dynamic>>? locationTypeList = [
    {"locationName": hotelFont.transport},
    {"locationName": hotelFont.attraction},
    {"locationName": hotelFont.food},
  ];

  final List<Map<String, dynamic>> sortList = [
    {"imageName": hotelSvgAssets.thumb, "titleName": hotelFont.popularity},
    {
      "imageName": hotelSvgAssets.lowPrice,
      "titleName": hotelFont.priceLowToHigh,
    },
    {
      "imageName": hotelSvgAssets.highPrice,
      "titleName": hotelFont.priceHighToLow,
    },
    {
      "imageName": hotelSvgAssets.star,
      "titleName": hotelFont.userRatingsHighest,
    },
  ];
  List<Map<String, dynamic>>? categoryFilterTypesList = [
    {"locationName": hotelFont.sort, "imageName": hotelSvgAssets.sort},
    {"locationName": hotelFont.filter, "imageName": hotelSvgAssets.filterType},
    {"locationName": hotelFont.map, "imageName": hotelSvgAssets.map},
  ];
  List<Map<String, dynamic>>? imageUrls = [
    {"imageName": hotelImageAssets.guestPhoto1},
    {"imageName": hotelImageAssets.guestPhoto2},
    {"imageName": hotelImageAssets.guestPhoto3},
    {"imageName": hotelImageAssets.guestPhoto4},
  ];
  final List<Map<String, dynamic>> facilityList = [
    {"titleName": hotelFont.wifi},
    {"titleName": hotelFont.swimmingPool},
    {"titleName": hotelFont.breakFastAvailable},
  ];

  List<dynamic> imageUrlsData = [
    hotelImageAssets.guestPhoto1,
    hotelImageAssets.guestPhoto2,
    hotelImageAssets.guestPhoto3,
    hotelImageAssets.guestPhoto4,
  ];
  List<dynamic> hotelFeatureType = [
    hotelFont.freeCancellation,
    hotelFont.breakfastIncluded,
    hotelFont.bookWithPayment,
  ];
  List<Map<String, dynamic>>? amenitiesList = [
    {"imageName": hotelSvgAssets.wifiIcon, "title": hotelFont.wifi},
    {"imageName": hotelSvgAssets.gymIcon, "title": hotelFont.gym},
    {"imageName": hotelSvgAssets.restroIcon, "title": hotelFont.restro},
    {"imageName": hotelSvgAssets.spaIcon, "title": hotelFont.spa},
    {"imageName": hotelSvgAssets.parkingIcon, "title": hotelFont.parking},
    {"imageName": hotelSvgAssets.parkingIcon, "title": hotelFont.more},
    {"imageName": hotelSvgAssets.spaIcon, "title": "Bar"},
    {"imageName": hotelSvgAssets.spaIcon, "title": "Restaurant"},
  ];

  List<Map<String, dynamic>>? chooseRoomFecilityList = [
    {"imageName": hotelImageAssets.houseIcon, "title": hotelFont.sqFt},
    {"imageName": hotelImageAssets.lakeViewIcon, "title": hotelFont.lakeView},
    {"imageName": hotelImageAssets.bedIcon, "title": hotelFont.bed},
  ];

  List<Map<String, dynamic>>? detailsRoomFecilityList = [
    {"title": hotelFont.breakfastIncluded},
    {"title": hotelFont.beforeFreeCancellation},
  ];
  // List<Map<String, dynamic>>? imageIconsList = [
  //   {"imageName": chattingImageAssets.callIcon},
  //   {"imageName": groceryImageAssets.sms},
  // ];
  List<Map<String, dynamic>>? importRuleAndInformationList = [
    {"title": hotelFont.officeIdPanCard},
    {"title": hotelFont.propertyStaff},
    {"title": hotelFont.guestFromContainmentZone},
    {"title": hotelFont.passportAadharDrivingLicense},
  ];
  List<Map<String, dynamic>> totalAmountList = [
    {"titleLeft": hotelFont.basePrice, "titleRight": hotelFont.tPrice1},
    {"titleLeft": hotelFont.totalDiscount, "titleRight": hotelFont.tPrice2},
    {"titleLeft": hotelFont.taxesServiceFees, "titleRight": hotelFont.tPrice3},
  ];

  List<Map<String, dynamic>> invoiceList(context) => [
    {
      "titleLeft": hotelFont.checkIns,
      "titleRight": hotelFont.checkOuts,
      "leftStyle": AppCss.mulishMedium14.textColor(
        appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.white,
      ),
      "rightStyle": AppCss.mulishMedium14.textColor(
        appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.white,
      ),
    },
    {
      "titleLeft": hotelFont.mon22July,
      "titleRight": hotelFont.mon23July,
      "leftStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
      "rightStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
    },
    {
      "titleLeft": hotelFont.checkInTime,
      "titleRight": hotelFont.checkOutTime,
      "leftStyle": AppCss.mulishMedium14.textColor(
        appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.white,
      ),
      "rightStyle": AppCss.mulishMedium14.textColor(
        appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.white,
      ),
    },
    {
      "titleLeft": hotelFont.am9ToPm10,
      "titleRight": hotelFont.am11ToPm12,
      "leftStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
      "rightStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
    },
    {
      "titleLeft": hotelFont.address,
      "titleRight": hotelFont.paymentMode,
      "leftStyle": AppCss.mulishMedium14.textColor(
        appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.white,
      ),
      "rightStyle": AppCss.mulishMedium14.textColor(
        appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.white,
      ),
    },
    {
      "titleLeft": hotelFont.sulphur,
      "titleRight": hotelFont.americanCredit,
      "leftStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
      "rightStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
    },
    {
      "titleLeft": hotelFont.usaKansas,
      "titleRight": hotelFont.endWith,
      "leftStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
      "rightStyle": AppCss.mulishRegular14.textColor(appTheme.lightText),
    },
  ];
  List<String> radioOptions = [hotelFont.mySelf, hotelFont.someoneDifferent];

  // List profileMenuLists(context) => [
  //       {
  //         "menuImage": groceryImageAssets.profile,
  //         "menuName": hotelFont.personalDetails,
  //         "menuRoute": null
  //       },
  //       {
  //         "menuImage": hotelImageAssets.bookingHistroy,
  //         "menuName": hotelFont.bookingHistory,
  //         "menuRoute": routeName.hotelBookingScreen
  //       },
  //       {
  //         "menuImage": eImageAssets.notificationBing,
  //         "menuName": appFonts.notification,
  //         "menuRoute": routeName.notificationScreenOnly
  //       },
  //       {
  //         "menuImage": eImageAssets.heartDrawer,
  //         "menuName": hotelFont.wishlist,
  //         "menuRoute": routeName.hotelWishlistScreen
  //       },
  //       {
  //         "menuImage": groceryImageAssets.paymentsIcon,
  //         "menuName": appFonts.payment,
  //         "menuRoute": routeName.hotelPaymentScreen
  //       },
  //       {
  //         "menuImage": hotelImageAssets.setting,
  //         "menuName": appFonts.setting,
  //         "menuRoute": routeName.otherSettingScreen,
  //         "menuArguments": {
  //           "radioColor": appTheme.hotelBookingPrimaryColor,
  //           "darkModeBackgroundColor": appTheme.hotelDarkColor,
  //           "fillCardColor": appColor(context).appTheme.hotelDarkColor
  //         }
  //       },
  //     ];

  List<Map<String, dynamic>> additionalChoicesList = [
    {
      "freeCancellation": hotelFont.dollerPrice4,
      "icons": [
        {"imageName": hotelImageAssets.houseIcon, "title": hotelFont.sqFt},
        {
          "imageName": hotelImageAssets.lakeViewIcon,
          "title": hotelFont.lakeView,
        },
        {"imageName": hotelImageAssets.bedIcon, "title": hotelFont.bed},
      ],
      "options": [
        {
          "titleLeft": hotelFont.specialyBookWithPayment,
          "titleRight": hotelFont.dollerPrice,
          "styleRight": AppCss.mulishMedium12
              .textColor(appTheme.lightText)
              .textDecoration(
                TextDecoration.lineThrough,
                color: appTheme.lightText,
              ),
        },
        {
          "titleLeft": hotelFont.freeBreakFast,
          "titleRight": hotelFont.dollerPrice1,
          "styleRight": AppCss.mulishBold12.textColor(
            appTheme.hotelBookingPrimaryColor,
          ),
        },
      ],
    },
    {
      "freeCancellation": hotelFont.dollerPrice5,
      "icons": [
        {"imageName": hotelImageAssets.houseIcon, "title": hotelFont.sqFt1},
        {
          "imageName": hotelImageAssets.lakeViewIcon,
          "title": hotelFont.lakeView,
        },
        {"imageName": hotelImageAssets.bedIcon, "title": hotelFont.bed},
      ],
      "options": [
        {
          "titleLeft": hotelFont.specialyBookWithPayment,
          "titleRight": hotelFont.dollerPrice2,
          "styleRight": AppCss.mulishRegular14
              .textColor(appTheme.lightText)
              .textDecoration(
                TextDecoration.lineThrough,
                color: appTheme.lightText,
              ),
        },
        {
          "titleLeft": hotelFont.freeBreakFast,
          "titleRight": hotelFont.dollerPrice3,
          "styleRight": AppCss.mulishBold14.textColor(
            appTheme.hotelBookingPrimaryColor,
          ),
        },
      ],
    },
  ];
  List<Map<String, String>> hotelPaymentList = [
    {
      "imageName": hotelImageAssets.mastercard,
      "title": hotelFont.masterCars,
      "subTitle": hotelFont.expiryMonthYear,
    },
    {
      "imageName": hotelImageAssets.visaIcons,
      "title": hotelFont.visaCard,
      "subTitle": hotelFont.expiryMonthYear,
    },
    {
      "imageName": hotelImageAssets.googlePay,
      "title": hotelFont.googlePay,
      "subTitle": hotelFont.upiId,
    },
    {
      "imageName": hotelImageAssets.applePay,
      "title": hotelFont.applePay,
      "subTitle": hotelFont.upiId,
    },
  ];
}
