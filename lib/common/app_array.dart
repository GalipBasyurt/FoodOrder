import 'package:food_order/common/assets/index.dart';
import 'package:food_order/common/extension/text_style_extensions.dart';
import 'package:food_order/common/theme/app_css.dart';

import '../config.dart';

class AppArray {
  var localList = <Locale>[
    const Locale('en'),
    const Locale('ar'),
    const Locale('es'),
    const Locale('hi'),
  ];

  List<Map<String, dynamic>> bottomNavItems(context) => [
    {
      'title': language(context, appFonts.homeTxt),
      'fillImage': eImageAssets.fillHomeIcon,
      'image': eImageAssets.homeIcon,
      'index': 0,
    },
    {
      'title': language(context, appFonts.offerTxt),
      'fillImage': eImageAssets.fillOfferIcon,
      'image': eImageAssets.offerIcon,
      'index': 1,
    },
    {
      'title': language(context, appFonts.cartTxt),
      'fillImage': eImageAssets.fillCartIcon,
      'image': eImageAssets.cartIcon,
      'index': 2,
    },
    {
      'title': language(context, appFonts.profileTxt),
      'fillImage': eImageAssets.fillProfileIcon,
      'image': eImageAssets.profileIcon,
      'index': 3,
    },
  ];

  List<Map<String, String>> foodCategories(context) => [
    {
      "image": eImageAssets.chinese,
      "title": language(context, appFonts.chinese),
    },
    {
      "image": eImageAssets.noodles,
      "title": language(context, appFonts.noodles),
    },
    {"image": eImageAssets.pizza, "title": language(context, appFonts.pizza)},
    {
      "image": eImageAssets.burgers,
      "title": language(context, appFonts.burgers),
    },
    /*{"image": eImageAssets.meat, "title": appFonts.meat},
    {"image": eImageAssets.coffee, "title": appFonts.coffee},
    {"image": eImageAssets.taco, "title": appFonts.taco},
    {"image": eImageAssets.donuts, "title": appFonts.donuts},
    {"image": eImageAssets.muffin, "title": appFonts.muffin},
    {"image": eImageAssets.chicken, "title": appFonts.chicken},
    {"image": eImageAssets.fries, "title": appFonts.fries},
    {"image": eImageAssets.chines, "title": appFonts.chines},
    {"image": eImageAssets.salad, "title": appFonts.salad},
    {"image": eImageAssets.dessert, "title": appFonts.dessert},
    {"image": eImageAssets.pasta, "title": appFonts.pasta},
    {"image": eImageAssets.sandwich, "title": appFonts.sandwich},
    {"image": eImageAssets.egg, "title": appFonts.egg},
    {"image": eImageAssets.paneerTikka, "title": appFonts.paneerTikka},
    {"image": eImageAssets.biryani, "title": appFonts.biryani},*/
  ];

  List<Map<String, dynamic>> topBrandList(context) => [
    {
      "image": eImageAssets.laPinoz,
      "offer": language(context, appFonts.off50),
      "price": language(context, appFonts.upto16),
    },
    {
      "image": eImageAssets.starbucks,
      "offer": language(context, appFonts.off10),
      "price": language(context, appFonts.upto20),
    },
    {
      "image": eImageAssets.burgerKing,
      "offer": language(context, appFonts.off30),
      "price": language(context, appFonts.upto15),
    },
    {
      "image": eImageAssets.starbucks,
      "offer": language(context, appFonts.off20),
      "price": language(context, appFonts.upto15),
    },
  ];

  List<Map<String, String>> todayOfferList(context) => [
    {
      "image": eImageAssets.percentageImg,
      "offer": language(context, appFonts.offer1),
      "price": language(context, appFonts.code1),
    },
    {
      "image": eImageAssets.percentageImg,
      "offer": language(context, appFonts.offer2),
      "price": language(context, appFonts.code2),
    },
    {
      "image": eImageAssets.percentageImg,
      "offer": language(context, appFonts.offer2),
      "price": language(context, appFonts.code2),
    },
  ];

