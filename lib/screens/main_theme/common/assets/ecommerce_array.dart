// import 'package:food_order/screens/main_theme/common/assets/image_assets%20copy.dart';
// import 'package:food_order/screens/main_theme/common/assets/image_assets.dart';
import 'package:food_order/screens/main_theme/index.dart';

import '/../../config.dart';

class EcommerceAppArray {
  List<Map<String, dynamic>>? signInLoginWithList = [
    {"imageName": eImageAssets.googleLogo},
    {"imageName": eImageAssets.fbLogo},
    {"imageName": eImageAssets.appleLogo},
  ];

  final List<Map<String, dynamic>> bottomNavItems = [
    {
      'title': appFonts.homeTxt,
      // 'fillImage': ECommerceImageAssets.eHomeFillIcon,
      // 'image': ECommerceImageAssets.eHomeIcon,
      'index': 0,
    },
    {
      'title': appFonts.searchTxtData,
      // 'fillImage': ECommerceImageAssets.eSearchFillIcon,
      // 'image': ECommerceImageAssets.eSearchIcon,
      'index': 1,
    },
    {
      'title': appFonts.shopTxt,
      // 'fillImage': ECommerceImageAssets.eShopFillIcon,
      // 'image': ECommerceImageAssets.eShopIcon,
      'index': 2,
    },
    {
      'title': appFonts.profileTxt,
      // 'fillImage': ECommerceImageAssets.eProfileFillIcon,
      // 'image': ECommerceImageAssets.eProfileIcon,
      'index': 3,
    },
  ];

  List<Map<String, dynamic>>? bigDealList = [
    // {"imageName": eCommerceImageAssets.asgardiaBigDeal},
    // {"imageName": eCommerceImageAssets.kanbaBigDeal},
    // {"imageName": eCommerceImageAssets.earthBigDeal},
  ];
  List<Map<String, dynamic>>? offerCornerList = [
    {"offerName": eThemeFont.uNDER50},
    {"offerName": eThemeFont.flat20OFF},
    {"offerName": eThemeFont.buy1get},
    {"offerName": eThemeFont.uPTO50OFF},
  ];
  List<Map<String, dynamic>>? categoryList = [
    {
      "categoryName": eThemeFont.women,
      "subTitle": eThemeFont.tShirtsTopsBottoms,
      // "imageName": eCommerceImageAssets.women,
    },
    {
      "categoryName": eThemeFont.men,
      "subTitle": eThemeFont.jacketsJeansDenims,
      // "imageName": eCommerceImageAssets.men,
    },
    {
      "categoryName": eThemeFont.kids,
      "subTitle": eThemeFont.clothingToysBooks,
      // "imageName": eCommerceImageAssets.kids,
    },
    {
      "categoryName": eThemeFont.beauty,
      "subTitle": eThemeFont.skincareHaircareMakeup,
      // "imageName": eCommerceImageAssets.beauty,
    },
    {
      "categoryName": eThemeFont.footwear,
      "subTitle": eThemeFont.shoesSandleActivewear,
      // "imageName": eCommerceImageAssets.footwear,
    },
    {
      "categoryName": eThemeFont.jewellery,
      "subTitle": eThemeFont.necklaceChainsEarrings,
      // "imageName": eCommerceImageAssets.jewellery,
    },
  ];

  List<Map<String, dynamic>>? categoryLists = [
    {
      "categoryName": eThemeFont.women,
      "subTitle": eThemeFont.tShirtsTopsBottoms,
      // "imageName": eCommerceImageAssets.homeWomen,
    },
    {
      "categoryName": eThemeFont.men,
      "subTitle": eThemeFont.jacketsJeansDenims,
      // "imageName": eCommerceImageAssets.homeMen,
    },
    {
      "categoryName": eThemeFont.kids,
      "subTitle": eThemeFont.clothingToysBooks,
      // "imageName": eCommerceImageAssets.homeKids,
    },
    {
      "categoryName": eThemeFont.beauty,
      "subTitle": eThemeFont.skincareHaircareMakeup,
      // "imageName": eCommerceImageAssets.homeBeauty,
    },
    {
      "categoryName": eThemeFont.footwear,
      "subTitle": eThemeFont.shoesSandleActivewear,
      // "imageName": eCommerceImageAssets.homeFootwear,
    },
  ];

