import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class NotificationEmptyScreen extends StatelessWidget {
  final Color? btnColor;

  const NotificationEmptyScreen({super.key, this.btnColor});

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? color.white
          : appTheme.foodSettingColors,
      appBar: CommanWidget().appBar(
        context,
        language(context, appFonts.notification),
        backgroundColor: appColor(context).isDarkMode == false
            ? color.white
            : appTheme.foodSettingColors,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Image.asset(
            eImageAssets.notificationEmpty,
          ).paddingOnly(right: Sizes.s40, left: Sizes.s40),
          TextWidgetsCommon(
            text: appFonts.noNotificationFound,
            textAlign: TextAlign.center,
            style: AppCss.metrophobicBold18,
          ).paddingOnly(bottom: Sizes.s15, top: Sizes.s88),
          TextWidgetsCommon(
            text: appFonts.currentlyNoNotification,
            textAlign: TextAlign.center,
            style: AppCss.metrophobicRegular14
                .textColor(appTheme.lightText)
                .textHeight(1.4),
          ).paddingSymmetric(horizontal: Sizes.s14),
          VSpace(Insets.i35),
          CommanButton(
            text: appFonts.backToHome,
            onTap: () =>
                route.pushNamed(context, routeName.foodOrderDashboardScreen),
          ),
          VSpace(Insets.i100),
        ],
      ).paddingSymmetric(horizontal: Sizes.s20),
    );
  }
}
