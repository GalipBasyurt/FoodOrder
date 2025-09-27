import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/screens/main_theme/index.dart';

import '/../../config.dart';

class AppkartMainArray {
  final List<Map<String, dynamic>> mainBottomNavItems = [
    {
      'title': appkartMainFont.fullApps,
      'image': appkartMainSvgAssets.mainHome,
      'imageFill': appkartMainSvgAssets.mainHomeFill,
      'index': 0,
    },
    {
      'title': appkartMainFont.elements,
      'image': appkartMainSvgAssets.mainElement,
      'imageFill': appkartMainSvgAssets.mainElementFill,
      'index': 1,
    },
    {
      'title': appkartMainFont.screens,
      'image': appkartMainSvgAssets.mainScreens,
      'imageFill': appkartMainSvgAssets.mainScreenFill,
      'index': 2,
    },
    {
      'title': appkartMainFont.widgets,
      'image': appkartMainSvgAssets.mainWidget,
      'imageFill': appkartMainSvgAssets.mainWidgetFill,
      'index': 3,
    },
  ];

  List<Map<String, dynamic>> mainThemeLists = [
    {
      "themeImage": appkartMainSvgAssets.imgTheme1,
      "themeName": appFonts.foodOrderTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.foodLoaderScreen,
      "themeColor": appTheme.appkartThemeColor1.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor1.withValues(alpha: 0.25),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme2,
      "themeName": appFonts.ecommerceTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.eccommerceLoaderScreen,
      "themeColor": appTheme.appkartThemeColor2.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor2.withValues(alpha: 0.21),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme3,
      "themeName": appFonts.chattingTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.chatLoaderScreen,
      "themeColor": appTheme.appkartThemeColor3.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor3.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme4,
      "themeName": appFonts.groceryTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.groceryLoaderScreen,
      "themeColor": appTheme.appkartThemeColor4.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor4.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme5,
      "themeName": appFonts.hotelBookingTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.hotelLoaderScreen,
      "themeColor": appTheme.appkartThemeColor5.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor5.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme6,
      "themeName": appFonts.fitnessTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.fitnessLoaderScreen,
      "themeColor": appTheme.appkartThemeColor6.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor6.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme7,
      "themeName": appFonts.blogTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.blogLoaderScreen,
      "themeColor": appTheme.appkartThemeColor7.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor7.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme8,
      "themeName": appFonts.cabbookingTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.cabLoaderScreen,
      "themeColor": appTheme.appkartThemeColor8.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor8.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme9,
      "themeName": appFonts.learningTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.learningLoaderScreen,
      "themeColor": appTheme.appkartThemeColor9.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor9.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme10,
      "themeName": appFonts.plantTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.plantLoaderScreen,
      "themeColor": appTheme.appkartThemeColor10.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor10.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme11,
      "themeName": appFonts.petTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.petLoaderScreen,
      "themeColor": appTheme.appkartThemeColor11.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor11.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme12,
      "themeName": appFonts.furnitureTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.furnitureLoaderScreen,
      "themeColor": appTheme.appkartThemeColor12.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor12.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme13,
      "themeName": appFonts.jewelleryTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.jewelleryLoaderScreen,
      "themeColor": appTheme.appkartThemeColor13.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor13.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme14,
      "themeName": appFonts.salonTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.salonLoaderScreen,
      "themeColor": appTheme.appkartThemeColor14.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor14.withValues(alpha: 0.2),
    },
    {
      "themeImage": appkartMainSvgAssets.imgTheme15,
      "themeName": appFonts.movieTheme,
      "themeSubTitle": appkartMainFont.orderGroceryOnline,
      "totalScreen": appkartMainFont.screens15plus,
      "themeRoute": routeName.movieLoaderScreen,
      "themeColor": appTheme.appkartThemeColor15.withValues(alpha: 0.1),
      "themeBorderColor": appTheme.appkartThemeColor15.withValues(alpha: 0.2),
    },
  ];

