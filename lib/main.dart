import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/emoji_bloc/emojibloc_bloc.dart';
import 'package:food_order/common/languages/language_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'config.dart';
import 'widgets/theme_statusbar.dart';

import 'bloc/food_order_bloc/theme_service/theme_service_bloc.dart';
import 'bloc/comman_bloc/language_bloc/language_change_bloc.dart';
import 'bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'bloc/food_order_bloc/auth_bloc/allow_location/allow_location_bloc.dart';
import 'bloc/food_order_bloc/bottom_bloc/filter_bloc/filter_bloc.dart';
import 'bloc/food_order_bloc/bottom_bloc/payment_option_bloc/payment_option_bloc.dart';
import 'bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_bloc.dart';
import 'bloc/food_order_bloc/app_pages_bloc/food_restaurants_details/food_restaurants_details_bloc.dart';
import 'bloc/food_order_bloc/app_pages_bloc/tracking_location/tracking_location_bloc.dart';
import 'bloc/food_order_bloc/app_pages_bloc/add_new_address_bloc/add_new_address_bloc.dart';
import 'bloc/food_order_bloc/app_pages_bloc/other_setting_bloc/other_setting_bloc.dart';
import 'bloc/main_dashboard/main_dashboard_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SharedPreferences>(
      future: SharedPreferences.getInstance(),
      builder: (context, snapData) {
        if (!snapData.hasData) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        final sharedPreferences = snapData.data!;

        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => ThemeServiceBloc(sharedPreferences)),
            BlocProvider(
              create: (_) => LanguageChangeBloc(
                sharedPreferences: sharedPreferences,
                languageHelper: LanguageHelper(),
              ),
            ),
            BlocProvider(create: (_) => AllowLocationBloc()),
            BlocProvider(create: (_) => HomeBloc()),
            BlocProvider(create: (_) => DashboardBloc()),
            BlocProvider(create: (_) => FilterBloc()),
            BlocProvider(create: (_) => PaymentOptionBloc()),
            BlocProvider(create: (_) => AppearanceBloc()),
            BlocProvider(create: (_) => TrackingLocationBloc()),
            BlocProvider(create: (_) => AddNewAddressBloc()),
            BlocProvider(create: (_) => FoodRestaurantsDetailsBloc()),
            BlocProvider(create: (_) => OtherSettingBloc()),
            BlocProvider(create: (_) => MainDashboardBloc()),
            BlocProvider(create: (_) => EmojiblocBloc()),
          ],
          child: BlocBuilder<ThemeServiceBloc, ThemeServiceState>(
            builder: (context, themeState) {
              return BlocBuilder<LanguageChangeBloc, LanguageChangeState>(
                builder: (context, languageState) {
                  log("Theme isDarkMode: ${themeState.isDarkMode}");
                  return ThemedStatusBar(
                    child: SafeArea(
                      child: MaterialApp(
                        title: appFonts.appkart,
                        debugShowCheckedModeBanner: false,
                        theme: AppTheme.fromType(ThemeType.light).themeData,
                        darkTheme: AppTheme.fromType(ThemeType.dark).themeData,
                        themeMode: themeState.themeMode,
                        locale: languageState.locale,
                        localizationsDelegates: const [
                          AppLocalizations.delegate,
                          AppLocalizationDelagate(),
                          GlobalMaterialLocalizations.delegate,
                          GlobalWidgetsLocalizations.delegate,
                          GlobalCupertinoLocalizations.delegate,
                        ],
                        supportedLocales: appArray.localList,
                        initialRoute: routeName.foodLoaderScreen,
                        routes: appRoute.route,
                        onUnknownRoute: (settings) {
                          return MaterialPageRoute(
                            builder: (context) => const SignInScreen(),
                          );
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

@override
Widget build(BuildContext context) {
  return const Scaffold(body: Center(child: CircularProgressIndicator()));
}
