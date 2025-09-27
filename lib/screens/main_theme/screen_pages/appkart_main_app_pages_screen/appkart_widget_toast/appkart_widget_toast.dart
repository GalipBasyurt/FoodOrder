import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../config.dart';

class AppkartWidgetToast extends StatelessWidget {
  const AppkartWidgetToast({super.key});
  void showSuccessSnackBar(
    BuildContext context, {
    String? imageName,
    title,
    Color? borderColor,
    color,
  }) {
    final snackBar = SnackBar(
      content: Container(
        padding: EdgeInsets.all(Sizes.s10),
        decoration: BoxDecoration(
          color: color ?? Color(0xFFD8F6E4), // Light green background
          borderRadius: BorderRadius.circular(AppRadius.r10),
          border: Border.all(color: borderColor ?? appTheme.green, width: 1),
        ),
        child: Row(
          children: [
            SvgPicture.asset(imageName ?? appkartMainSvgAssets.tickCircle),
            SizedBox(width: 10),
            Expanded(
              child: TextWidgetsCommon(
                text: title ?? appkartMainFont.itemSuccessfullyAdded,
                style: AppCss.interMedium16.textColor(
                  appTheme.appkartHomeTitleColor,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).hideCurrentSnackBar(),
              child: Icon(Icons.close, color: appTheme.appkartHomeTitleColor),
            ),
          ],
        ),
      ),
      duration: Duration(seconds: 2),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    final double progress;
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget18,
            subTitle: appkartMainFont.multiPurposeApps,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommanButton(
                    color: appColor(context).isDarkMode == false
                        ? appTheme.appkartBtnColor
                        : appTheme.appkartTopAppBarColor,
                    style: AppCss.interMedium15.textColor(
                      appColor(context).isDarkMode == false
                          ? appTheme.blogNotificationTitleColor
                          : appTheme.white,
                    ),
                    text: appkartMainFont.successAlert,
                    onTap: () {
                      showSuccessSnackBar(context);
                    },
                  ).paddingOnly(bottom: Sizes.s15),
                  CommanButton(
                    color: appColor(context).isDarkMode == false
                        ? appTheme.appkartBtnColor
                        : appTheme.appkartTopAppBarColor,
                    style: AppCss.interMedium15.textColor(
                      appColor(context).isDarkMode == false
                          ? appTheme.blogNotificationTitleColor
                          : appTheme.white,
                    ),
                    text: appkartMainFont.errorAlert,
                    onTap: () {
                      showSuccessSnackBar(
                        context,
                        imageName: appkartMainSvgAssets.closeCircle,
                        title: appkartMainFont.productNotAvailable,
                        borderColor: appTheme.red,
                        color: appTheme.white,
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
