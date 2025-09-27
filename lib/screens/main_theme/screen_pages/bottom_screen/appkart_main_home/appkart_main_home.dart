import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';

import '../../../../../config.dart';

class AppkartMainHome extends StatelessWidget {
  final GlobalKey<ScaffoldState>? appKartMainScaffoldKey;
  const AppkartMainHome({super.key, this.appKartMainScaffoldKey});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppkartMainHomeWidget().appkartMainAppBar(context),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                VSpace(Sizes.s20),
                ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: appkartMainArray.mainThemeLists.length,
                  itemBuilder: (context, index) {
                    var data = appkartMainArray.mainThemeLists[index];
                    return Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(Sizes.s12),
                              height: Sizes.s62,
                              width: Sizes.s62,
                              decoration: BoxDecoration(
                                color: appColor(context).isDarkMode == false
                                    ? appTheme.white
                                    : appTheme.white.withValues(alpha: 0.13),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(AppRadius.r5),
                                ),
                              ),
                              child: SvgPicture.asset(
                                data["themeImage"] ??
                                    appkartMainSvgAssets.mainWidget,
                              ),
                            ),
                            HSpace(Sizes.s15),
                            AppkartMainHomeWidget().mainThemeDescription(
                              context,
                              data,
                            ),
                          ],
                        )
                        .padding(vertical: Sizes.s10, horizontal: Sizes.s10)
                        .decorated(
                          color: data["themeColor"] ?? appTheme.white,
                          border: Border.all(
                            color: data["themeBorderColor"],
                            width: 1,
                          ),
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppRadius.r8),
                          ),
                        )
                        .inkWell(
                          onTap: () {
                            context.read<DashboardBloc>().add(
                              TabSelectedEvent(0),
                            );
                            Navigator.pushNamed(context, data["themeRoute"]);
                          },
                        )
                        .paddingOnly(bottom: Sizes.s20);
                  },
                ),
              ],
            ).paddingSymmetric(horizontal: Sizes.s15),
          ),
        ),
      ],
    );
  }
}
