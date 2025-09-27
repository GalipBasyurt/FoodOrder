import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';

import '../../../../../config.dart';

class AppkartMainWidget extends StatelessWidget {
  const AppkartMainWidget({super.key});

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
            title: appkartMainFont.widgetsScreens,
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
                    itemCount: appkartMainArray.widgetLists.length,
                    itemBuilder: (context, index) {
                      var data = appkartMainArray.widgetLists[index];
                      return GestureDetector(
                        onTap: () {
                          route.pushNamed(context, data["widgetRoute"]);
                        },
                        child: AppkartMainHomeWidget().widgetCommanUi(
                          context,
                          indexData: "${index + 1})",
                          title: data["widgetName"],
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
