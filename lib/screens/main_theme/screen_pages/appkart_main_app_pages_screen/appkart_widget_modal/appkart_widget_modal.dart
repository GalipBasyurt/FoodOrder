import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/plant_details_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetModal extends StatelessWidget {
  const AppkartWidgetModal({super.key});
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
            title: appkartMainFont.widget10,
            subTitle: appkartMainFont.widget10Subtitle,
          ),
          VSpace(Sizes.s20),
          // Expanded(
          //   child: SingleChildScrollView(
          //     child: Column(
          //       mainAxisAlignment: MainAxisAlignment.center,
          //       crossAxisAlignment: CrossAxisAlignment.center,
          //       children: [
          //         VSpace(Sizes.s90),
          //         SvgPicture.asset(appkartMainSvgAssets.imgModal),
          //         VSpace(Sizes.s25),
          //         CommanButton(
          //           color: appTheme.appkartBtnColor,
          //           text: appkartMainFont.openModal,
          //           onTap: () {
          //             showModalBottomSheet<void>(
          //               context: context,
          //               isScrollControlled: true,
          //               shape: RoundedRectangleBorder(
          //                 borderRadius: BorderRadius.vertical(
          //                   top: Radius.circular(AppRadius.r50),
          //                 ),
          //               ),
          //               builder: (BuildContext context) {
          //                 return PlantDetailsWidget().bottomFilterUi(
          //                   context,
          //                   colors: appTheme.appkartBottomColor,
          //                 );
          //               },
          //             );
          //           },
          //         ),
          //       ],
          //     ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
          //   ),
          // ),
        ],
      ),
    );
  }
}
