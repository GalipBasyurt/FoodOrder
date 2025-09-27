import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_state.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/filter_bloc/filter_bloc.dart';
import 'package:food_order/config.dart';
import 'package:flutter/widgets.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_square_check_box_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class FilterWidget {
  Widget filterTypeUi(
    context, {
    Color? iconColor,
    checkFillContainerColor,
    btnColor,
    textColor,
  }) {
    final color = appColor(context).appTheme;
    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 1.7,
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(Sizes.s28),
                  topRight: Radius.circular(Sizes.s28),
                ),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  stops: [0.40, 0.3],
                  colors: [
                    appColor(context).appTheme.foodElementBgColor,
                    appColor(context).isDarkMode == false
                        ? color.white
                        : color.foodElementBgColor,
                  ],
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    icon: Image.asset(
                      isArabic(context)
                          ? eImageAssets.rightArrow
                          : eImageAssets.backArrow,
                      color: appColor(context).appTheme.darkText,
                      height: Sizes.s24,
                      width: Sizes.s24,
                    ),
                    onPressed: () => route.pop(context),
                  ),
                  TextWidgetsCommon(
                    text: language(context, appFonts.filter),
                    style: AppCss.metrophobicSemiBold20
                        .letterSpace(0.5)
                        .textColor(appColor(context).appTheme.foodDarkColor),
                  ),
                  SvgPicture.asset(
                    eSvgAssets.closeCircle,
                    color: appColor(context).isDarkMode == false
                        ? appTheme.black
                        : appTheme.white,
                  ).inkWell(onTap: () => route.pop(context)),
                ],
              ),
            ),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child:
                        BlocBuilder<FilterBloc, FilterState>(
                              builder: (context, filterState) {
                                return ListView.builder(
                                  itemCount: appArray
                                      .filterListData(context)
                                      .length,
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    bool isLastIndex =
                                        (index ==
                                        appArray
                                                .filterListData(context)
                                                .length -
                                            1);
                                    final isSelected =
                                        index == filterState.selectedIndex;
                                    var data = appArray.filterListData(
                                      context,
                                    )[index];
                                    return GestureDetector(
                                      onTap: () {
                                        final filterName = data["filterType"];
                                        context.read<FilterBloc>().add(
                                          FilterSelectedEvent(
                                            index,
                                            filterName,
                                          ),
                                        );
                                      },
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          TextWidgetsCommon(
                                            text: data["filterType"],
                                            style: AppCss.poppinsBold14
                                                .letterSpace(0.5)
                                                .textColor(
                                                  isSelected
                                                      ? color.foodDarkColor
                                                      : color.lightText,
                                                ),
                                          ).paddingOnly(
                                            bottom: isLastIndex
                                                ? Sizes.s30
                                                : Sizes.s0,
                                          ),
                                          if (!isLastIndex)
                                            Divider(
                                              color: color.black.withValues(
                                                alpha: 0.07,
                                              ),
                                            ).paddingSymmetric(
                                              vertical: Sizes.s16,
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                            )
                            .paddingOnly(top: Sizes.s10, left: Sizes.s20)
                            .decorated(color: color.foodElementBgColor)
                            .paddingOnly(bottom: Sizes.s10),
                  ),
                  Expanded(
                    flex: 3,
                    child: BlocBuilder<FilterBloc, FilterState>(
                      builder: (context, state) {
                        List<Map<String, dynamic>> selectedList = [];
                        final filterMap = {
                          language(context, appFonts.sortBy): appArray
                              .sortTypeFilterList(context),
                          language(context, appFonts.cuisineType): appArray
                              .cuisineTypeFilterList(context),
                          language(context, appFonts.priceRange): appArray
                              .priceRangeTypeFilterList(context),
                          language(context, appFonts.deliveryTime): appArray
                              .deliveryTimeTypeFilterList(context),
                          language(context, appFonts.ratings): appArray
                              .ratingTypeFilterList(context),
                          language(context, appFonts.offersDiscounts): appArray
                              .offerTypeFilterList(context),
                        };
                        selectedList =
                            filterMap[state.selectedFilterName] ??
                            appArray.sortTypeFilterList(context);
                        return filterTypeArrayUi(
                          context,
                          selectedList,
                          checkFillContainerColor: checkFillContainerColor,
                          iconColor: iconColor,
                          isMultiSelect: true,
                          state.selectedFilterName,
                        ).paddingOnly(top: Sizes.s10);
                      },
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BlocBuilder<AppearanceBloc, AppearanceState>(
                  builder: (context, state) {
                    return Expanded(
                      flex: 1,
                      child: CommanButton(
                        onTap: () {
                          context.read<AppearanceBloc>().add(ClearIndex());
                          route.pop(context);
                        },
                        text: appFonts.foodClearAll,
                        color: color.black,
                        style: AppCss.robotoRegular18.textColor(color.white),
                      ),
                    );
                  },
                ),
                HSpace(Sizes.s15),
                Expanded(
                  flex: 1,
                  child: CommanButton(
                    text: appFonts.apply,
                    color: btnColor,
                    textColor: textColor,
                  ).inkWell(onTap: () => route.pop(context)),
                ),
              ],
            ).padding(bottom: Sizes.s15, horizontal: Sizes.s20),
          ],
        ),
      ),
    );
  }

  Widget filterTypeArrayUi(
    context,
    List<Map<String, dynamic>> arrayList,
    String? selectedFilterName, {
    Color? iconColor,
    checkFillContainerColor,
    bool? isMultiSelect,
  }) {
    final color = appColor(context).appTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.builder(
            itemCount: arrayList.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.read<AppearanceBloc>().add(
                        SelectTheme(index, isMultiSelect: isMultiSelect!),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        BlocBuilder<AppearanceBloc, AppearanceState>(
                          builder: (context, state) {
                            final isSelected = isMultiSelect!
                                ? state.selectedIndexes.contains(index)
                                : state.selectedIndex == index;
                            return CommanSquareCheckBoxWidget(
                              onTap: () {
                                /* context
                                  .read<AppearanceBloc>()
                                  .add(SelectTheTheme(index));*/
                                context.read<AppearanceBloc>().add(
                                  SelectTheme(
                                    index,
                                    isMultiSelect: isMultiSelect,
                                  ),
                                );
                              },
                              isSelected: isSelected,
                              checkConWidth: Sizes.s16,
                              checkConHeight: Sizes.s16,
                              shape: BoxShape.rectangle,
                              iconColor: iconColor ?? color.black,
                              checkFillContainerColor:
                                  checkFillContainerColor ??
                                  color.foodPrimaryColor,
                              unSelectedConWidth: Sizes.s16,
                              unSelectedConHeight: Sizes.s16,
                            );
                          },
                        ),
                        TextWidgetsCommon(
                          text: language(
                            context,
                            arrayList[index]["filterType"],
                          ),
                          style: AppCss.metrophobicRegular14
                              .textHeight(1.5)
                              .letterSpace(0.5)
                              .textColor(
                                appColor(context).isDarkMode == false
                                    ? appTheme.groceryGrandTotalTextColor
                                    : appTheme.white.withValues(alpha: 0.5),
                              ),
                        ).paddingOnly(left: Sizes.s6),
                      ],
                    ),
                  ),
                  Divider(
                    color: color.white,
                    thickness: 0,
                  ).paddingSymmetric(vertical: Sizes.s3),
                ],
              );
            },
          ).paddingSymmetric(horizontal: Sizes.s10),
          if (selectedFilterName == language(context, appFonts.priceRange))
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidgetsCommon(
                  text: appFonts.custom,
                  style: AppCss.poppinsMedium14.letterSpace(0.5),
                ).padding(horizontal: Sizes.s10),
                rangeSliderUi(context),
              ],
            ),
        ],
      ),
    );
  }

  Widget rangeSliderUi(context, {Color? colors, textColor}) {
    final color = appColor(context).appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<FilterBloc, FilterState>(
          builder: (context, state) {
            return SliderTheme(
              data: SliderTheme.of(context).copyWith(
                valueIndicatorColor: colors ?? color.foodPrimaryColor,
                valueIndicatorTextStyle: TextStyle(
                  color: textColor ?? color.black, // Tooltip text color
                  fontWeight: FontWeight.bold,
                ),
                trackHeight: Sizes.s6, // Increase track height
                rangeThumbShape: RoundRangeSliderThumbShape(
                  enabledThumbRadius: Sizes.s6, // Smaller thumb
                  pressedElevation: Sizes.s4,
                ),
              ),
              child: RangeSlider(
                values: RangeValues(state.minPrice, state.maxPrice),
                min: 0,
                max: 1000,
                divisions: 200,
                activeColor: colors ?? color.foodPrimaryColor,
                inactiveColor: color.dividerClr,
                labels: RangeLabels(
                  'Rs.${state.minPrice.round()}',
                  'Rs.${state.maxPrice.round()}',
                ),
                onChanged: (rangeValues) {
                  context.read<FilterBloc>().add(
                    PriceRangeEvent(
                      minPrice: rangeValues.start,
                      maxPrice: rangeValues.end,
                    ),
                  );
                },
              ),
            );
          },
        ),
        Transform.translate(
          offset: Offset(Sizes.s0, -Sizes.s10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidgetsCommon(
                text: 'Rs.0',
                style: AppCss.poppinsMedium10
                    .letterSpace(0.5)
                    .textColor(
                      textColor ?? appColor(context).appTheme.lightText,
                    ),
              ),
              TextWidgetsCommon(
                text: 'Rs.1000',
                style: AppCss.poppinsMedium10
                    .letterSpace(0.5)
                    .textColor(
                      textColor ?? appColor(context).appTheme.lightText,
                    ),
              ),
            ],
          ),
        ).padding(horizontal: Sizes.s10),
      ],
    );
  }
}
