import 'dart:developer';
import 'dart:ui';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/comman_bloc/language_bloc/language_change_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/other_setting_bloc/other_setting_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/theme_service/theme_service_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class AppkartMainDrawerLayout {
  Widget drawerUi(context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: Sizes.s10, sigmaY: Sizes.s10),
      child: Drawer(
        width: MediaQuery.of(context).size.width / 1.4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Sizes.s0),
            bottomLeft: Radius.circular(Sizes.s0),
          ),
        ),
        child: SizedBox(
          height: double.infinity,
          width: MediaQuery.of(context).size.width * 0.75,
          child: Container(
            color: appColor(context).isDarkMode == false
                ? null
                : appTheme.groceryDarkColor,
            child: Column(
              children: [
                SvgPicture.asset(
                  appkartMainSvgAssets.appKartLogo,
                  height: Sizes.s50,
                  width: Sizes.s50,
                ),
                VSpace(Sizes.s20),
                /*ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemCount:
                              appkartMainArray.otherSettingMainLabels.length,
                          itemBuilder: (context, index) {
                            var data =
                                appkartMainArray.otherSettingMainLabels[index];
                            return Column(children: [
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(children: [
                                      ImageWithCircleWidgets(
                                              image: language(context,
                                                  data["otherSettingImgName"]),
                                              backColor: appTheme.elementBg,
                                              cHeight: Sizes.s35,
                                              cWidth: Sizes.s35,
                                              paddingSizeHorizontal: Sizes.s7,
                                              paddingSizeVertical: Sizes.s7)
                                          .padding(right: Sizes.s6),
                                      TextWidgetsCommon(
                                          text: language(context,
                                              data["otherSettingName"]),
                                          style: AppCss.metrophobicMedium14
                                              .textColor(appColor(context)
                                                          .isDarkMode ==
                                                      false
                                                  ? appTheme.darkText
                                                  : appTheme.white)),
                                    ]),
                                    BlocBuilder<OtherSettingBloc,
                                            OtherSettingState>(
                                        builder: (context, state) {

                                      bool isSwitchOn =
                                          state.switchStates[index] ?? false;
                                      return BlocBuilder<ThemeServiceBloc,
                                              ThemeServiceState>(
                                          builder: (context, themeState) {
                                        final colors = themeState.appTheme;
                                        return FlutterSwitch(
                                            width: Sizes.s40,
                                            height: Sizes.s22,
                                            toggleSize: Sizes.s15,
                                            value: state.switchStates[index] ??
                                                false,
                                            borderRadius: Sizes.s15,
                                            activeColor: colors.foodPrimaryColor
                                                .withValues(alpha: 0.3),
                                            inactiveColor: colors.lightText
                                                .withValues(alpha: 0.3),
                                            activeToggleColor:
                                                colors.foodPrimaryColor,
                                            inactiveToggleColor:
                                                colors.lightText,
                                            padding: AppRadius.r4,
                                            onToggle: (value) async {
                                              print("data hi$value");
                                              log("Switch $index toggled: $value");
                                              log("Theme isDarkMode drawer: ${themeState.isDarkMode}");
                                              if (index == 0) {
                                                context
                                                    .read<ThemeServiceBloc>()
                                                    .add(ToggleThemeEvent());
                                                context
                                                    .read<OtherSettingBloc>()
                                                    .add(ToggleSwitchEvent(
                                                        index: index,
                                                        value: value));

                                              }
                                            });
                                      });
                                    })
                                  ]),
                              if (index !=
                                  appArray.otherSettingLabels.length - 1)
                                Divider(
                                        thickness: 1,
                                        color: appTheme.dividerClr)
                                    .paddingSymmetric(vertical: Sizes.s10)
                            ]);
                          }),*/
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ImageWithCircleWidgets(
                          image: eImageAssets.moon,
                          backColor: appColor(context).isDarkMode == false
                              ? appTheme.elementBg
                              : appTheme.foodSettingColors,
                          cHeight: Sizes.s35,
                          cWidth: Sizes.s35,
                          imgColor: appColor(context).isDarkMode == false
                              ? appTheme.black
                              : appTheme.white,
                          paddingSizeHorizontal: Sizes.s7,
                          paddingSizeVertical: Sizes.s7,
                        ).padding(right: Sizes.s6),
                        TextWidgetsCommon(
                          text: language(context, appFonts.darkThemes),
                          style: AppCss.metrophobicMedium14.textColor(
                            appColor(context).isDarkMode == false
                                ? appTheme.darkText
                                : appTheme.white,
                          ),
                        ),
                      ],
                    ),
                    BlocBuilder<OtherSettingBloc, OtherSettingState>(
                      builder: (context, state) {
                        return BlocBuilder<ThemeServiceBloc, ThemeServiceState>(
                          builder: (context, themeState) {
                            final colors = themeState.appTheme;
                            return FlutterSwitch(
                              width: Sizes.s40,
                              height: Sizes.s22,
                              toggleSize: Sizes.s15,
                              value: themeState.isDarkMode == false
                                  ? false
                                  : true,
                              borderRadius: Sizes.s15,
                              activeColor: colors.foodPrimaryColor.withValues(
                                alpha: 0.3,
                              ),
                              inactiveColor: colors.lightText.withValues(
                                alpha: 0.3,
                              ),
                              activeToggleColor: colors.foodPrimaryColor,
                              inactiveToggleColor: colors.lightText,
                              padding: AppRadius.r4,
                              onToggle: (value) async {
                                print("data hi$value");
                                // log("Switch $ toggled: $value");
                                log(
                                  "Theme isDarkMode drawer: ${themeState.isDarkMode}",
                                );
                                context.read<ThemeServiceBloc>().add(
                                  ToggleThemeEvent(),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
                Theme(
                  data: Theme.of(context).copyWith(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    splashFactory: NoSplash.splashFactory,
                  ),
                  child: BlocBuilder<LanguageChangeBloc, LanguageChangeState>(
                    builder: (context, state) {
                      return CommanExpansionTileWidget<Map<String, String>>(
                        image: eImageAssets.languageIcon,
                        title: language(context, appFonts.selectLanguages),
                        arrayList: appArray.languageLists(context),
                        displayText: (val) => val['title'] ?? '',
                        value: (val) => val['code'] ?? '',
                        selectedValue: state.currentLanguage,
                        unSelectedColorRadioBtn: appTheme.lightText,
                        selectedColorRadioBtn: appTheme.appkartBottomColor,
                        imgColor: appColor(context).isDarkMode == false
                            ? appTheme.black
                            : appTheme.black,
                        fillCardColor: appColor(context).isDarkMode == false
                            ? appTheme.elementBg
                            : appTheme.foodSettingColors,
                        onTapItem: (selectedItem) {
                          final selectedLanguageCode =
                              selectedItem['code'] ?? '';
                          context.read<LanguageChangeBloc>().add(
                            ChangeLocaleEvent(newLocale: selectedLanguageCode),
                          );
                          print(
                            "Selected Language Code: $selectedLanguageCode",
                          );
                          print("Full Selected Map: $selectedItem");
                        },
                      );
                    },
                  ),
                ),
              ],
            ).padding(top: Sizes.s70, horizontal: Sizes.s20),
          ),
        ),
      ),
    );
  }
}
