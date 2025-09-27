import 'package:food_order/widgets/theme_statusbar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:food_order/widgets/theme_statusbar.dart';

import '../../../../../../config.dart';

class FoodOrderDashboardScreen extends StatelessWidget {
  const FoodOrderDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    final List<Widget> screens = [
      HomeScreen(scaffoldKey: scaffoldKey),
      ApplyCouponScreen(
        appBarTitle: "${appFonts.offersFood}",
        backIconDisplay: false,
      ),
      AddCartDetailsScreen(
        appBarTitle: appFonts.cartTxt,
        backIconDisplay: false,
      ),
      ProfileScreen(),
    ];
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null && args.containsKey("tabIndex")) {
      Future.microtask(() {
        context.read<DashboardBloc>().add(TabSelectedEvent(args["tabIndex"]));
      });
    }
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final selectedIndex = state.selectedIndex;
        final appTheme = appColor(context).appTheme;
        return ThemedStatusBar(
          child: SafeArea(
            child: Scaffold(
              key: scaffoldKey,
              backgroundColor: appTheme.foodWhiteColor,
              endDrawer: DashboardWidget().drawerUi(context),
              body: screens[selectedIndex],
              bottomNavigationBar: Container(
                padding: EdgeInsets.only(top: Sizes.s5, bottom: Sizes.s3),
                decoration: BoxDecoration(
                  color: appTheme.foodBottomColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: appArray.bottomNavItems(context).map((item) {
                    final int index = item['index'];
                    final bool isSelected = index == selectedIndex;
                    return GestureDetector(
                      onTap: () => context.read<DashboardBloc>().add(
                        TabSelectedEvent(index),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            isSelected ? item["fillImage"] : item['image'],
                            width: Sizes.s25,
                            height: Sizes.s25,
                          ),
                          VSpace(Sizes.s5),
                          TextWidgetsCommon(
                            text: item['title'],
                            style: AppCss.metrophobicMedium14.textColor(
                              isSelected
                                  ? appTheme.darkText
                                  : appTheme.lightText,
                            ),
                          ),
                          VSpace(Sizes.s10),
                          Container(
                            height: Sizes.s2,
                            width: Sizes.s40,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? appTheme.foodPrimaryColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(AppRadius.r4),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
