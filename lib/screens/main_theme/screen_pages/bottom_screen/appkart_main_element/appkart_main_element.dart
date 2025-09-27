import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartMainElement extends StatelessWidget {
  const AppkartMainElement({super.key});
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
            title: appkartMainFont.elementsPages,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: appkartMainArray.mainElementLists.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: Sizes.s16,
                      crossAxisSpacing: Sizes.s16,
                      childAspectRatio:
                          MediaQuery.of(context).size.height / Sizes.s1070,
                    ),
                    itemBuilder: (context, index) {
                      var data = appkartMainArray.mainElementLists[index];
                      return Container(
                        padding: EdgeInsets.only(
                          top: Sizes.s12,
                          bottom: Sizes.s8,
                          left: Sizes.s12,
                          right: Sizes.s4,
                        ),
                        width: Sizes.s170,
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: Sizes.s45,
                              height: Sizes.s45,
                              decoration: BoxDecoration(
                                color: appTheme.appkartBottomColor.withValues(
                                  alpha: 0.1,
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(AppRadius.r6),
                                ),
                              ),
                              padding: EdgeInsets.all(Sizes.s6),
                              child: SvgPicture.asset(data["imageName"]),
                            ),
                            VSpace(Sizes.s12),
                            TextWidgetsCommon(
                              text: language(context, data["title"]),
                              style: AppCss.interMedium16.textColor(
                                appColor(
                                  context,
                                ).appTheme.appkartHomeTitleColor,
                              ),
                            ),
                            VSpace(Sizes.s6),
                            TextWidgetsCommon(
                              text: language(context, data["subTitle"]),
                              style: AppCss.interRegular14
                                  .textHeight(1.4)
                                  .textColor(
                                    appTheme.appkartUnselectedBottomColor,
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