  List<Map<String, String>> featuredRestaurantsList(context) => [
    {
      "image": eImageAssets.theSoupFactory,
      "title": language(context, appFonts.titleTheSoupFactory),
      "subDetails": language(context, appFonts.subDetailsNorthIndianChinese),
      "ratingTxt": language(context, appFonts.ratingTxtSoup1),
      "minutsTxt": language(context, appFonts.deliveryTimeSoup1),
      "kmTxt": language(context, appFonts.kmTxtSoup1),
      "orderTypes": language(context, appFonts.orderTypeFreeDelivery),
    },
    {
      "image": eImageAssets.chickenSkewersSlices,
      "title": language(context, appFonts.titleChickenSkewers),
      "subDetails": language(context, appFonts.subDetailsNorthIndianChinese),
      "ratingTxt": language(context, appFonts.ratingTxtChickenSkewers),
      "minutsTxt": language(context, appFonts.deliveryTimeChickenSkewers10),
      "kmTxt": language(context, appFonts.kmTxtChickenSkewers),
      "orderTypes": language(context, appFonts.orderTypeBestSeller),
    },
    {
      "image": eImageAssets.theSoup,
      "title": language(context, appFonts.titleTheSoupFactory),
      "subDetails": language(context, appFonts.subDetailsNorthIndianChinese),
      "ratingTxt": language(context, appFonts.ratingTxtSoup2),
      "minutsTxt": language(context, appFonts.deliveryTimeSoup2),
      "kmTxt": language(context, appFonts.kmTxtSoup2),
      "orderTypes": language(context, appFonts.orderTypeFreeDelivery),
    },
  ];

  //na3 karvanu aagar  kariu 6e array check pa6i comment
  List<String> foodsLists = [
    appFonts.taco,
    appFonts.veg,
    appFonts.quickFood,
    appFonts.snacks,
  ];

  List<Map<String, String>> topDiscountList(context) => [
    {
      "image": eImageAssets.comfortKitchen,
      "title": language(context, appFonts.titleComfortKitchen),
      "ratingTxt": language(context, appFonts.ratingTxtDefault),
      "delivery": language(context, appFonts.deliveryFree),
      "minutsTxt": language(context, appFonts.deliveryTimeComfortKitchen),
    },
    {
      "image": eImageAssets.chickenKadai,
      "title": language(context, appFonts.titleChickenSkewers),
      "ratingTxt": language(context, appFonts.ratingTxtDefault),
      "delivery": language(context, appFonts.deliveryFree),
      "minutsTxt": language(context, appFonts.deliveryTimeChickenSkewers),
    },
  ];

  List<Map<String, String>> topDiscountAddToCartList(context) => [
    {
      "image": eImageAssets.salad,
      "title": language(context, appFonts.titleComfortKitchen),
      "ratingTxt": language(context, appFonts.ratingTxtDefault),
      "firstPrice": language(context, appFonts.firstPriceComfortKitchen),
      "secondPrice": language(context, appFonts.secondPriceComfortKitchen),
      "readMoreText": appFonts.detailsData,
    },
    {
      "image": eImageAssets.burgerFries,
      "title": language(context, appFonts.titleBurgersFries),
      "ratingTxt": language(context, appFonts.ratingTxtDefault),
      "firstPrice": language(context, appFonts.firstPriceBurgersFries),
      "secondPrice": language(context, appFonts.secondPriceBurgersFries),
      "readMoreText": appFonts.detailsData,
    },
    {
      "image": eImageAssets.italianPasta,
      "title": language(context, appFonts.titleCookedPasta),
      "ratingTxt": language(context, appFonts.ratingTxtDefault),
      "firstPrice": language(context, appFonts.firstPriceCookedPasta),
      "secondPrice": language(context, appFonts.secondPriceCookedPasta),
      "readMoreText": appFonts.detailsData,
    },
  ];
  List<Map<String, dynamic>> foodParticularCategoriesList = [
    {
      "image": eImageAssets.foodChickenKadai,
      "title": appFonts.chickenSkewersSlices,
      "ratingTxt": appFonts.rating45,
      "delivery": appFonts.freeDelivery,
      "minutsTxt": appFonts.delivery20to30,
    },
    {
      "image": eImageAssets.foodComfortKitchen,
      "title": appFonts.comfortKitchen,
      "ratingTxt": appFonts.rating45,
      "delivery": appFonts.freeDelivery,
      "minutsTxt": appFonts.delivery10to15,
    },
    {
      "image": eImageAssets.foodTheSaladFactory,
      "title": appFonts.theSaladFactory,
      "ratingTxt": appFonts.rating45,
      "delivery": appFonts.freeDelivery,
      "minutsTxt": appFonts.delivery20to30,
    },
  ];
  final List<Map<String, String>> addCartItemsList = [
    {
      "image": eImageAssets.pizzaWithShrimp,
      "title": appFonts.pizzaWithShrimp,
      "subTitle": appFonts.classicCheesePizza,
      "price": appFonts.price16,
    },
    {
      "image": eImageAssets.grilledHotDog,
      "title": appFonts.grilledBeefHotDog,
      "subTitle": appFonts.northIndianSpice,
      "price": appFonts.price10,
    },
    {
      "image": eImageAssets.traditionalFood,
      "title": appFonts.traditionalFoodIndia,
      "subTitle": appFonts.indianChinese,
      "price": appFonts.price35,
    },
  ];