  List<Map<String, dynamic>> widgetLists = [
    {
      "widgetName": appkartMainFont.widget1,
      "widgetRoute": routeName.appkartWidgetAccordion,
    },
    {
      "widgetName": appkartMainFont.widget2,
      "widgetRoute": routeName.appkartWidgetActionSheet,
    },
    {
      "widgetName": appkartMainFont.widget3,
      "widgetRoute": routeName.appkartWidgetAlert,
    },
    {
      "widgetName": appkartMainFont.widget4,
      "widgetRoute": routeName.appkartWidgetButtons,
    },
    {
      "widgetName": appkartMainFont.widget5,
      "widgetRoute": routeName.appkartWidgetRadioCheck,
    },
    {
      "widgetName": appkartMainFont.widget6,
      "widgetRoute": routeName.appkartWidgetDateTimePicker,
    },
    {
      "widgetName": appkartMainFont.widget7,
      "widgetRoute": routeName.appkartWidgetIcons,
    },
    {
      "widgetName": appkartMainFont.widget8,
      "widgetRoute": routeName.appkartWidgetInput,
    },
    {
      "widgetName": appkartMainFont.widget9,
      "widgetRoute": routeName.appkartWidgetLoader,
    },
    {
      "widgetName": appkartMainFont.widget10,
      "widgetRoute": routeName.appkartWidgetModal,
    },
    {
      "widgetName": appkartMainFont.widget11,
      "widgetRoute": routeName.appkartWidgetProgressBar,
    },
    {
      "widgetName": appkartMainFont.widget12,
      "widgetRoute": routeName.appkartWidgetPullToRefresh,
    },
    {
      "widgetName": appkartMainFont.widget13,
      "widgetRoute": routeName.appkartWidgetRangeSlider,
    },
    {
      "widgetName": appkartMainFont.widget14,
      "widgetRoute": routeName.appkartWidgetSeachBar,
    },
    {
      "widgetName": appkartMainFont.widget15,
      "widgetRoute": routeName.appkartWidgetSliderMenu,
    },
    {
      "widgetName": appkartMainFont.widget16,
      "widgetRoute": routeName.appkartWidgetSlider,
    },
    {
      "widgetName": appkartMainFont.widget17,
      "widgetRoute": routeName.appkartWidgetTab,
    },
    {
      "widgetName": appkartMainFont.widget18,
      "widgetRoute": routeName.appkartWidgetToast,
    },
  ];
  final List<Map<String, dynamic>> accordionItems = [
    {
      "title": appkartMainFont.widget1,
      "content": appkartMainFont.accordionDescription,
    },
    {
      "title": appkartMainFont.specifications,
      "content": appkartMainFont.accordionDescription,
    },
    {
      "title": appkartMainFont.returnExchange,
      "content": appkartMainFont.accordionDescription,
    },
    {
      "title": appkartMainFont.reviews,
      "content": appkartMainFont.accordionDescription,
    },
  ];

