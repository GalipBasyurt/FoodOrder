import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_state.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/payment_option_bloc/payment_option_bloc.dart';
import 'package:food_order/config.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_square_check_box_widget%20copy.dart';
import 'package:food_order/widgets/commonRadioBtn.dart';
import 'package:food_order/widgets/hotel_aboveSpDottedLineGapBeforeSp_widget.dart';
import 'package:food_order/widgets/hotel_comman_button_widget.dart';
import 'package:food_order/widgets/hotel_details_widget.dart';
import 'package:food_order/widgets/range_slider_widget.dart';
import 'package:food_order/widgets/rating_with_star_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class HotelTopDestinationWidget {
  Widget sortUi(context) {
    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 1.87,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              VSpace(Sizes.s15),
              HotelDetailsWidget().titleText(context, hotelFont.sortBy),
              HotelAbovespdottedlinegapbeforespWidget(
                aboveSp: Insets.i25,
                beforeSp: Insets.i25,
              ),
              BlocBuilder<PaymentOptionBloc, PaymentOptionState>(
                builder: (context, sData) {
                  return ListView.builder(
                    itemCount: hotelArray.sortList.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      var selectedData = sData.selectedOption == index;
                      return Column(
                        children: [
                          Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        hotelArray.sortList[index]["imageName"],
                                        color: selectedData == true
                                            ? appColor(context).isDarkMode ==
                                                      false
                                                  ? appTheme.darkText
                                                  : appTheme.white
                                            : appTheme.lightText,
                                      ).padding(right: Sizes.s8),
                                      TextWidgetsCommon(
                                        text: hotelArray
                                            .sortList[index]["titleName"],
                                        style: selectedData == true
                                            ? AppCss.mulishRegular15
                                                  .textHeight(1.5)
                                                  .textColor(
                                                    appColor(
                                                              context,
                                                            ).isDarkMode ==
                                                            false
                                                        ? appColor(context)
                                                              .appTheme
                                                              .ecommerceDarkColor
                                                        : appTheme.white,
                                                  )
                                            : AppCss.mulishRegular15
                                                  .textHeight(1.5)
                                                  .textColor(
                                                    appTheme.lightText,
                                                  ),
                                      ),
                                    ],
                                  ),
                                  CommonRadioBtn(
                                    onTap: () => context
                                        .read<PaymentOptionBloc>()
                                        .add(SelectPaymentOption(index)),
                                    isSelected: selectedData,
                                    unSelectedColor:
                                        appColor(context).isDarkMode == false
                                        ? null
                                        : appTheme.white,
                                    isSelectedColor:
                                        appTheme.hotelBookingPrimaryColor,
                                  ),
                                ],
                              )
                              .padding(
                                horizontal: Sizes.s16,
                                vertical: Sizes.s14,
                              )
                              .decorated(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(AppRadius.r6),
                                ),
                                border: Border.all(
                                  color: selectedData == true
                                      ? appTheme.hotelBookingPrimaryColor
                                      : appTheme.hotelSortByColor,
                                ),
                              )
                              .padding(bottom: Sizes.s15),
                        ],
                      );
                    },
                  );
                },
              ).paddingOnly(top: Sizes.s10),
              HotelCommanButtonWidget(text: hotelFont.apply)
                  .inkWell(onTap: () => route.pop(context))
                  .paddingOnly(top: Sizes.s15),
            ],
          ).padding(bottom: Sizes.s20, horizontal: Sizes.s20),
        ),
      ),
    );
  }

  Widget hotelFilterUi(
    context, {
    String? title,
    rangeSliderTitle,
    secondTitle,
    fourTitle,
    bool? isPlantTheme,
    Color? activeColor,
    circelColor,
    resetBtnColor,
    startRatingColor,
    checkFillContainerColor,
    TextStyle? valueIndicatorTextStyle,
    checkBoxNameStyle,
    List<Map<String, dynamic>>? list,
    Widget? buttonUi,
    categoriesUi,
    dividerUi,
  }) {
    final color = appColor(context).appTheme;
    int selectedIndex = -1;
    return SizedBox(
      width: double.infinity,
      height: isPlantTheme == true
          ? MediaQuery.of(context).size.height / 1.60
          : MediaQuery.of(context).size.height / 1.5,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              isPlantTheme == true ? VSpace(Sizes.s15) : VSpace(Sizes.s15),
              HotelDetailsWidget()
                  .titleText(
                    context,
                    title ?? hotelFont.filter,
                    isPlantTheme: isPlantTheme,
                  )
                  .alignment(Alignment.center),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  dividerUi ??
                      HotelAbovespdottedlinegapbeforespWidget(
                        aboveSp: Insets.i20,
                        beforeSp: Insets.i15,
                      ).padding(right: Sizes.s20),
                  HotelDetailsWidget().titleText(
                    context,
                    rangeSliderTitle ?? hotelFont.guestDetails,
                    isPlantTheme: isPlantTheme,
                  ),
                  Transform.scale(
                    scale: 1.16,
                    child:
                        RangeSliderWidget(
                          activeColor: activeColor,
                          valueIndicatorTextStyle: valueIndicatorTextStyle,
                          circelColor: circelColor,
                        ).padding(
                          top: Sizes.s20,
                          bottom: Sizes.s5,
                          right: Sizes.s20,
                        ),
                  ),
                  HotelDetailsWidget().titleText(
                    context,
                    secondTitle ?? hotelFont.propertyType,
                    isPlantTheme: isPlantTheme,
                  ),
                  categoriesUi ??
                      HomeWidget()
                          .stayTypeUI(context)
                          .padding(top: Sizes.s10, bottom: Sizes.s20),
                  HotelDetailsWidget().titleText(
                    context,
                    hotelFont.starRating,
                    isPlantTheme: isPlantTheme,
                  ),
                  StatefulBuilder(
                    builder: (context, setState) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(5, (index) {
                            bool isSelected = selectedIndex == index;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child:
                                  RatingWithStarWidgets(
                                        ratingText: "${5 - index}",
                                        radius: AppRadius.r60,
                                        imageHeight: Sizes.s18,
                                        imageWidth: Sizes.s18,
                                        paddingHorizontal: Sizes.s12,
                                        textStyle: AppCss.interMedium18
                                            .textColor(
                                              isSelected
                                                  ? appTheme.white
                                                  : appColor(
                                                          context,
                                                        ).isDarkMode ==
                                                        false
                                                  ? appColor(context)
                                                        .appTheme
                                                        .ecommerceDarkColor
                                                  : appTheme.white,
                                            ),
                                        color: isSelected
                                            ? startRatingColor ??
                                                  appTheme
                                                      .hotelBookingPrimaryColor
                                            : appColor(context).isDarkMode ==
                                                  false
                                            ? appTheme
                                                  .hotelBookingElementBgColor
                                            : appTheme.hotelDarkModeColor,
                                      )
                                      .width(Sizes.s64)
                                      .height(Sizes.s38)
                                      .padding(right: Sizes.s8),
                            );
                          }),
                        ).padding(top: Sizes.s10, bottom: Sizes.s20),
                      );
                    },
                  ),
                  HotelDetailsWidget().titleText(
                    context,
                    fourTitle ?? hotelFont.facilities,
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(
                        (list ?? hotelArray.facilityList).length,
                        (index) {
                          final item = (list ?? hotelArray.facilityList)[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  BlocBuilder<AppearanceBloc, AppearanceState>(
                                    builder: (context, state) {
                                      return CommanSquareCheckBoxWidget(
                                        onTap: () =>
                                            context.read<AppearanceBloc>().add(
                                              SelectTheme(
                                                index,
                                                isMultiSelect: false,
                                              ),
                                            ),
                                        isSelected:
                                            state.selectedIndex == index,
                                        checkConWidth: Sizes.s20,
                                        checkConHeight: Sizes.s18,
                                        shape: BoxShape.rectangle,
                                        iconColor: appColor(
                                          context,
                                        ).appTheme.white,
                                        checkFillColor:
                                            appColor(context).isDarkMode ==
                                                false
                                            ? appTheme
                                                  .hotelBookingElementBgColor
                                            : appTheme.darkText,
                                        borderColor:
                                            appColor(context).isDarkMode ==
                                                false
                                            ? appTheme
                                                  .hotelBookingElementBgColor
                                            : appTheme.darkText,
                                        checkFillContainerColor:
                                            checkFillContainerColor ??
                                            appTheme.hotelBookingPrimaryColor,
                                        unSelectedConWidth: Sizes.s20,
                                        unSelectedConHeight: Sizes.s18,
                                      );
                                    },
                                  ).padding(right: Sizes.s8),
                                  TextWidgetsCommon(
                                    text: item["titleName"],
                                    style:
                                        checkBoxNameStyle ??
                                        AppCss.interRegular16
                                            .textHeight(1.5)
                                            .textColor(
                                              appColor(context).isDarkMode ==
                                                      false
                                                  ? appTheme.ecommerceDarkColor
                                                  : appTheme.white,
                                            ),
                                  ),
                                ],
                              ),
                            ],
                          ).paddingOnly(right: Sizes.s16);
                        },
                      ),
                    ),
                  ).paddingOnly(top: Sizes.s10),
                  VSpace(Insets.i30),
                ],
              ).padding(left: Sizes.s20),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s20,
                  vertical: Sizes.s12,
                ),
                decoration: BoxDecoration(
                  color: appColor(context).isDarkMode == false
                      ? color.white
                      : appTheme.hotelDarkModeColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: HotelCommanButtonWidget(
                        text: hotelFont.reset,
                        borderColor: appColor(context).isDarkMode == false
                            ? Colors.white
                            : resetBtnColor ?? appTheme.hotelDarkModeColor,
                        style: AppCss.mulishMedium14.textColor(
                          appColor(context).isDarkMode == false
                              ? appColor(context).appTheme.ecommerceDarkColor
                              : appTheme.white,
                        ),
                        color: appColor(context).isDarkMode == false
                            ? Colors.white
                            : resetBtnColor ?? appTheme.hotelDarkModeColor,
                      ).inkWell(onTap: () => route.pop(context)),
                    ),
                    HSpace(Sizes.s10),
                    Expanded(
                      flex: 1,
                      child:
                          buttonUi ??
                          HotelCommanButtonWidget(
                            text: hotelFont.applyfilter,
                            style: AppCss.montserratMedium16.textColor(
                              color.white,
                            ),
                          ).inkWell(onTap: () => route.pop(context)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