  List<Map<String, dynamic>> otherDetailsList(context) => [
    {
      "titleLeft": appFonts.itemTotal,
      "titleRight": "\$256.00",
      "styleRight": AppCss.metrophobicMedium14.textColor(appTheme.lightText),
    },
    {
      "titleLeft": appFonts.deliveryFee,
      "titleRight": "+\$16.00",
      "styleRight": AppCss.metrophobicMedium14.textColor(
        appColor(context).isDarkMode == false
            ? appTheme.darkText
            : appTheme.white,
      ),
    },
    {
      "titleLeft": appFonts.deliveryTip,
      "titleRight": appFonts.addTip,
      "styleRight": AppCss.metrophobicMedium13.textColor(appTheme.red),
    },
    {
      "titleLeft": appFonts.taxesCharges,
      "titleRight": "\$48.00",
      "styleRight": AppCss.metrophobicMedium14.textColor(appTheme.lightText),
    },
  ];
  List<dynamic> imageUrls = [
    eImageAssets.slidersImages,
    eImageAssets.slidingImg,
    eImageAssets.sliderImg,
  ];

  List<Map<String, dynamic>> paymentList(context) => [
    {
      "paymentLogo": eSvgAssets.masterCard,
      "paymentName": language(context, appFonts.masterCard),
    },
    {
      "paymentLogo": eSvgAssets.visaelectron,
      "paymentName": language(context, appFonts.visaCardText),
    },
    {
      "paymentLogo": eSvgAssets.paypal,
      "paymentName": language(context, appFonts.paypalText),
    },
    {
      "paymentLogo": eSvgAssets.applePayLogo,
      "paymentName": language(context, appFonts.applePayText),
    },
    {
      "paymentLogo": eSvgAssets.googlePay,
      "paymentName": language(context, appFonts.googlePayText),
    },
    {
      "paymentLogo": eSvgAssets.cashOnDelivery,
      "paymentName": language(context, appFonts.cashonDeliveryText),
    },
  ];
  final List<Map<String, dynamic>> orderStatusList = [
    {
      "status": appFonts.orderReceived,
      "date": appFonts.orderDate1,
      "time": appFonts.orderTime1,
      "isActive": true,
    },
    {
      "status": appFonts.orderConfirmed,
      "date": appFonts.orderDate2,
      "time": appFonts.orderTime2,
      "isActive": false,
    },
    {
      "status": appFonts.orderProcessed,
      "date": appFonts.orderDate3,
      "time": appFonts.orderTime3,
      "isActive": false,
    },
    {
      "status": appFonts.delivered,
      "date": appFonts.finishTimeText,
      "time": appFonts.orderTime4,
      "isActive": false,
    },
  ];
  final List<Map<String, dynamic>> allFoodCategoriesList = [
    {
      "title": appFonts.coffee,
      "subTitle": appFonts.subTitleCoffee,
      "imageName": eImageAssets.coffee,
    },
    {
      "title": appFonts.taco,
      "subTitle": appFonts.subTitleTaco,
      "imageName": eImageAssets.tacos,
    },
    {
      "title": appFonts.barito,
      "subTitle": appFonts.subTitleBarito,
      "imageName": eImageAssets.burrito,
    },
    {
      "title": appFonts.meat,
      "subTitle": appFonts.subTitleMeat,
      "imageName": eImageAssets.meat,
    },
    {
      "title": appFonts.burger,
      "subTitle": appFonts.subTitleBurger,
      "imageName": eImageAssets.burgerWithFries,
    },
    {
      "title": appFonts.pizza,
      "subTitle": appFonts.subTitlePizza,
      "imageName": eImageAssets.cherryPizza,
    },
    {
      "title": appFonts.donuts,
      "subTitle": appFonts.subTitleDonuts,
      "imageName": eImageAssets.donut,
    },
    {
      "title": appFonts.muffin,
      "subTitle": appFonts.subTitleMuffin,
      "imageName": eImageAssets.muffin,
    },
    {
      "title": appFonts.chicken,
      "subTitle": appFonts.subTitleChicken,
      "imageName": eImageAssets.chickenFry,
    },
    {
      "title": appFonts.chinese,
      "subTitle": appFonts.subTitleChinese,
      "imageName": eImageAssets.chinesePrones,
    },
    {
      "title": appFonts.fries,
      "subTitle": appFonts.subTitleFries,
      "imageName": eImageAssets.chiliFries,
    },
    {
      "title": appFonts.salad,
      "subTitle": appFonts.subTitleSalad,
      "imageName": eImageAssets.mixSalad,
    },
    {
      "title": appFonts.egg,
      "subTitle": appFonts.subTitleEgg,
      "imageName": eImageAssets.egg,
    },
    {
      "title": appFonts.paneerTikka,
      "subTitle": appFonts.subTitlePaneerTikka,
      "imageName": eImageAssets.pannerTikka,
    },
    {
      "title": appFonts.biryani,
      "subTitle": appFonts.subTitleBiryani,
      "imageName": eImageAssets.biryani,
    },
    {
      "title": appFonts.dessert,
      "subTitle": appFonts.subTitleDessert,
      "imageName": eImageAssets.dessert,
    },
  ];

