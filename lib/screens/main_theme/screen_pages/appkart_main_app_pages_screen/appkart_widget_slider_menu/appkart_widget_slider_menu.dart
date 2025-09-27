import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetSliderMenu extends StatefulWidget {
  const AppkartWidgetSliderMenu({super.key});
  @override
  State<AppkartWidgetSliderMenu> createState() =>
      _AppkartWidgetSliderMenuState();
}

class _AppkartWidgetSliderMenuState extends State<AppkartWidgetSliderMenu> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String drawerType = "menu1";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      key: _scaffoldKey,
      //endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      drawer: {
        null: () => AppkartMainDrawerLayout().drawerUi(context),
        // "menu3": () => GroceryDashboardWidget().drawerUi(context),
        // "menu4": () => HotelDashboardWidget().drawerUi(context),
        // "menu5": () => BlogDashboardWidget().drawerUi(context),
        // "menu6": () => CabDrawerWidget().drawerUi(context),
        // "menu8": () =>
        //     PlantDashboardWidget().drawerUi(context, isPlantTheme: true),
        // "menu9": () =>
        //     PlantDashboardWidget().drawerUi(context, isPetTheme: true),
        // "menu10": () => FurnitureDrawerWidget().drawerUi(context),
      }[drawerType]?.call(),
      // endDrawer: drawerType == "menu1"
      //     ? DashboardWidget().drawerUi(context)
      //     : drawerType == "menu2"
      //     ? EdashboardWidget().drawerUi(context)
      //     : drawerType == "menu7"
      //     ? LearningDashboardWidget().drawerUi(context)
      //     : null,
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget15,
            subTitle: appkartMainFont.widget15Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...appkartMainArray.drawerButtons.map((item) {
                    Widget button = CommanButton(
                      color: appColor(context).isDarkMode == false
                          ? appTheme.appkartBtnColor
                          : appTheme.appkartTopAppBarColor,
                      style: AppCss.interMedium15.textColor(
                        appColor(context).isDarkMode == false
                            ? appTheme.blogNotificationTitleColor
                            : appTheme.white,
                      ),
                      text: item["text"],
                      onTap: () {
                        setState(() {
                          drawerType = item["drawerType"];
                        });
                        final scaffold = _scaffoldKey.currentState;
                        if (item["isEndDrawer"] == true) {
                          scaffold?.openEndDrawer();
                        } else {
                          scaffold?.openDrawer();
                        }
                      },
                    );
                    if (item["paddingTop"] == true ||
                        item["paddingBottom"] == true) {
                      return button.paddingOnly(
                        top: item["paddingTop"] == true ? Sizes.s15 : 0,
                        bottom: item["paddingBottom"] == true ? Sizes.s15 : 0,
                      );
                    } else {
                      return button;
                    }
                  }).toList(),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
