import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/comman_showDialog_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetAlert extends StatelessWidget {
  const AppkartWidgetAlert({super.key});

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
            title: appkartMainFont.widget3,
            subTitle: appkartMainFont.widget3Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  VSpace(Sizes.s90),
                  SvgPicture.asset(appkartMainSvgAssets.alertImg),
                  VSpace(Sizes.s25),
                  CommanButton(
                    color: appTheme.appkartBtnColor,
                    text: appkartMainFont.openAlert,
                    onTap: () {
                      CommanShowdialogWidget().show(
                        context,
                        appFonts.howFeeling,
                        appFonts.valueFeedback,
                        imageName: eImageAssets.feedbackImg,
                        appFonts.submitNow,
                        true,
                        colorBtn: appTheme.appkartBottomColor,
                        styleBtn: AppCss.robotoRegular18.textColor(
                          appTheme.white,
                        ),
                        Sizes.s100,
                        Sizes.s250,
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