  List<Map<String, dynamic>> drawerItems(context) => [
    {
      "iconPath": eImageAssets.orderDrawer,
      "title": language(context, appFonts.orders),
      "route": routeName.drawerOrderScreen,
    },
    {
      "iconPath": eImageAssets.locationDrawer,
      "title": language(context, appFonts.manageAddress),
      "route": routeName.myAddressScreen,
    },
    {
      "iconPath": eImageAssets.heartDrawer,
      "title": language(context, appFonts.myWishlist),
      "route": routeName.myWishlistScreen,
    },
    {
      "iconPath": eImageAssets.walletDrawer,
      "title": language(context, appFonts.wallets),
      "route": routeName.walletScreen,
    },
    {
      "iconPath": eImageAssets.trainDrawer,
      "title": language(context, appFonts.orderonTrain),
      "route": routeName.orderOnTrainScreen,
    },
    {
      "iconPath": eImageAssets.orderHistoryDrawer,
      "title": language(context, appFonts.ordersHistory),
      "route": routeName.drawerOrderHistoryScreen,
    },
    {
      "iconPath": eImageAssets.maskDrawer,
      "title": language(context, appFonts.appearance),
      "bottomSheet": true,
    },
    {
      "iconPath": eImageAssets.settingDrawer,
      "title": language(context, appFonts.otherSetting),
      "route": routeName.otherSettingScreen,
      "menuArguments": {
        "radioColor": appTheme.foodPrimaryColor,
        "darkModeBackgroundColor": appColor(context).appTheme.foodSettingColors,
        "fillCardColor": appColor(context).appTheme.foodSettingColors,
      },
    },
  ];

  List<Map<String, dynamic>> appearanceList(context) => [
    {"themeName": language(context, appFonts.lightTheme)},
    {"themeName": language(context, appFonts.darkTheme)},
    {"themeName": language(context, appFonts.useDeviceTheme)},
  ];

  List<Map<String, dynamic>> orderOnTrainList(context) => [
    {
      "title": language(context, appFonts.trainTitleGuaranteed),
      "subTitle": language(context, appFonts.trainSubtitleGuaranteed),
      "imageName": eImageAssets.guaranteedTrainIcon,
    },
    {
      "title": language(context, appFonts.trainTitleTracking),
      "subTitle": language(context, appFonts.trainSubtitleTracking),
      "imageName": eImageAssets.clockTrainIcon,
    },
    {
      "title": language(context, appFonts.trainTitlePlanMeal),
      "subTitle": language(context, appFonts.trainSubtitlePlanMeal),
      "imageName": eImageAssets.planMealTrainIcon,
    },
    {
      "title": language(context, appFonts.trainTitleCancel),
      "subTitle": language(context, appFonts.trainSubtitleCancel),
      "imageName": eImageAssets.closeCircle,
    },
  ];

