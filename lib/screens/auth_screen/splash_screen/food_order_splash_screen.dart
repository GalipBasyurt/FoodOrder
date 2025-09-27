import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class FoodOrderSplashScreen extends StatelessWidget {
  const FoodOrderSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) {
            return route.pop(context);
          }
          route.pushReplacementNamed(context, routeName.appkartMainDashboard);
        },
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(eImageAssets.foodOrderBg),
              fit: BoxFit.fill,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              VSpace(Sizes.s28),
              CommanButton(
                text: language(context, appFonts.takeService),
                style: AppCss.metrophobicMedium18.textColor(appTheme.darkText),
              ).inkWell(
                onTap: () =>
                    route.pushReplacementNamed(context, routeName.signInScreen),
              ),
              TextWidgetsCommon(
                    text: language(context, appFonts.skip),
                    style: AppCss.metrophobicSemiBold18.textColor(
                      appColor(context).appTheme.white,
                    ),
                  )
                  .inkWell(
                    onTap: () => route.pushNamed(
                      context,
                      routeName.appkartMainDashboard,
                    ),
                  )
                  .paddingOnly(top: Sizes.s23),
            ],
          ).padding(horizontal: Sizes.s20, bottom: Sizes.s55),
        ),
      ),
    );
  }
}
