import 'package:food_order/bloc/comman_bloc/language_bloc/language_change_bloc.dart';
import 'package:food_order/helper/navigation_class.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/theme_service/theme_service_bloc.dart';
import 'package:food_order/common/app_array.dart';
import 'package:food_order/common/app_fonts.dart';
import 'package:food_order/common/session.dart';
import 'package:food_order/common/theme/app_css.dart';
import 'package:food_order/common/theme/app_theme.dart';
import 'package:food_order/helper/navigation_class.dart';

import 'config.dart';

export 'dart:async';

export 'package:food_order/bloc/index.dart';
export 'package:food_order/package_list.dart';
export 'package:food_order/routes/index.dart';
export 'package:food_order/routes/screen_list.dart';
// export 'package:appkart/screen/appkart_main_theme/index.dart';
// export 'package:appkart/screen/blog_theme/index.dart';
// export 'package:appkart/screen/cabbooking_theme/index.dart';
// export 'package:appkart/screen/chatting_theme/index.dart';
// export 'package:appkart/screen/ecommerce_theme/index.dart';
// export 'package:appkart/screen/fitness_theme/index.dart';
// export 'package:appkart/screen/furniture_theme/index.dart';
// export 'package:appkart/screen/grocery_theme/index.dart';
// export 'package:appkart/screen/hotel_booking_theme/index.dart';
// export 'package:appkart/screen/jewellery_theme/index.dart';
// export 'package:appkart/screen/learning_theme/index.dart';
// export 'package:appkart/screen/movie_theme/index.dart';
// export 'package:appkart/screen/pet_theme/index.dart';
// export 'package:appkart/screen/plant_theme/index.dart';
// export 'package:appkart/screen/salon_theme/index.dart';
export 'package:flutter/material.dart';
export 'package:flutter/services.dart';

export 'common/index.dart';

Session session = Session();
AppFonts appFonts = AppFonts();
NavigationClass route = NavigationClass();
AppArray appArray = AppArray();
AppCss appCss = AppCss();

AppTheme get appTheme => _appTheme;
AppTheme _appTheme = AppTheme.fromType(ThemeType.light);

/*ThemeService appColor(context) {
  final themeServices = Provider.of<ThemeService>(context, listen: false);
  return themeServices;
}*/
ThemeServiceState appColor(BuildContext context) {
  return context
      .read<ThemeServiceBloc>()
      .state; //The .state property in Flutter Bloc is used to access the current state of a BLoC (Business Logic Component). It represents the latest emitted state of a BLoC.
}

/*String language(context, text) {
  return AppLocalizations.of(context)!.translate(text);
}*/
String language(BuildContext context, String key) {
  return AppLocalizations.of(context)!.translate(key);
}

/*String getSymbolFromBloc(BuildContext context) {
  final currencyCode =
      context.select((LanguageChangeBloc bloc) => bloc.state.currencyCode);
  print("Jayshree ben:$currencyCode");
  return getCurrencySymbol(currencyCode);
}*/

String getCurrencySymbol(String currencyCode) {
  switch (currencyCode) {
    case 'USD':
      return '\$';
    case 'INR':
      return '₹';
    case 'EUR':
      return '€';
    case 'GBP':
      return '£';
    default:
      return currencyCode; // fallback
  }
}

/*Future<bool> isArabic(BuildContext context) async {
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  // guageCheck=sharedPreferences.getBool(session.currentLanguage) as String;
  if ((sharedPreferences.getBool(session.currentLanguage)) == "arabic") {
    return true;
  } else {
    return false;
  }
}*/
bool isArabic(BuildContext context) {
  return context.watch<LanguageChangeBloc>().state.isRTL;
}

/*String language(LanguageChangeState state, String key) {
  return AppLocalizations(state.locale).translate(key);
}*/