  List<Map<String, dynamic>> applyCouponList(context) => [
    {
      "offBgImg": eImageAssets.couponBgOne,
      "offText": language(context, appFonts.offText20),
      "offColor": appTheme.darkText,
      "imagePay": eImageAssets.googlePay,
      "codeApply": language(context, appFonts.codeGooglePay),
      "saveMoney": language(context, appFonts.save45),
      "applyColor": appTheme.foodPrimaryColor,
      "moreText": language(context, appFonts.moreTextGooglePay),
    },
    {
      "offBgImg": eImageAssets.couponBgTwo,
      "offText": language(context, appFonts.offText30),
      "offColor": appTheme.white,
      "imagePay": eImageAssets.rupay,
      "codeApply": language(context, appFonts.codeRupay),
      "saveMoney": language(context, appFonts.save45),
      "applyColor": appTheme.darkText.withValues(alpha: 0.35),
      "moreText": language(context, appFonts.moreTextRupay),
    },
    {
      "offBgImg": eImageAssets.couponBgThree,
      "offText": language(context, appFonts.offText15),
      "offColor": appTheme.darkText,
      "imagePay": eImageAssets.googlePay,
      "codeApply": language(context, appFonts.codeGooglePay),
      "saveMoney": language(context, appFonts.save45),
      "applyColor": appTheme.foodPrimaryColor,
      "moreText": language(context, appFonts.moreTextGooglePay),
    },
  ];

  List<Map<String, dynamic>> notificationList(context) => [
    {
      "title": language(context, appFonts.notificationTitle1),
      "time": language(context, appFonts.time1),
      "subTitle": appFonts.notificationSubTitle1,
      "imageName": eImageAssets.guaranteedTrainIcon,
    },
    {
      "title": language(context, appFonts.notificationTitle2),
      "time": language(context, appFonts.time2),
      "subTitle": language(context, appFonts.notificationSubTitle2),
      "imageName": eImageAssets.orderDispatch,
    },
    {
      "title": language(context, appFonts.notificationTitle3),
      "time": language(context, appFonts.time3),
      "subTitle": language(context, appFonts.notificationSubTitle3),
      "imageName": eImageAssets.guaranteedTrainIcon,
    },
    {
      "title": language(context, appFonts.notificationTitle4),
      "time": language(context, appFonts.time1),
      "subTitle": language(context, appFonts.notificationSubTitle4),
      "imageName": eImageAssets.limitedOffer,
    },
    {
      "title": language(context, appFonts.notificationTitle5),
      "time": language(context, appFonts.time4),
      "subTitle": language(context, appFonts.notificationSubTitle5),
      "imageName": eImageAssets.promotions,
    },
    {
      "title": language(context, appFonts.notificationTitle6),
      "time": language(context, appFonts.time5),
      "subTitle": language(context, appFonts.notificationSubTitle6),
      "imageName": eImageAssets.reviewRequest,
    },
    {
      "title": language(context, appFonts.notificationTitle7),
      "time": language(context, appFonts.time6),
      "subTitle": language(context, appFonts.notificationSubTitle7),
      "imageName": eImageAssets.referralNotification,
    },
  ];

  List<Map<String, String>> myAddressList(context) => [
    {
      "imageName": eImageAssets.addressHomeIcon,
      "title": language(context, appFonts.home),
      "address": language(context, appFonts.addressHome),
      "zipCode": language(context, appFonts.zipHome),
    },
    {
      "imageName": eImageAssets.work,
      "title": language(context, appFonts.work),
      "address": language(context, appFonts.addressWork1),
      "zipCode": language(context, appFonts.zipWork1),
    },
    {
      "imageName": eImageAssets.work,
      "title": language(context, appFonts.work),
      "address": language(context, appFonts.addressWork2),
      "zipCode": language(context, appFonts.zipWork2),
    },
  ];

  List<Map<String, dynamic>> filterListData(context) => [
    {"filterType": language(context, appFonts.sortBy)},
    {"filterType": language(context, appFonts.cuisineType)},
    {"filterType": language(context, appFonts.priceRange)},
    {"filterType": language(context, appFonts.deliveryTime)},
    {"filterType": language(context, appFonts.ratings)},
    {"filterType": language(context, appFonts.offersDiscounts)},
  ];

