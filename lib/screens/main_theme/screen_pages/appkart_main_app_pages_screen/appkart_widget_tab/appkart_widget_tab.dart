import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartWidgetTab extends StatelessWidget {
  const AppkartWidgetTab({super.key});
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
            title: appkartMainFont.widget17,
            subTitle: appkartMainFont.widget17Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidgetsCommon(
                    text: appkartMainFont.withIconTab,
                    style: AppCss.interMedium16.textColor(
                      appColor(context).appTheme.appkartHomeTitleColor,
                    ),
                  ),
                  HomeWidget()
                      .stayTypeUI(
                        context,
                        selectedColor: appTheme.appkartBottomColor,
                      )
                      .paddingOnly(top: Sizes.s15, bottom: Sizes.s30),
                  TextWidgetsCommon(
                    text: appkartMainFont.minimalTab,
                    style: AppCss.interMedium16.textColor(
                      appTheme.appkartUnselectedBottomColor,
                    ),
                  ),
                  // BlogHomeWidget()
                  //     .chooseCategory(
                  //       context,
                  //       selectedColor: appTheme.appkartBottomColor,
                  //     )
                  //     .paddingOnly(top: Sizes.s15, bottom: Sizes.s30),
                  TextWidgetsCommon(
                    text: appkartMainFont.shadowTab,
                    style: AppCss.interMedium16.textColor(
                      appColor(context).appTheme.appkartHomeTitleColor,
                    ),
                  ).paddingOnly(bottom: Sizes.s15),
                  // LearningSearchWidget().tabSelectedUi(
                  //   selectedColor: appTheme.appkartBottomColor,
                  // ),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
