import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartWidgetLoader extends StatelessWidget {
  const AppkartWidgetLoader({super.key});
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
            title: appkartMainFont.widget9,
            subTitle: appkartMainFont.widget10Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GridView.builder(
                    itemCount: appkartMainArray.loaderLists.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: Sizes.s16,
                      mainAxisSpacing: Sizes.s16,
                      childAspectRatio: 1,
                    ),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.all(Sizes.s15),
                    itemBuilder: (context, index) {
                      var data = appkartMainArray.loaderLists[index];
                      return Container(
                        height: Sizes.s125,
                        padding: EdgeInsets.all(Sizes.s20),
                        decoration: CommanWidget()
                            .boxShadowRoundedCornerAppkartMain(
                              context,
                              borderColors:
                                  appColor(context).isDarkMode == false
                                  ? appTheme.white
                                  : appTheme.appkartTopAppBarColor,
                              colors: appColor(context).isDarkMode == false
                                  ? appTheme.white
                                  : appTheme.appkartTopAppBarColor,
                            ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              data["gifName"] ?? eCommerceGifAssets.eSuccess,
                              height: Sizes.s80,
                              width: Sizes.s80,
                            ),
                            VSpace(Insets.i7),
                            TextWidgetsCommon(
                              text: data["loaderName"],
                              style: AppCss.montserratMedium12.textColor(
                                appColor(
                                  context,
                                ).appTheme.appkartHomeTitleColor,
                              ),
                            ),
                          ],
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