  List<Map<String, dynamic>> screenThemeLists(context) => [
    {
      "themeImage": appkartMainSvgAssets.imgTheme1,
      "themeName": appFonts.foodOrderTheme,
      "totalScreen": appkartMainFont.theme1TotalScreen,
      "themeRoute": routeName.foodLoaderScreen,
      "themeInnerScreen": [
        {
          "screenName": appkartMainFont.onboarding,
          "screenRoute": routeName.foodOrderSplashScreen,
        },
        {
          "screenName": appkartMainFont.appkartSignIn,
          "screenRoute": routeName.signInScreen,
        },
        {
          "screenName": appkartMainFont.appkartOtp,
          "screenRoute": routeName.sendOtpScreen,
        },
        {
          "screenName": appkartMainFont.appkartLocation,
          "screenRoute": routeName.allowLocationScreen,
        },
        {
          "screenName": appkartMainFont.appkartHome,
          "screenRoute": routeName.foodOrderDashboardScreen,
          "tabIndex": 0,
        },
        {
          "screenName": appkartMainFont.appkartOffer,
          "screenRoute": routeName.foodOrderDashboardScreen,
          "tabIndex": 1,
        },
        {
          "screenName": appkartMainFont.appkartCart,
          "screenRoute": routeName.foodOrderDashboardScreen,
          "tabIndex": 2,
        },
        {
          "screenName": appkartMainFont.appkartProfile,
          "screenRoute": routeName.foodOrderDashboardScreen,
          "tabIndex": 3,
        },
        {
          "screenName": appkartMainFont.appkartRestaurants,
          "screenRoute": routeName.foodRestaurantsDetailsScreen,
        },
        {
          "screenName": appkartMainFont.appkartCart,
          "screenRoute": routeName.addCartDetailsScreen,
        },
        {
          "screenName": appkartMainFont.appkartPayment,
          "screenRoute": routeName.paymentOptionScreen,
        },
        {
          "screenName": appkartMainFont.appkartOrderTrack,
          "screenRoute": routeName.trackingOrderScreen,
        },
        {
          "screenName": appkartMainFont.appkartCategory,
          "screenRoute": routeName.allFoodCategoriesScreen,
        },
        {
          "screenName": appkartMainFont.appkartOrderTrain,
          "screenRoute": routeName.orderOnTrainScreen,
        },
        {
          "screenName": appkartMainFont.appkartCoupon,
          "screenRoute": routeName.applyCouponScreen,
        },
        {
          "screenName": appkartMainFont.appkartNotification,
          "screenRoute": routeName.notificationScreen,
        },
        {
          "screenName": appkartMainFont.appkartAddresss,
          "screenRoute": routeName.myAddressScreen,
        },
        {
          "screenName": appkartMainFont.appkartDelivery,
          "screenRoute": routeName.foodDeliveredScreen,
        },
        {
          "screenName": appkartMainFont.appkartWishlist,
          "screenRoute": routeName.myWishlistScreen,
        },
        {
          "screenName": appkartMainFont.appkartOrderHistory,
          "screenRoute": routeName.drawerOrderHistoryScreen,
        },
        {
          "screenName": appkartMainFont.appkartWallet,
          "screenRoute": routeName.walletScreen,
        },
        {
          "screenName": appkartMainFont.appkartOrder,
          "screenRoute": routeName.drawerOrderScreen,
        },
        {
          "screenName": appkartMainFont.appkartLocationTrack,
          "screenRoute": routeName.trackingLocationScreen,
        },
      ],
    },
  ];

  final List<Map<String, dynamic>> otherSettingMainLabels = [
    {
      "otherSettingName": appFonts.darkThemes,
      "otherSettingImgName": eImageAssets.moon,
    },
  ];

  List<Map<String, dynamic>> mainElementLists = [
    {
      "imageName": appkartMainSvgAssets.imgElement1,
      "title": appkartMainFont.onboarding,
      "subTitle": appkartMainFont.elementDescription1,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement2,
      "title": appkartMainFont.appkartSignIn,
      "subTitle": appkartMainFont.elementDescription2,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement3,
      "title": appkartMainFont.appkartSignUp,
      "subTitle": appkartMainFont.elementDescription3,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement4,
      "title": appkartMainFont.bottomPanel,
      "subTitle": appkartMainFont.elementDescription4,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement5,
      "title": appkartMainFont.homePages,
      "subTitle": appkartMainFont.elementDescription5,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement6,
      "title": appkartMainFont.appkartSearch,
      "subTitle": appkartMainFont.elementDescription6,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement7,
      "title": appkartMainFont.appkartAccountSettings,
      "subTitle": appkartMainFont.elementDescription7,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement8,
      "title": appkartMainFont.listing,
      "subTitle": appkartMainFont.elementDescription8,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement9,
      "title": appkartMainFont.gridBox,
      "subTitle": appkartMainFont.elementDescription9,
    },
    {
      "imageName": appkartMainSvgAssets.imgElement10,
      "title": appkartMainFont.appkartPayment,
      "subTitle": appkartMainFont.elementDescription10,
    },
  ];
  List<Map<String, dynamic>> radioLists = [
    {"radioName": appkartMainFont.checkThis},
    {"radioName": appkartMainFont.orCheckThis},
    {"radioName": appkartMainFont.orThis},
    {"radioName": appkartMainFont.orMaybeThis},
    {"radioName": appkartMainFont.orThisOne},
  ];
  List<Map<String, dynamic>> checkLists = [
    {"radioName": appkartMainFont.checkMe},
    {"radioName": appkartMainFont.checkMeToo},
    {"radioName": appkartMainFont.alsoCheckMe},
    {"radioName": appkartMainFont.andCheckMe},
    {"radioName": appkartMainFont.andCheckMeToo},
  ];
  List<Map<String, dynamic>> iconLists = [
    {"imageName": appkartMainSvgAssets.icon1},
    {"imageName": appkartMainSvgAssets.icon2},
    {"imageName": appkartMainSvgAssets.icon3},
    {"imageName": appkartMainSvgAssets.icon4},
    {"imageName": appkartMainSvgAssets.icon5},
    {"imageName": appkartMainSvgAssets.icon6},
    {"imageName": appkartMainSvgAssets.icon7},
    {"imageName": appkartMainSvgAssets.icon8},
    {"imageName": appkartMainSvgAssets.icon9},
    {"imageName": appkartMainSvgAssets.icon10},
    {"imageName": appkartMainSvgAssets.icon11},
    {"imageName": appkartMainSvgAssets.icon12},
    {"imageName": appkartMainSvgAssets.icon13},
    {"imageName": appkartMainSvgAssets.icon14},
    {"imageName": appkartMainSvgAssets.icon15},
    {"imageName": appkartMainSvgAssets.icon16},
    {"imageName": appkartMainSvgAssets.icon17},
    {"imageName": appkartMainSvgAssets.icon18},
    {"imageName": appkartMainSvgAssets.icon19},
    {"imageName": appkartMainSvgAssets.icon20},
    {"imageName": appkartMainSvgAssets.icon21},
    {"imageName": appkartMainSvgAssets.icon22},
    {"imageName": appkartMainSvgAssets.icon23},
    {"imageName": appkartMainSvgAssets.icon24},
    {"imageName": appkartMainSvgAssets.icon25},
    {"imageName": appkartMainSvgAssets.icon26},
    {"imageName": appkartMainSvgAssets.icon27},
    {"imageName": appkartMainSvgAssets.icon28},
    {"imageName": appkartMainSvgAssets.icon29},
    {"imageName": appkartMainSvgAssets.icon30},
    {"imageName": appkartMainSvgAssets.icon31},
    {"imageName": appkartMainSvgAssets.icon32},
    {"imageName": appkartMainSvgAssets.icon33},
  ];

