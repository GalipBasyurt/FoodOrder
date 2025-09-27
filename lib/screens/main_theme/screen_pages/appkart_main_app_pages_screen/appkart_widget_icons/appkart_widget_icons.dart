import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';

import '../../../../../config.dart';

class AppkartWidgetIcons extends StatelessWidget {
  const AppkartWidgetIcons({super.key});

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
            title: appkartMainFont.widget7,
            subTitle: appkartMainFont.widget7Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemCount: appkartMainArray.iconLists.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: Sizes.s15,
                      mainAxisSpacing: Sizes.s15,
                      childAspectRatio: 1.9,
                    ),
                    itemBuilder: (context, index) {
                      final iconPath =
                          appkartMainArray.iconLists[index]["imageName"];
                      return Container(
                        height: Sizes.s52,
                        alignment: Alignment.center,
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
                        child: SvgPicture.asset(
                          iconPath,
                          color: appColor(context).isDarkMode == false
                              ? null
                              : appTheme.white,
                          height: Sizes.s24,
                          width: Sizes.s24,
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
