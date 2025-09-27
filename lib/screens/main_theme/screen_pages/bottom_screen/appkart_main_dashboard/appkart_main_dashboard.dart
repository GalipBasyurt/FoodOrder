import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/main_dashboard/main_dashboard_bloc.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_screens/appkart_main_screens.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_widget/appkart_main_widget.dart';
import 'package:food_order/widgets/theme_statusbar.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_element/appkart_main_element.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/appkart_main_home.dart';

import '../../../../../config.dart';

class AppkartMainDashboard extends StatelessWidget {
  AppkartMainDashboard({super.key});

  final GlobalKey<ScaffoldState> appKartMainScaffoldKey =
      GlobalKey<ScaffoldState>();
  late final List<Widget> screens = [
    AppkartMainHome(appKartMainScaffoldKey: appKartMainScaffoldKey),
    AppkartMainElement(),
    AppkartMainScreens(),
    AppkartMainWidget(),
  ];

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return BlocBuilder<MainDashboardBloc, MainDashboardState>(
      builder: (context, state) {
        // print("Hello Sundaya===${state.selectedIndex}==${screens[0]}");
        return ThemedStatusBar(
          child: Scaffold(
            backgroundColor: appColor(context).isDarkMode == false
                ? null
                : appTheme.groceryDarkColor,
            key: appKartMainScaffoldKey,
            endDrawer: AppkartMainDrawerLayout().drawerUi(context),
            body: screens[state.selectedIndex],
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: appColor(context).isDarkMode == false
                    ? color.white
                    : appTheme.appkartTopAppBarColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(AppRadius.r10),
                  topLeft: Radius.circular(AppRadius.r10),
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.chattingSplashShadowColor.withValues(
                      alpha: 0.08,
                    ),
                    blurRadius: 17,
                    spreadRadius: 0,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  splashFactory: NoSplash.splashFactory,
                ),
                child: BottomNavigationBar(
                  backgroundColor: Colors.transparent,
                  currentIndex: state.selectedIndex,
                  onTap: (index) => context.read<MainDashboardBloc>().add(
                    MainTabSelectedEvent(index),
                  ),
                  type: BottomNavigationBarType.fixed,
                  elevation: 0,
                  selectedItemColor: color.appkartBottomColor,
                  unselectedItemColor: color.appkartUnselectedBottomColor,
                  selectedLabelStyle: AppCss.latoRegular12.textHeight(1.3),
                  unselectedLabelStyle: AppCss.latoRegular12.textHeight(1.3),
                  items: appkartMainArray.mainBottomNavItems.map((item) {
                    return BottomNavigationBarItem(
                      icon: SvgPicture.asset(
                        item['index'] == state.selectedIndex
                            ? item['imageFill']
                            : item['image'],
                        width: 25,
                        height: 25,
                      ).padding(horizontal: Sizes.s18, vertical: Sizes.s6),
                      label: language(context, item['title']),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/*class MainBottomNavigationBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final selectedIndex =
        context.select((MainDashboardBloc bloc) => bloc.state.selectedIndex);

    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: (index) =>
          context.read<MainDashboardBloc>().add(MainTabSelectedEvent(index)),
      items: appkartMainArray.mainBottomNavItems.map((item) {
        return BottomNavigationBarItem(
          icon: SvgPicture.asset(
            item['index'] == selectedIndex ? item['imageFill'] : item['image'],
            width: 25,
            height: 25,
          ).padding(horizontal: Sizes.s18, vertical: Sizes.s6),
          label: language(context, item['title']),
        );
      }).toList(),
    );
  }
}*/
