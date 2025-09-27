import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/appkart_main_app_pages_screen/appkart_widget_date_time_picker/layout/appkart_date_time_widget.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetDateTimePicker extends StatelessWidget {
  const AppkartWidgetDateTimePicker({super.key});
  @override
  Widget build(BuildContext context) {
    final ValueNotifier<DateTime?> selectedDate = ValueNotifier(null);
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget6,
            subTitle: appkartMainFont.widget6Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: ValueListenableBuilder<DateTime?>(
                valueListenable: selectedDate,
                builder: (context, date, _) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CommanButton(
                        color: appTheme.appkartBtnColor,
                        style: AppCss.interMedium15.textColor(
                          appTheme.blogNotificationTitleColor,
                        ),
                        text: appkartMainFont.openDatePicker,
                        onTap: () async {
                          DateTime? picked = await AppkartDateTimeWidget()
                              .datePicker(context, date);
                          if (picked != null) {
                            selectedDate.value = picked;
                            print("Selected Date: ${picked.toString()}");
                          }
                        },
                      ),
                      CommanButton(
                        color: appTheme.appkartBtnColor,
                        style: AppCss.interMedium15.textColor(
                          appTheme.blogNotificationTitleColor,
                        ),
                        text: appkartMainFont.openTimePicker,
                        onTap: () async {
                          TimeOfDay? pickedTime = await AppkartDateTimeWidget()
                              .timePicker(context, date);
                          if (pickedTime != null) {
                            print(
                              "Selected Time: ${pickedTime.format(context)}",
                            );
                          }
                        },
                      ).paddingSymmetric(vertical: Sizes.s12),
                      AppkartDateTimeWidget().TimeDatePicker(
                        context,
                        date,
                        selectedDate,
                      ),
                    ],
                  );
                },
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