  List<Map<String, dynamic>> sortTypeFilterList(context) => [
    {"filterType": language(context, appFonts.sortType1)},
    {"filterType": language(context, appFonts.sortType2)},
    {"filterType": language(context, appFonts.sortType3)},
    {"filterType": language(context, appFonts.sortType4)},
    {"filterType": language(context, appFonts.sortType5)},
  ];

  List<Map<String, dynamic>> cuisineTypeFilterList(context) => [
    {"filterType": language(context, appFonts.cuisineAmerican)},
    {"filterType": language(context, appFonts.cuisineItalian)},
    {"filterType": language(context, appFonts.cuisineMexican)},
    {"filterType": language(context, appFonts.cuisineIndian)},
    {"filterType": language(context, appFonts.cuisineChinese)},
    {"filterType": language(context, appFonts.cuisineVegVegan)},
    {"filterType": language(context, appFonts.cuisineChinese)},
    {"filterType": language(context, appFonts.cuisineDesserts)},
  ];

  List<Map<String, dynamic>> priceRangeTypeFilterList(context) => [
    {"filterType": language(context, appFonts.priceRange1)},
    {"filterType": language(context, appFonts.priceRange2)},
    {"filterType": language(context, appFonts.priceRange3)},
    {"filterType": language(context, appFonts.priceRange4)},
  ];

  List<Map<String, dynamic>> ratingTypeFilterList(context) => [
    {"filterType": language(context, appFonts.ratingType4_5)},
    {"filterType": language(context, appFonts.ratingType4_0)},
    {"filterType": language(context, appFonts.ratingType3_5)},
    {"filterType": language(context, appFonts.ratingTypeAny)},
  ];

  List<Map<String, dynamic>> offerTypeFilterList(context) => [
    {"filterType": language(context, appFonts.offers)},
  ];

  List<Map<String, dynamic>> deliveryTimeTypeFilterList(context) => [
    {"filterType": language(context, appFonts.fastDelivery)},
  ];

