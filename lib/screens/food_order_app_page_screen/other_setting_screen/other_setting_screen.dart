import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:food_order/bloc/comman_bloc/language_bloc/language_change_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/other_setting_bloc/other_setting_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/theme_service/theme_service_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class OtherSettingScreen extends StatelessWidget {
  final bool? isLanguageDisplay;

  const OtherSettingScreen({super.key, this.isLanguageDisplay});

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final Color radioColor = arguments?["radioColor"] ?? Colors.black;
    final Color backGroundColor = arguments?["darkModeBackgroundColor"] ?? null;
    final Color? fillCardColors = arguments?["fillCardColor"];
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : backGroundColor,
      appBar: CommanWidget().appBar(
        context,
        appFonts.otherSettings,
        backgroundColor: appColor(context).isDarkMode == false
            ? null
            : backGroundColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (isLanguageDisplay == true)
              CommanExpansionTileWidget<Map<String, String>>(
                image: eImageAssets.languageIcon,
                title: "Select Language",
                arrayList: appArray.languageLists(context),
                displayText: (val) => val['title'] ?? '',
                value: (val) => val['code'] ?? '',
                onTapItem: (selectedItem) {
                  final selectedLanguageCode = selectedItem['code'] ?? '';
                  context.read<LanguageChangeBloc>().add(
                    ChangeLocaleEvent(newLocale: selectedLanguageCode),
                  );
                },
              ),
            if (isLanguageDisplay == true)
              Divider(
                thickness: 1,
                color: color.dividerClr,
              ).padding(bottom: Sizes.s5),
            Column(
              children: [
                Theme(
                  data: Theme.of(context).copyWith(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    splashFactory: NoSplash.splashFactory,
                  ),
                  child: BlocBuilder<LanguageChangeBloc, LanguageChangeState>(
                    builder: (context, state) {
                      log("fillCardColors: $fillCardColors");
                      String? selectedCurrency = appArray.currencyList.first;
                      return StatefulBuilder(
                        builder: (context, setState) {
                          return CommanExpansionTileWidget<String>(
                            image: eImageAssets.currencyIcon,
                            title: language(context, appFonts.selectCurrency),
                            arrayList: appArray.currencyList,
                            displayText: (val) => val,
                            value: (val) => val,
                            unSelectedColorRadioBtn: appTheme.lightText,
                            selectedColorRadioBtn: radioColor,
                            selectedValue: selectedCurrency,
                            fillCardColor: appColor(context).isDarkMode == false
                                ? appTheme.white
                                : fillCardColors,
                            onTapItem: (val) {
                              print("Selected currency: $val");
                              setState(() {
                                selectedCurrency = val;
                              });
                              print("Selected currency: $val");
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
                Divider(
                  thickness: 1,
                  color: appColor(context).appTheme.dividerClr,
                ).padding(bottom: Sizes.s10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ImageWithCircleWidgets(
                          image: eImageAssets.moon,
                          //backColor: appTheme.elementBg,
                          backColor: appColor(context).isDarkMode == false
                              ? appTheme.elementBg
                              : fillCardColors,
                          imgColor: appColor(context).isDarkMode == false
                              ? appTheme.black
                              : color.white,
                          cHeight: Sizes.s35,
                          cWidth: Sizes.s35,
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
                              activeColor:
                                  radioColor.withValues(alpha: 0.3) ??
                                  colors.foodPrimaryColor.withValues(
                                    alpha: 0.3,
                                  ),
                              inactiveColor: colors.lightText.withValues(
                                alpha: 0.3,
                              ),
                              activeToggleColor:
                                  radioColor ?? colors.foodPrimaryColor,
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
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: appArray.otherSettingLabels.length,
                  itemBuilder: (context, index) {
                    var data = appArray.otherSettingLabels[index];
                    return Column(
                      children: [
                        Divider(
                          thickness: 1,
                          color: color.dividerClr,
                        ).paddingSymmetric(vertical: Sizes.s10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                ImageWithCircleWidgets(
                                  image: language(
                                    context,
                                    data["otherSettingImgName"],
                                  ),
                                  backColor:
                                      appColor(context).isDarkMode == false
                                      ? appTheme.elementBg
                                      : fillCardColors,
                                  imgColor:
                                      appColor(context).isDarkMode == false
                                      ? appTheme.black
                                      : color.white,
                                  cHeight: Sizes.s35,
                                  cWidth: Sizes.s35,
                                  paddingSizeHorizontal: Sizes.s7,
                                  paddingSizeVertical: Sizes.s7,
                                ).padding(right: Sizes.s6),
                                TextWidgetsCommon(
                                  text: language(
                                    context,
                                    data["otherSettingName"],
                                  ),
                                  style: AppCss.metrophobicMedium14.textColor(
                                    color.darkText,
                                  ),
                                ),
                              ],
                            ),
                            BlocBuilder<OtherSettingBloc, OtherSettingState>(
                              builder: (context, state) {
                                bool isSwitchOn =
                                    state.switchStates[index] ?? false;
                                return FlutterSwitch(
                                  width: Sizes.s40,
                                  height: Sizes.s22,
                                  toggleSize: Sizes.s15,
                                  value: state.switchStates[index] ?? false,
                                  borderRadius: Sizes.s15,
                                  activeColor:
                                      radioColor.withValues(alpha: 0.3) ??
                                      color.foodPrimaryColor.withValues(
                                        alpha: 0.3,
                                      ),
                                  inactiveColor: color.lightText.withValues(
                                    alpha: 0.3,
                                  ),
                                  activeToggleColor:
                                      radioColor ?? color.foodPrimaryColor,
                                  inactiveToggleColor: color.lightText,
                                  padding: AppRadius.r4,
                                  onToggle: (value) async {
                                    log("ladshkjlakdsj $value === $index");
                                    context.read<OtherSettingBloc>().add(
                                      ToggleSwitchEvent(
                                        index: index,
                                        value: value,
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ],
        ).paddingSymmetric(horizontal: Sizes.s20),
      ),
    );
  }
}
