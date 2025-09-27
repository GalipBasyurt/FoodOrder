import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';

import '../../../../../config.dart';

class AppkartMainScreensInner extends StatelessWidget {
  const AppkartMainScreensInner({super.key});
  @override
  Widget build(BuildContext context) {
    var data = ModalRoute.of(context)!.settings.arguments as Map;
    List<Map<String, dynamic>> subScreenList = data["subScreenList"];
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: "Movie Theme",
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
                    itemCount: subScreenList.length,
                    itemBuilder: (context, index) {
                      var data = subScreenList[index];
                      return GestureDetector(
                        onTap: () {
                          if (data.containsKey("screenRoute")) {
                            if (data["tabIndex"] != null) {
                              route.pushNamed(
                                context,
                                data["screenRoute"],
                                arg: data,
                              );
                            } else if (data["arg"] != null) {
                              route.pushNamed(
                                context,
                                data["screenRoute"],
                                arg: data["arg"],
                              );
                            } else {
                              route.pushNamed(context, data["screenRoute"]);
                            }
                          }
                        },
                        child: AppkartMainHomeWidget().widgetCommanUi(
                          context,
                          indexData: "${index + 1})",
                          title: data["screenName"],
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
