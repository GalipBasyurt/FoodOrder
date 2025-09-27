import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartMainScreens extends StatelessWidget {
  const AppkartMainScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.screens,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: appkartMainArray
                        .screenThemeLists(context)
                        .length,
                    itemBuilder: (context, index) {
                      var data = appkartMainArray.screenThemeLists(
                        context,
                      )[index];
                      return GestureDetector(
                        onTap: () => route.pushNamed(
                          context,
                          routeName.appkartMainScreensInner,
                          arg: {"subScreenList": data["themeInnerScreen"]},
                        ),
                        child: Container(
                          margin: EdgeInsets.only(bottom: Sizes.s15),
                          padding: EdgeInsets.symmetric(
                            vertical: Sizes.s11,
                            horizontal: Sizes.s14,
                          ),
                          decoration: CommanWidget()
                              .boxShadowRoundedCornerAppkartMain(
                                context,
                                borderColors:
                                    appColor(context).isDarkMode == false
                                    ? null
                                    : appTheme.appkartTopAppBarColor,
                                colors: appColor(context).isDarkMode == false
                                    ? appTheme.white
                                    : appTheme.appkartTopAppBarColor,
                              ),
                          child: Row(
                            children: [
                              SvgPicture.asset(data["themeImage"]),
                              HSpace(Sizes.s15),
                              Row(
                                children: [
                                  TextWidgetsCommon(
                                    text: data["themeName"],
                                    style: AppCss.interMedium16.textColor(
                                      appColor(context).isDarkMode == false
                                          ? appColor(
                                              context,
                                            ).appTheme.appkartHomeTitleColor
                                          : appTheme.white,
                                    ),
                                  ),
                                  TextWidgetsCommon(
                                    text:
                                        "  (${language(context, data["totalScreen"])})",
                                    style: AppCss.montserratMedium16.textColor(
                                      appTheme.appkartBottomColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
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
