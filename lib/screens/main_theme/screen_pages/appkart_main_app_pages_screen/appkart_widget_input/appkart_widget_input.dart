import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/appkart_main_app_pages_screen/appkart_widget_input/layout/appkart_input_widget.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/auth_Widget.dart';
import 'package:food_order/widgets/auth_comman_widget.dart';
import 'package:food_order/widgets/furniture_auth_widget.dart';
import 'package:food_order/widgets/hotel_signin_signup_widget.dart';
import 'package:food_order/widgets/jewellery_auth_widget.dart';
import 'package:food_order/widgets/learning_auth_widget.dart';
import 'package:food_order/widgets/plant_auth_widget.dart';
import 'package:food_order/widgets/salon_auth_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetInput extends StatelessWidget {
  const AppkartWidgetInput({super.key});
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
            title: appkartMainFont.widget8,
            subTitle: appkartMainFont.widget8Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppkartInputWidget().appkartTextUi().paddingOnly(
                    bottom: Sizes.s5,
                  ),
                  AuthCommanWidget().loginTextFormFieldUI(context),
                  AppkartInputWidget()
                      .appkartTextUi(title: appkartMainFont.adaptiveLabelForm)
                      .paddingOnly(top: Sizes.s40, bottom: Sizes.s25),
                  AuthWidget().loginTextFormFieldUi(context),
                  AppkartInputWidget()
                      .appkartTextUi(
                        title: appkartMainFont.shadowWithBorderForm,
                      )
                      .paddingOnly(top: Sizes.s40, bottom: Sizes.s5),
                  HotelSigninSignupWidget().loginTextFormFieldUI(context),
                  AppkartInputWidget()
                      .appkartTextUi(title: appkartMainFont.shadowForm)
                      .paddingOnly(top: Sizes.s40, bottom: Sizes.s15),
                  LearningAuthWidget().loginTextFormFieldUI(context),
                  AppkartInputWidget()
                      .appkartTextUi(title: appkartMainFont.minimalForm)
                      .paddingOnly(top: Sizes.s40, bottom: Sizes.s15),
                  PlantAuthWidget().loginTextFormFieldUI(context),
                  AppkartInputWidget()
                      .appkartTextUi(title: appkartMainFont.borderForm)
                      .paddingOnly(top: Sizes.s40, bottom: Sizes.s15),
                  // JewelleryAuthWidget().loginTextFormFieldUI(context),
                  AppkartInputWidget()
                      .appkartTextUi(title: appkartMainFont.topAlignedLabelForm)
                      .paddingOnly(top: Sizes.s40, bottom: Sizes.s5),
                  // FurnitureAuthWidget().loginTextFormFieldUI(context),
                  AppkartInputWidget()
                      .appkartTextUi(title: appkartMainFont.roundedOutlineForm)
                      .paddingOnly(top: Sizes.s40, bottom: Sizes.s1),
                  // SalonAuthWidget().loginTextFormFieldUi(context),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
