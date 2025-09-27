import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetActionSheet extends StatelessWidget {
  const AppkartWidgetActionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget2,
            subTitle: appkartMainFont.widget2Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  VSpace(Sizes.s90),
                  SvgPicture.asset(appkartMainSvgAssets.actionSheetImg),
                  VSpace(Sizes.s25),
                  CommanButton(
                    color: appTheme.appkartBtnColor,
                    text: appkartMainFont.openActionSheet,
                    onTap: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        barrierColor: Colors.black45,
                        builder: (BuildContext context) {
                          return FilterWidget().filterTypeUi(
                            context,
                            checkFillContainerColor:
                                appTheme.appkartBottomColor,
                            iconColor: appTheme.white,
                            btnColor: appTheme.appkartBottomColor,
                            textColor: appTheme.white,
                          );
                        },
                      );
                    },
                  ),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
