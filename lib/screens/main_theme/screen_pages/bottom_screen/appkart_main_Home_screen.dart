// import 'dart:developer';

import 'package:food_order/bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../config.dart';

class AppkartMainHomeScreen extends StatelessWidget {
  const AppkartMainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextWidgetsCommon(
              text: appFonts.appkart,
              style: AppCss.latoBold22.textColor(
                appColor(context).appTheme.ecommerceDarkColor,
              ),
            ).alignment(Alignment.center),
            VSpace(Insets.i10),
            /*  ListView.builder(
            shrinkWrap: true,
            itemCount: appArray.otherSettingMainLabels.length,
            itemBuilder: (context, index) {
              var data = appArray.otherSettingMainLabels[index];
              return Column(children: [
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        ImageWithCircleWidgets(
                                image: language(
                                    context, data["otherSettingImgName"]),
                                backColor: color.elementBg,
                                cHeight: Sizes.s35,
                                cWidth: Sizes.s35,
                                paddingSizeHorizontal: Sizes.s7,
                                paddingSizeVertical: Sizes.s7)
                            .padding(right: Sizes.s6),
                        TextWidgetsCommon(
                            text: language(context, data["otherSettingName"]),
                            style: AppCss.metrophobicMedium14
                                .textColor(color.darkText)),
                      ]),
                      BlocBuilder<OtherSettingBloc, OtherSettingState>(
                          builder: (context, state) {
                        bool isSwitchOn = state.switchStates[index] ?? false;
                        return BlocBuilder<ThemeServiceBloc, ThemeServiceState>(
                            builder: (context, themeState) {
                          final color = themeState.appTheme;
                          return FlutterSwitch(
                              width: Sizes.s40,
                              height: Sizes.s22,
                              toggleSize: Sizes.s15,
                              value: state.switchStates[index] ?? false,
                              borderRadius: Sizes.s15,
                              activeColor:
                                  color.foodPrimaryColor.withValues(alpha: 0.3),
                              inactiveColor:
                                  color.lightText.withValues(alpha: 0.3),
                              activeToggleColor: color.foodPrimaryColor,
                              inactiveToggleColor: color.lightText,
                              padding: AppRadius.r4,
                              onToggle: (value) async {
                                log("ladshkjlakdsj $value === $index");
                                if (index == 1) {
                                  context
                                      .read<ThemeServiceBloc>()
                                      .add(ToggleThemeEvent());
                                }
                                // Update the switch state for visual toggle
                                context.read<OtherSettingBloc>().add(
                                    ToggleSwitchEvent(
                                        index: index, value: value));
                              });
                        });
                      })
                    ]),
                if (index != appArray.otherSettingLabels.length - 1)
                  Divider(thickness: 1, color: color.dividerClr)
                      .paddingSymmetric(vertical: Sizes.s10)
              ]);
            }),*/
            VSpace(Insets.i10),
            ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              itemCount: appArray.themeLists.length,
              itemBuilder: (context, index) {
                var theme = appArray.themeLists[index];
                return TextWidgetsCommon(
                      text: language(context, theme["themeName"]),
                      style: AppCss.latoBold22.textColor(
                        appColor(context).isDarkMode == false
                            ? appColor(context).appTheme.ecommerceDarkColor
                            : color.black,
                      ),
                    )
                    .paddingSymmetric(
                      horizontal: Sizes.s15,
                      vertical: Sizes.s10,
                    )
                    .decorated(
                      color: appColor(context).appTheme.white,
                      border: Border.all(
                        color: appColor(context).appTheme.lightText,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppRadius.r8),
                      ),
                    )
                    .inkWell(
                      onTap: () {
                        context.read<DashboardBloc>().add(TabSelectedEvent(0));
                        route.pushNamed(
                          context,
                          appArray.themeLists[index]["themeRoute"],
                        );
                      },
                    )
                    .paddingSymmetric(vertical: Sizes.s8);
              },
            ),
          ],
        ).padding(horizontal: Sizes.s15, top: Sizes.s50),
      ),
    );
  }
}