  final List<Map<String, dynamic>> drawerButtons = [
    {
      "text": appkartMainFont.sideMenuType1,
      "drawerType": "menu1",
      "isEndDrawer": true,
    },
    {
      "text": appkartMainFont.sideMenuType2,
      "drawerType": "menu2",
      "isEndDrawer": true,
      "paddingTop": true,
      "paddingBottom": true,
    },
    {
      "text": appkartMainFont.sideMenuType3,
      "drawerType": "menu3",
      "isEndDrawer": false,
    },
    {
      "text": appkartMainFont.sideMenuType4,
      "drawerType": "menu4",
      "isEndDrawer": false,
      "paddingTop": true,
      "paddingBottom": true,
    },
    {
      "text": appkartMainFont.sideMenuType5,
      "drawerType": "menu5",
      "isEndDrawer": false,
    },
    {
      "text": appkartMainFont.sideMenuType6,
      "drawerType": "menu6",
      "isEndDrawer": false,
      "paddingTop": true,
      "paddingBottom": true,
    },
    {
      "text": appkartMainFont.sideMenuType7,
      "drawerType": "menu7",
      "isEndDrawer": true,
    },
    {
      "text": appkartMainFont.sideMenuType8,
      "drawerType": "menu8",
      "isEndDrawer": false,
      "paddingTop": true,
      "paddingBottom": true,
    },
    {
      "text": appkartMainFont.sideMenuType9,
      "drawerType": "menu9",
      "isEndDrawer": false,
    },
    {
      "text": appkartMainFont.sideMenuType10,
      "drawerType": "menu10",
      "isEndDrawer": false,
      "paddingTop": true,
      "paddingBottom": true,
    },
  ];

  final List<Map<String, dynamic>> loaderLists = [
    {
      "gifName": appkartMainGifAssets.hotelFinal,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.fitnessFinal1,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.foodFinal2,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.chattingFinal,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.groceryFinal,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.jewelleryFinal,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.learningFinal2,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.movieFinal,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.petFinal,
      "loaderName": appkartMainFont.financeLoader,
    },
    {
      "gifName": appkartMainGifAssets.plantFinal2,
      "loaderName": appkartMainFont.financeLoader,
    },
  ];
}