  List<Map<String, dynamic>> menuLists(context) => [
    {
      "menuImage": eImageAssets.orderDrawer,
      "menuName": language(context, appFonts.orders),
      "menuRoute": routeName.drawerOrderScreen,
    },
    {
      "menuImage": eImageAssets.heartDrawer,
      "menuName": language(context, appFonts.yourWishList),
      "menuRoute": routeName.myWishlistScreen,
    },
    {
      "menuImage": eImageAssets.payment,
      "menuName": language(context, appFonts.payment),
      "menuRoute": routeName.paymentOptionScreen,
    },
    {
      "menuImage": eImageAssets.locationDrawer,
      "menuName": language(context, appFonts.saveAddress),
      "menuRoute": routeName.myAddressScreen,
    },
    {
      "menuImage": eImageAssets.languageIcon,
      "menuName": language(context, appFonts.language),
      "menuRoute": routeName.languageScreen,
      "menuArguments": {
        "radioColor": appTheme.foodPrimaryColor,
        "darkModeBackgroundColor": appColor(context).appTheme.foodSettingColors,
        "fillCardColor": appColor(context).appTheme.foodSettingColors,
      },
    },
    {
      "menuImage": eImageAssets.notificationDrawer,
      "menuName": language(context, appFonts.notification),
      "menuRoute": routeName.notificationScreen,
    },
    {
      "menuImage": eImageAssets.settingDrawer,
      "menuName": language(context, appFonts.setting),
      "menuRoute": routeName.otherSettingScreen,
      "menuArguments": {
        "radioColor": appColor(context).appTheme.foodPrimaryColor,
        "darkModeBackgroundColor": appColor(context).appTheme.foodSettingColors,
        "fillCardColor": appColor(context).appTheme.foodSettingColors,
      },
    },
    {
      "menuImage": eImageAssets.logout,
      "menuName": language(context, appFonts.foodlogout),
      "menuRoute": routeName.signInScreen,
    },
  ];
  List<Map<String, dynamic>> walletHistoryList = [
    {
      "paymentName": appFonts.paintingCancelled1256,
      "paymentPrice": appFonts.price30_25,
      "paymentDate": appFonts.date15Aug2023,
      "paymentType": appFonts.credit,
      "paymentTypeColor": appTheme.green,
    },
    {
      "paymentName": appFonts.houseHoldCook4589,
      "paymentPrice": appFonts.price12_77,
      "paymentDate": appFonts.date14Aug2023,
      "paymentType": appFonts.debit,
      "paymentTypeColor": appTheme.red,
    },
    {
      "paymentName": appFonts.commercialLaundry5966,
      "paymentPrice": appFonts.price15_85,
      "paymentDate": appFonts.date12Aug2023,
      "paymentType": appFonts.debit,
      "paymentTypeColor": appTheme.red,
    },
    {
      "paymentName": appFonts.displayWiring4534,
      "paymentPrice": appFonts.price50_25,
      "paymentDate": appFonts.date11Aug2023,
      "paymentType": appFonts.debit,
      "paymentTypeColor": appTheme.red,
    },
    {
      "paymentName": appFonts.acInstallation2345,
      "paymentPrice": appFonts.price23_11,
      "paymentDate": appFonts.date10Aug2023,
      "paymentType": appFonts.debit,
      "paymentTypeColor": appTheme.red,
    },
    {
      "paymentName": appFonts.cashback2334,
      "paymentPrice": appFonts.price15_25,
      "paymentDate": appFonts.date9Aug2023,
      "paymentType": appFonts.credit,
      "paymentTypeColor": appTheme.green,
    },
    {
      "paymentName": appFonts.acCleaningCancelled4536,
      "paymentPrice": appFonts.price10_45,
      "paymentDate": appFonts.date9Aug2023,
      "paymentType": appFonts.credit,
      "paymentTypeColor": appTheme.green,
    },
    {
      "paymentName": appFonts.salon4321,
      "paymentPrice": appFonts.price9_25,
      "paymentDate": appFonts.date8Aug2023,
      "paymentType": "",
      "paymentTypeColor": "",
    },
  ];
  final List<Map<String, dynamic>> otherSettingLabels = [
    /*{
      "otherSettingName": appFonts.rtl,
      "otherSettingImgName": eImageAssets.rtlIcon,
    },*/
    /*{
      "otherSettingName": appFonts.darkThemes,
      "otherSettingImgName": eImageAssets.moon,
    },*/
    {
      "otherSettingName": appFonts.notificationSetting,
      "otherSettingImgName": eImageAssets.notificationBing,
    },
  ];
  final List<Map<String, dynamic>> otherSettingMainLabels = [
    {
      "otherSettingName": appFonts.rtl,
      "otherSettingImgName": eImageAssets.rtlIcon,
    },
    {
      "otherSettingName": appFonts.darkThemes,
      "otherSettingImgName": eImageAssets.moon,
    },
    {
      "otherSettingName": appFonts.notificationSetting,
      "otherSettingImgName": eImageAssets.notificationBing,
    },
  ];

  final List<String> currencyList = [
    appFonts.usDollar,
    appFonts.euro,
    appFonts.inr,
    appFonts.pound,
  ];

  /*List<Map<String, String>> languageLists(context) => [
        {'title': appFonts.english, 'code': 'english'},
        {'title': appFonts.spanish, 'code': 'spanish'},
        {'title': appFonts.hindi, 'code': 'hindi'},
        {'title': appFonts.arabic, 'code': 'arabic'}
      ];*/
  List<Map<String, String>> languageLists(context) => [
    {'title': language(context, appFonts.english), 'code': 'english'},
    {'title': language(context, appFonts.spanish), 'code': 'spanish'},
    {'title': language(context, appFonts.hindi), 'code': 'hindi'},
    {'title': language(context, appFonts.arabic), 'code': 'arabic'},
  ];

  List<Map<String, dynamic>> themeLists = [
    {
      "themeImage": eImageAssets.orderDrawer,
      "themeName": appFonts.foodOrderTheme,
      "themeRoute": routeName.foodOrderSplashScreen,
    },
  ];
  List<Map<String, dynamic>> emojiImageList = [
    {"emojiImage": eImageAssets.emoji1},
    {"emojiImage": eImageAssets.emoji2},
    {"emojiImage": eImageAssets.emoji5},
    {"emojiImage": eImageAssets.emoji3},
    {"emojiImage": eImageAssets.emoji4},
  ];
}
