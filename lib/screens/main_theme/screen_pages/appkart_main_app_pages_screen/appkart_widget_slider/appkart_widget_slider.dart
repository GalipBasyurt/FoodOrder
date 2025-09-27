import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/appkart_main_app_pages_screen/appkart_widget_slider/layout/appkart_slider_widget.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/hotel_choose_room_widget.dart';
import 'package:food_order/widgets/infinite_image_slider.dart';

import '../../../../../config.dart';

class AppkartWidgetSlider extends StatelessWidget {
  const AppkartWidgetSlider({super.key});
  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget16,
            subTitle: appkartMainFont.widget16Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppkartSliderWidget().foodOrderSlider(context),
                  VSpace(Sizes.s15),
                  HotelChooseRoomWidget().sliderWithIndicatorUi(
                    context,
                    hotelArray.imageUrlsData.map((image) {
                      return HotelChooseRoomWidget().imageData(context, image);
                    }).toList(),
                    hotelArray.imageUrlsData.length,
                    5.0,
                    activeSize: Size(17, 4),
                    imageHeight: 0.23,
                    spceingBetweenDot: 0.5,
                  ),
                  VSpace(Sizes.s15),
                  SizedBox(height: 415, child: InfiniteImageSlider()),
                  VSpace(Sizes.s15),
                  AppkartSliderWidget().plantSlider(context),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
