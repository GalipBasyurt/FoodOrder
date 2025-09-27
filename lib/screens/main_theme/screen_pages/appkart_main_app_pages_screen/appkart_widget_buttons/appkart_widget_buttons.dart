import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/chatting_comman_button_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartWidgetButtons extends StatelessWidget {
  const AppkartWidgetButtons({super.key});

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
            title: appkartMainFont.widget4,
            subTitle: appkartMainFont.multiPurposeApps,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  VSpace(Sizes.s15),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        appkartMainImageAssets.buttonPettern,
                        height: Sizes.s50,
                        width: MediaQuery.of(context).size.width,
                        fit: BoxFit.fill,
                      ),
                      TextWidgetsCommon(
                        text: appkartMainFont.withBackgroundPattern,
                        style: AppCss.interMedium16.textColor(appTheme.white),
                      ),
                    ],
                  ),
                  CommanButton(
                    text: appkartMainFont.radiusButton,
                    color: appTheme.appkartBottomColor,
                    style: AppCss.interMedium16.textColor(appTheme.white),
                  ).paddingSymmetric(vertical: Sizes.s20),
                  CommanButton(
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppRadius.r40),
                    ),
                    text: appkartMainFont.roundedButton,
                    color: appTheme.appkartBottomColor,
                    style: AppCss.interMedium16.textColor(appTheme.white),
                  ),
                  ChattingCommanButtonWidget(
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppRadius.r40),
                    ),
                    text: appkartMainFont.gradientButton,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        appColor(context).appTheme.appkartBottomColor,
                        Color.fromRGBO(205, 53, 154, 1),
                      ],
                    ),
                    style: AppCss.interMedium16.textColor(appTheme.white),
                  ).paddingSymmetric(vertical: Sizes.s20),
                  CommanButton(
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppRadius.r40),
                    ),
                    text: appkartMainFont.outlineButton,
                    color: appTheme.white,
                    border: Border.all(
                      color: appTheme.appkartBottomColor,
                      width: 1,
                    ),
                    style: AppCss.interMedium16.textColor(
                      appTheme.appkartBottomColor,
                    ),
                  ),
                  CommanButton(
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppRadius.r40),
                    ),
                    text: appkartMainFont.roundedOutlineButton,
                    color: appTheme.white,
                    border: Border.all(
                      color: appTheme.appkartBottomColor,
                      width: 1,
                    ),
                    style: AppCss.interMedium16.textColor(
                      appTheme.appkartBottomColor,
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
