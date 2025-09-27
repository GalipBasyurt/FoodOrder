import 'package:flutter/material.dart';

import 'package:food_order/config.dart';
import 'package:food_order/screens/auth_screen/allow_location_screen/allow_location_screen.dart';
import 'package:food_order/screens/auth_screen/food_loader_screen/food_loader_screen.dart';
import 'package:food_order/screens/auth_screen/send_top_screen/send_otp_screen.dart';
import 'package:food_order/screens/auth_screen/sign_in_screen/sign_in_screen.dart';
import 'package:food_order/screens/auth_screen/splash_screen/food_order_splash_screen.dart';
import 'package:food_order/screens/bottom_bar/dashboard/layouts/food_order_dashboard_screen.dart';
import 'package:food_order/screens/bottom_bar/home/home_screen.dart';
import 'package:food_order/screens/bottom_bar/profile/profile_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/add_cart_details_screen/add_cart_details_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/all_food_categories_screen/all_food_categories_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/apply_coupon_screen/apply_coupon_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/chhating_screen/chatting_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/drawer_order_history_screen/drawer_order_history_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/drawer_order_screen/drawer_order_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/food_categories_search_other_categories_screen/food_categories_search_other_categories_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/food_delivered_screen/food_delivered_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/food_restaurants_details_screen/food_restaurants_details_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/manage_address_screen/add_new_address_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/manage_address_screen/my_address_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/my_wishlist_screen/my_wishlist_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/notification_screen/notification_empty_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/notification_screen/notification_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/order_on_train_screen/order_on_train_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/other_setting_screen/language_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/other_setting_screen/other_setting_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/payment_screen/payment_option_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/restaurants_all_category_screen/restaurants_all_category_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/top_brands_offer_all_screen/top_brands_offer_all_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/top_discount_all_category_screen/top_discount_all_category_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/tracking_location_screen/tracking_location_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/tracking_order_screen/tracking_order_screen.dart';
import 'package:food_order/screens/food_order_app_page_screen/wallet_screen/wallet_screen.dart';

class AppRoute {
  Map<String, Widget Function(BuildContext)> route = {
    routeName.splash: (p0) => const FoodLoaderScreen(),
    routeName.foodOrderSplashScreen: (p0) => const FoodOrderSplashScreen(),
    routeName.sendOtpScreen: (p0) => const SendOtpScreen(),
    routeName.signInScreen: (p0) => const SignInScreen(),
    routeName.allowLocationScreen: (p0) => const AllowLocationScreen(),
    routeName.foodOrderDashboardScreen: (p0) =>
        const FoodOrderDashboardScreen(),
    routeName.foodOrderHomeScreen: (p0) => const HomeScreen(),
    routeName.foodOrderProfileScreen: (p0) => const ProfileScreen(),
    routeName.addCartDetailsScreen: (p0) => AddCartDetailsScreen(),
    routeName.paymentOptionScreen: (p0) => PaymentOptionScreen(),
    routeName.trackingOrderScreen: (p0) => TrackingOrderScreen(),
    routeName.allFoodCategoriesScreen: (p0) => AllFoodCategoriesScreen(),
    routeName.trackingLocationScreen: (p0) => TrackingLocationScreen(),
    routeName.orderOnTrainScreen: (p0) => OrderOnTrainScreen(),
    routeName.applyCouponScreen: (p0) => ApplyCouponScreen(),
    routeName.notificationEmptyScreen: (p0) => NotificationEmptyScreen(),
    routeName.notificationScreen: (p0) => NotificationScreen(),
    routeName.myWishlistScreen: (p0) => MyWishlistScreen(),
    routeName.myAddressScreen: (p0) => MyAddressScreen(),
    routeName.addNewAddressScreen: (p0) => AddNewAddressScreen(),
    routeName.foodDeliveredScreen: (p0) => FoodDeliveredScreen(),
    routeName.chattingScreen: (p0) => ChattingScreen(),
    routeName.drawerOrderScreen: (p0) => DrawerOrderScreen(),
    routeName.drawerOrderHistoryScreen: (p0) => DrawerOrderHistoryScreen(),
    routeName.foodCategoriesSearchOtherCategoriesScreen: (p0) =>
        const FoodCategoriesSearchOtherCategoriesScreen(),
    routeName.foodRestaurantsDetailsScreen: (p0) =>
        FoodRestaurantsDetailsScreen(),

    routeName.walletScreen: (p0) => WalletScreen(),
    routeName.otherSettingScreen: (p0) => OtherSettingScreen(),
    routeName.languageScreen: (p0) => LanguageScreen(),
    routeName.topDiscountAllCategoryScreen: (p0) =>
        TopDiscountAllCategoryScreen(),
    routeName.topBrandsOfferAllScreen: (p0) => TopBrandsOfferAllScreen(),
    routeName.restaurantsAllCategoryScreen: (p0) =>
        RestaurantsAllCategoryScreen(),
  };
}
