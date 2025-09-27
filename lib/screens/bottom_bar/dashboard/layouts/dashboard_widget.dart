import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_state.dart';
import 'package:food_order/bloc/food_order_bloc/theme_service/theme_service_bloc.dart';
import 'package:food_order/config.dart';
import 'package:flutter/scheduler.dart';
import 'package:food_order/config.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_square_check_box_widget.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class DashboardWidget {
  Widget drawerUi(context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
      child: Drawer(
        width: MediaQuery.of(context).size.width / 1.6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Sizes.s0),
            bottomLeft: Radius.circular(Sizes.s0),
          ),
        ),
        child: SizedBox(
          height: double.infinity,
          width: MediaQuery.of(context).size.width * 0.75,
          child: Theme(
            data: Theme.of(context).copyWith(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Image.asset(
                        eImageAssets.peopleImage,
                        height: Sizes.s46,
                        width: Sizes.s46,
                      ).paddingOnly(right: Sizes.s6),
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidgetsCommon(
                            text: language(context, appFonts.savannahNguyen),
                            style: AppCss.metrophobicSemiBold14.letterSpace(
                              0.5,
                            ),
                          ),
                          TextWidgetsCommon(
                            text: language(context, appFonts.savanah3krank),
                            style: AppCss.metrophobicRegular10
                                .letterSpace(0.5)
                                .textColor(
                                  appColor(context).appTheme.lightText,
                                ),
                          ).paddingOnly(bottom: Sizes.s6, top: Sizes.s2),
                          TextWidgetsCommon(
                            text: language(context, appFonts.editProfile),
                            style: AppCss.metrophobicSemiBold10.copyWith(
                              color: appColor(
                                context,
                              ).appTheme.foodPrimaryColor,
                              decoration: TextDecoration.underline,
                              decorationStyle: TextDecorationStyle.solid,
                              decorationColor: appColor(
                                context,
                              ).appTheme.foodPrimaryColor,
                              decorationThickness: 2.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ).padding(left: Sizes.s15, top: Sizes.s60),
                Divider(
                  color: appColor(context).appTheme.dividerClr,
                  indent: Sizes.s20,
                  endIndent: Sizes.s10,
                ),
                ...appArray
                    .drawerItems(context)
                    .map(
                      (item) => listDrawerUi(
                        context,
                        item["iconPath"],
                        item["title"],
                        () {
                          if (item["bottomSheet"] == true) {
                            showModalBottomSheet<void>(
                              context: context,
                              isScrollControlled: true,
                              barrierColor: appTheme.black.withValues(
                                alpha: 0.7,
                              ),
                              builder: (BuildContext context) {
                                return appearanceBottomSheetUi(context);
                              },
                            );
                          } else if (item["route"] != null) {
                            route.pushNamed(
                              context,
                              item["route"],
                              arg: item["menuArguments"],
                            );
                          }
                        },
                      ),
                    ),
                Spacer(),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appColor(
                      context,
                    ).appTheme.foodPrimaryColor,
                    minimumSize: Size(double.infinity, Sizes.s50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r13),
                    ),
                  ),
                  onPressed: () {
                    route.pushNamed(context, routeName.signInScreen);
                  },
                  icon: Image.asset(
                    eImageAssets.logout,
                    height: Sizes.s24,
                    width: Sizes.s24,
                  ),
                  label: TextWidgetsCommon(
                    text: appFonts.foodlogout,
                    style: AppCss.robotoRegular18.textColor(
                      appColor(context).isDarkMode == false
                          ? appColor(context).appTheme.darkText
                          : appColor(context).appTheme.black,
                    ),
                  ),
                ).paddingAll(Sizes.s15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget listDrawerUi(context, imageName, title, VoidCallback? onTaps) {
    return ListTile(
      leading: ImageWithCircleWidgets(
        image: imageName,
        imgColor: appColor(context).isDarkMode == false
            ? appTheme.black
            : appTheme.white,
        backColor: appColor(context).isDarkMode == false
            ? appTheme.elementBg
            : appColor(context).appTheme.foodWhiteColor,
        cHeight: Sizes.s35,
        cWidth: Sizes.s35,
        paddingSizeHorizontal: Sizes.s6,
        paddingSizeVertical: Sizes.s6,
      ),
      title: TextWidgetsCommon(
        text: language(context, title),
        style: AppCss.metrophobicMedium14
            .letterSpace(0.8)
            .textColor(appColor(context).appTheme.foodDarkColor),
      ),
      onTap: onTaps,
    );
  }

  Widget appearanceBottomSheetUi(context) {
    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 2.5,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              VSpace(Sizes.s30),
              Transform.scale(
                scale: 1.04,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      isArabic(context)
                          ? eImageAssets.rightArrow
                          : eImageAssets.backArrow,
                      color: appColor(context).appTheme.darkText,
                      height: Sizes.s22,
                      width: Sizes.s22,
                    ).inkWell(onTap: () => route.pop(context)),
                    TextWidgetsCommon(
                      text: "filter",
                      style: AppCss.metrophobicSemiBold20
                          .letterSpace(0.5)
                          .textColor(appColor(context).appTheme.darkText),
                    ),
                    SvgPicture.asset(
                      eSvgAssets.closeCircle,
                      height: Sizes.s22,
                      width: Sizes.s22,
                      color: appColor(context).isDarkMode == false
                          ? appTheme.black
                          : appTheme.white,
                    ).inkWell(onTap: () => route.pop(context)),
                  ],
                ),
              ),
              VSpace(Insets.i14),
              ListView.builder(
                itemCount: appArray.appearanceList(context).length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  var data = appArray.appearanceList(context)[index];
                  return Column(
                    children: [
                      BlocBuilder<ThemeServiceBloc, ThemeServiceState>(
                        builder: (context, themeState) {
                          return BlocBuilder<AppearanceBloc, AppearanceState>(
                            builder: (context, state) {
                              return GestureDetector(
                                onTap: () {
                                  context.read<AppearanceBloc>().add(
                                    SelectTheme(index, isMultiSelect: false),
                                  );
                                  if (index == 0) {
                                    context.read<ThemeServiceBloc>().add(
                                      ToggleThemeEvent(),
                                    );
                                  } else if (index == 1) {
                                    if (!themeState.isDarkMode) {
                                      context.read<ThemeServiceBloc>().add(
                                        ToggleThemeEvent(),
                                      );
                                    }
                                  } else {
                                    SchedulerBinding
                                        .instance
                                        .window
                                        .platformBrightness;
                                  }
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextWidgetsCommon(
                                      text: data["themeName"],
                                      style: AppCss.metrophobicMedium14
                                          .letterSpace(0.5)
                                          .textHeight(1.5),
                                    ),
                                    BlocBuilder<
                                      AppearanceBloc,
                                      AppearanceState
                                    >(
                                      builder: (context, state) {
                                        return CommanSquareCheckBoxWidget(
                                          onTap: () {
                                            context.read<AppearanceBloc>().add(
                                              SelectTheme(
                                                index,
                                                isMultiSelect: false,
                                              ),
                                            );
                                            if (index == 0) {
                                              context
                                                  .read<ThemeServiceBloc>()
                                                  .add(ToggleThemeEvent());
                                            } else if (index == 1) {
                                              if (!themeState.isDarkMode) {
                                                context
                                                    .read<ThemeServiceBloc>()
                                                    .add(ToggleThemeEvent());
                                              }
                                            } else {
                                              context.read<ThemeServiceBloc>().add(
                                                SetThemeModeEvent(
                                                  ThemeMode.system,
                                                ),
                                              ); // It will recalculate brightness

                                              /*MediaQuery.of(context)
                                                            .platformBrightness ==
                                                        Brightness.light;
                                                    log("Theme Devoice :${MediaQuery.of(context).platformBrightness == Brightness.light}");*/
                                            }
                                          },
                                          isSelected:
                                              state.selectedIndex == index,
                                          checkConWidth: Sizes.s16,
                                          checkConHeight: Sizes.s16,
                                          shape: BoxShape.rectangle,
                                          iconColor: appColor(
                                            context,
                                          ).appTheme.black,
                                          checkFillContainerColor: appColor(
                                            context,
                                          ).appTheme.foodPrimaryColor,
                                          unSelectedConWidth: Sizes.s16,
                                          unSelectedConHeight: Sizes.s16,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                      if (index != appArray.appearanceList(context).length - 1)
                        Divider(
                          color: appColor(context).appTheme.dividerClr,
                        ).paddingSymmetric(vertical: Sizes.s10),
                    ],
                  );
                },
              ).paddingOnly(top: Sizes.s10),
              CommanButton(text: appFonts.savePreference)
                  .inkWell(onTap: () => route.pop(context))
                  .paddingOnly(top: Sizes.s20, bottom: Sizes.s15),
            ],
          ).padding(bottom: Sizes.s15, horizontal: Sizes.s20),
        ),
      ),
    );
  }
}