  List<Map<String, dynamic>>? theKidsCornerList = [
    {
      // "imageName": eCommerceImageAssets.denimJecketHome,
      "titleName": eThemeFont.blueDenimJacket,
      "rating": eThemeFont.rating47,
      "firstPrice": eThemeFont.price32,
      "secondPrice": eThemeFont.price35,
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.appkartStyle,
      ],
    },
    {
      // "imageName": eCommerceImageAssets.kidsConerHome,
      "titleName": eThemeFont.extraLooseCheckedShirt,
      "rating": eThemeFont.rating49,
      "firstPrice": eThemeFont.price43,
      "secondPrice": eThemeFont.price45,
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.festivalOffer,
      ],
    },
  ];

  List<Map<String, dynamic>>? findYourStyleList = [
    {"styleName": eThemeFont.trendingNow},
    {"styleName": eThemeFont.topPicks},
    {"styleName": eThemeFont.featuredProducts},
  ];

  List<Map<String, dynamic>> ecommerceDrawerItems(context) => [
    {
      // "iconPath": eCommerceImageAssets.eorder,
      "title": appFonts.orders,
      "subTitle": eThemeFont.ongoingOrder,
      // "route": routeName.ecommerceOrderDetailsScreen,
    },
    {
      "iconPath": eImageAssets.heartDrawer,
      "title": eThemeFont.yourWishlist,
      "subTitle": eThemeFont.yourSaveProducts,
      // "route": routeName.ecommerceWishlistScreen,
    },
    {
      "iconPath": eImageAssets.payment,
      "title": appFonts.payment,
      "subTitle": eThemeFont.savedCardsWallets,
      // "route": routeName.ecommercePaymentScreen,
    },
    {
      "iconPath": eImageAssets.locationDrawer,
      "title": eThemeFont.savedAddress,
      "subTitle": eThemeFont.homeOffice,
      // "route": routeName.ecommerceMyAddressScreen,
    },
    {
      // "iconPath": eCommerceImageAssets.language,
      "title": appFonts.language,
      "subTitle": eThemeFont.selectYourLanguage,
      "route": routeName.languageScreen,
      "menuArguments": {
        "radioColor": appTheme.ecommercePrimaryColor,
        "darkModeBackgroundColor": appTheme.ecommerceBottomNavigationBarColor,
        "fillCardColor": appColor(
          context,
        ).appTheme.ecommerceBottomNavigationBarColor,
      },
    },
    {
      "iconPath": eImageAssets.notificationDrawer,
      "title": appFonts.notification,
      "subTitle": eThemeFont.offersOrderTracking,
      "route": routeName.notificationScreenOnly,
    },
    {
      "iconPath": eImageAssets.settingDrawer,
      "title": eThemeFont.settings,
      "subTitle": eThemeFont.appSettingsDarkMode,
      "route": routeName.otherSettingScreen,
      "menuArguments": {
        "radioColor": appTheme.ecommercePrimaryColor,
        "darkModeBackgroundColor": appTheme.ecommerceBottomNavigationBarColor,
        "fillCardColor": appColor(
          context,
        ).appTheme.ecommerceBottomNavigationBarColor,
      },
    },
  ];

  List<Map<String, dynamic>>? findStyleSubCategoryList = [
    {
      // "imageName": eCommerceImageAssets.doubleLayerDress,
      "titleName": eThemeFont.doubleLayerDress,
      "rating": eThemeFont.rating47,
      "firstPrice": eThemeFont.price32,
      "secondPrice": eThemeFont.price35,
      "offPrice": eThemeFont.off20,
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.appkartStyle,
      ],
    },
    {
      // "imageName": eCommerceImageAssets.pocketPlacketTshirt,
      "titleName": eThemeFont.pocketPlacketTshirt,
      "rating": eThemeFont.rating25,
      "firstPrice": eThemeFont.price43,
      "secondPrice": eThemeFont.price45,
      "offPrice": "",
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.festivalOffer,
      ],
    },
    {
      // "imageName": eCommerceImageAssets.womenWhiteTshirt,
      "titleName": eThemeFont.menWhiteTshirt,
      "rating": eThemeFont.rating37,
      "firstPrice": eThemeFont.price43,
      "secondPrice": eThemeFont.price45,
      "offPrice": eThemeFont.eoff30,
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.festivalOffer,
      ],
    },
    {
      // "imageName": eCommerceImageAssets.brownHalfLayerDress,
      "titleName": eThemeFont.brownHalfLayerDress,
      "rating": eThemeFont.rating46,
      "firstPrice": eThemeFont.price43,
      "secondPrice": eThemeFont.price45,
      "offPrice": "",
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.festivalOffer,
      ],
    },
    {
      // "imageName": eCommerceImageAssets.blackDenimJacketGirl,
      "titleName": eThemeFont.blackDenimJacket,
      "rating": eThemeFont.rating47,
      "firstPrice": eThemeFont.price43,
      "secondPrice": eThemeFont.price45,
      "offPrice": "",
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.festivalOffer,
      ],
    },
    {
      // "imageName": eCommerceImageAssets.blueDeminJacketGirl,
      "titleName": eThemeFont.blueDenimJacket,
      "rating": eThemeFont.rating49,
      "firstPrice": eThemeFont.price43,
      "secondPrice": eThemeFont.price45,
      "offPrice": eThemeFont.off20,
      "categoriesArrayList": [
        eThemeFont.styleUnleashed,
        eThemeFont.festivalOffer,
      ],
    },
  ];

  List<Map<String, String>> myAddressList = [
    {
      "imageName": eImageAssets.homeIcon,
      "parementAddress": appFonts.homeTxt,
      "title": eThemeFont.cameronWilliamson,
      "address": eThemeFont.add1,
      "country": eThemeFont.country1,
      "zipCode": eThemeFont.phno1,
    },
    {
      "imageName": eImageAssets.work,
      "parementAddress": eThemeFont.office,
      "title": eThemeFont.savannahNguyen,
      "address": eThemeFont.add2,
      "country": eThemeFont.country2,
      "zipCode": eThemeFont.phno2,
    },
    {
      "imageName": eImageAssets.work,
      "parementAddress": eThemeFont.other,
      "title": eThemeFont.leslieAlexander,
      "address": eThemeFont.add3,
      "country": eThemeFont.country3,
      "zipCode": eThemeFont.phno3,
    },
  ];

  List<Map<String, String>> paymentList = [
    {
      "imageName": eImageAssets.visaPayIcon,
      "title": eThemeFont.paymentNo,
      "subTitle": eThemeFont.expiryMonthYear,
    },
    {
      "imageName": eImageAssets.masterCardPayIcon,
      "title": eThemeFont.paymentNo,
      "subTitle": eThemeFont.expiryMonthYear,
    },
    {
      "imageName": eImageAssets.masterCardPayIcon,
      "title": eThemeFont.paymentNo,
      "subTitle": eThemeFont.expiryMonthYear,
    },
  ];
  List<Map<String, dynamic>>? searchListData = [
    {"searchName": eThemeFont.partyWearJumpsuit},
    {"searchName": eThemeFont.pinkHoodieTShirt},
    {"searchName": eThemeFont.blueDenimJacket},
    {"searchName": eThemeFont.capsule},
    {"searchName": eThemeFont.streetWear},
    {"searchName": eThemeFont.boldPrint},
    {"searchName": eThemeFont.luxuryHandbag},
  ];

  List<Map<String, dynamic>>? selectSizeList(context) => [
    {
      "size": eThemeFont.sSize,
      "textColor": appColor(context).appTheme.ecommerceDarkColor,
      "isUnderline": false,
    },
    {
      "size": eThemeFont.mSize,
      "textColor": appColor(context).appTheme.ecommerceDarkColor,
      "isUnderline": false,
    },
    {
      "size": eThemeFont.lSize,
      "textColor": appColor(context).appTheme.ecommerceDarkColor,
      "isUnderline": false,
    },
    {
      "size": eThemeFont.xlSize,
      "textColor": appColor(context).appTheme.ecommerceBorderColor,
      "isUnderline": true,
    },
  ];
  List<Map<String, dynamic>>? selectColorList = [
    {"colorName": Color.fromRGBO(188, 188, 188, 1)},
    {"colorName": Color.fromRGBO(199, 164, 145, 1)},
    {"colorName": Color.fromRGBO(177, 200, 221, 1)},
  ];

  List<Map<String, dynamic>>? customerReviewList = [
    // {
    //   "imageName": eCommerceImageAssets.markJacobPerson,
    //   "name": eThemeFont.name1,
    //   "dates": eThemeFont.date1,
    //   "review": eThemeFont.review1,
    //   "size": eThemeFont.sSize,
    // },
    {
      "imageName": eImageAssets.peopleImage,
      "name": eThemeFont.name2,
      "dates": eThemeFont.date2,
      "review": eThemeFont.review2,
      "size": eThemeFont.xlSize,
    },
  ];

  // static List<String> sampleImages = [
  //   eCommerceImageAssets.eSlider1,
  //   eCommerceImageAssets.eSlider2,
  //   eCommerceImageAssets.eSlider3,
  // ];

  List<Map<String, dynamic>> otherDetailsList = [
    {
      "titleLeft": eThemeFont.bagTotal,
      "titleRight": "\$220.00",
      "styleRight": AppCss.latoRegular14.textColor(
        appTheme.ecommerceLightColor,
      ),
    },
    {
      "titleLeft": eThemeFont.bagSaving,
      "titleRight": "-\$20.00",
      "styleRight": AppCss.latoRegular14.textColor(appTheme.green),
    },
    {
      "titleLeft": eThemeFont.couponDiscount,
      "titleRight": appFonts.applyCoupon,
      "styleRight": AppCss.latoRegular12.textColor(appTheme.red),
    },
    {
      "titleLeft": eThemeFont.delivery,
      "titleRight": "\$48.00",
      "styleRight": AppCss.latoRegular14.textColor(
        appTheme.ecommerceLightColor,
      ),
    },
  ];

  List<Map<String, dynamic>> orderDetailsList(bool? isPlantTheme, context) => [
    {
      "titleLeft": eThemeFont.ecommerceBasePrice,
      "titleRight": "\$25.00",
      "styleLeft": isPlantTheme == true
          ? AppCss.nunitoRegular15.textColor(appTheme.ecommerceLightColor)
          : AppCss.montserratRegular15.textColor(appTheme.ecommerceLightColor),
      "styleRight": isPlantTheme == true
          ? AppCss.nunitoMedium15.textColor(
              appColor(context).appTheme.ecommerceDarkColor,
            )
          : AppCss.montserratSemiBold15.textColor(
              appColor(context).appTheme.ecommerceDarkColor,
            ),
    },
    {
      "titleLeft": eThemeFont.ecommerceTotalDiscount,
      "titleRight": "-\$5.00",
      "styleLeft": isPlantTheme == true
          ? AppCss.nunitoRegular15.textColor(appTheme.ecommerceLightColor)
          : AppCss.montserratRegular15.textColor(appTheme.ecommerceLightColor),
      "styleRight": isPlantTheme == true
          ? AppCss.nunitoMedium15.textColor(appTheme.red)
          : AppCss.montserratSemiBold15.textColor(appTheme.green),
    },
    {
      "titleLeft": eThemeFont.ecommerceTaxesServiceFees,
      "titleRight": "\$3.00",
      "styleLeft": isPlantTheme == true
          ? AppCss.nunitoRegular15.textColor(appTheme.ecommerceLightColor)
          : AppCss.montserratRegular15.textColor(
              appColor(context).appTheme.ecommerceLightColor,
            ),
      "styleRight": isPlantTheme == true
          ? AppCss.nunitoMedium15.textColor(
              appColor(context).appTheme.ecommerceDarkColor,
            )
          : AppCss.montserratSemiBold15.textColor(
              appColor(context).appTheme.ecommerceDarkColor,
            ),
    },
    {
      "titleLeft": eThemeFont.totalAmountPaid,
      "titleRight": "\$23.00",
      "styleLeft": isPlantTheme == true
          ? AppCss.nunitoBold15.textColor(
              appColor(context).appTheme.ecommerceDarkColor,
            )
          : AppCss.montserratSemiBold15.textColor(
              appColor(context).appTheme.ecommerceDarkColor,
            ),
      "styleRight": isPlantTheme == true
          ? AppCss.nunitoBold15.textColor(appTheme.green)
          : AppCss.montserratSemiBold15.textColor(
              appColor(context).isDarkMode == false
                  ? appColor(context).appTheme.ecommercePrimaryColor
                  : appColor(context).appTheme.white,
            ),
    },
  ];

  // List<String> orderSummeryList = [
  //   eCommerceImageAssets.orderSummeryImg1,
  //   eCommerceImageAssets.orderSummeryImg2,
  // ];
}
