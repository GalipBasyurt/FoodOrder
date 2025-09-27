import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/appkart_main_app_pages_screen/appkart_widget_input/layout/appkart_input_widget.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/range_slider_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetRangeSlider extends StatelessWidget {
  const AppkartWidgetRangeSlider({super.key});
  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget13,
            subTitle: appkartMainFont.widget13Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppkartInputWidget().appkartTextUi(
                    title: appkartMainFont.pricingSlider1,
                    textColor: appColor(context).appTheme.appkartHomeTitleColor,
                  ),
                  Transform.scale(
                    scale: 1.15,
                    child: FilterWidget()
                        .rangeSliderUi(
                          context,
                          colors: appTheme.appkartBottomColor,
                          textColor: appTheme.white,
                        )
                        .padding(top: Sizes.s20, bottom: Sizes.s10),
                  ),
                  AppkartInputWidget().appkartTextUi(
                    title: appkartMainFont.pricingSlider2,
                    textColor: appColor(context).appTheme.appkartHomeTitleColor,
                  ),
                  Transform.scale(
                    scale: 1.16,
                    child: RangeSliderWidget(
                      activeColor: appTheme.appkartBottomColor,
                      valueIndicatorTextStyle: AppCss.nunitoSemiBold10
                          .textColor(appTheme.white),
                      circelColor: appTheme.appkartBottomColor,
                    ),
                  ).paddingOnly(top: Sizes.s20),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
