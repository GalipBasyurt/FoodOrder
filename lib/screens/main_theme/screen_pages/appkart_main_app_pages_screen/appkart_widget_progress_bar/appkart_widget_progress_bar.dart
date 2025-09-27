import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/appkart_main_app_pages_screen/appkart_widget_input/layout/appkart_input_widget.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartWidgetProgressBar extends StatelessWidget {
  const AppkartWidgetProgressBar({super.key});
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
            title: appkartMainFont.widget11,
            subTitle: appkartMainFont.widget11Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidgetsCommon(
                    text: appkartMainFont.widget11,
                    style: AppCss.interMedium16.textColor(
                      appColor(context).appTheme.appkartHomeTitleColor,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.r20),
                    child: LinearProgressIndicator(
                      value: ((55 ?? 0) / 100).toDouble(),
                      backgroundColor: appTheme.learningDividerColor,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        appTheme.appkartBottomColor,
                      ),
                      minHeight: Sizes.s4,
                    ),
                  ).paddingSymmetric(vertical: Sizes.s10),
                  TextWidgetsCommon(
                    text: appkartMainFont.complete55,
                    style: AppCss.interMedium16.textColor(
                      appTheme.appkartUnselectedBottomColor,
                    ),
                  ),
                  TextWidgetsCommon(
                    text: appkartMainFont.withLabel,
                    style: AppCss.interMedium16.textColor(
                      appColor(context).appTheme.appkartHomeTitleColor,
                    ),
                  ).paddingOnly(top: Sizes.s30),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: Sizes.s15,
                        width: MediaQuery.of(context).size.width,
                        margin: EdgeInsets.only(top: 12.0, bottom: 2.0),
                        decoration: BoxDecoration(
                          color: appTheme.learningDividerColor,
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppRadius.r20),
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: 0.70,
                          heightFactor: 1.0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: appTheme.appkartBottomColor,
                              borderRadius: BorderRadius.all(
                                Radius.circular(AppRadius.r20),
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                          ),
                        ),
                      ).paddingSymmetric(vertical: Sizes.s10),
                      TextWidgetsCommon(
                        textAlign: TextAlign.center,
                        text: "75%",
                        style: AppCss.montserratMedium12.textColor(
                          appTheme.white,
                        ),
                      ).paddingOnly(top: Sizes.s11, right: Sizes.s100),
                    ],
                  ),
                  TextWidgetsCommon(
                    text: appkartMainFont.withStriped,
                    style: AppCss.interMedium16.textColor(
                      appColor(context).appTheme.appkartHomeTitleColor,
                    ),
                  ).paddingOnly(top: Sizes.s20, bottom: Sizes.s15),
                  AppkartInputWidget().stripedProgressBarUi(context),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
