import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/bloc/home_screen_bloc/ecommerce_home_bloc.dart';
import 'package:food_order/config.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/image_with_square_widgets.dart';
import 'package:food_order/widgets/image_with_text_widgets.dart';
import 'package:food_order/widgets/rating_with_star_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class HomeWidget {
  Widget foodCategoriesUi(context, index, isSelected, imageName, title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: Sizes.s80,
          width: Sizes.s85,
          decoration: BoxDecoration(
            color: appColor(context).appTheme.foodElementBgColor,
            borderRadius: BorderRadius.all(Radius.circular(AppRadius.r10)),
            border: Border.all(
              color: isSelected
                  ? appColor(context).appTheme.foodPrimaryColor
                  : appColor(context).appTheme.foodElementBgColor,
              width: isSelected ? 1.0 : 0,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: Sizes.s6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(imageName, fit: BoxFit.contain, height: Sizes.s40),
              VSpace(Sizes.s5),
              TextWidgetsCommon(
                text: title,
                style: AppCss.metrophobicMedium13
                    .letterSpace(0.5)
                    .textColor(appColor(context).appTheme.darkText),
              ),
            ],
          ),
        ).inkWell(
          onTap: () {
            final homeBloc = BlocProvider.of<HomeBloc>(context);
            homeBloc.add(SelectFoodCategories(index));
            route.pushNamed(
              context,
              routeName.foodCategoriesSearchOtherCategoriesScreen,
              arg: {"title": title},
            );
          },
        ),
      ],
    );
  }

  Widget featuaredRestaurantsUi(
    context,
    imageName,
    title,
    subDetails,
    ratingTxt,
    minutsTxt,
    kmTxt,
    orderTypes,
  ) {
    final color = appColor(context).appTheme;
    return Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppRadius.r10),
                    ),
                    child: Image.asset(
                      imageName ?? eImageAssets.theSoupFactory,
                      width: Sizes.s74,
                      height: Sizes.s74,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                HSpace(Sizes.s12),
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidgetsCommon(
                                text: title,
                                style: AppCss.metrophobicSemiBold14.letterSpace(
                                  0.5,
                                ),
                              ),
                              TextWidgetsCommon(
                                text: subDetails,
                                style: AppCss.metrophobicRegular12
                                    .letterSpace(0.5)
                                    .textColor(color.lightText),
                              ).padding(bottom: Sizes.s21, top: Sizes.s7),
                            ],
                          ),
                          RatingWithStarWidgets(
                            ratingText: ratingTxt,
                            color: appColor(context).appTheme.foodRatingColors,
                          ),
                        ],
                      ),
                      IntrinsicHeight(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                ImageWithTextWidgets(
                                  imageName: eImageAssets.timer,
                                  textName: minutsTxt,
                                  imageWidth: Sizes.s13,
                                  imageHeight: Sizes.s13,
                                  textStyle: AppCss.metrophobicRegular13
                                      .letterSpace(0.3)
                                      .textColor(color.foodDarkColor),
                                ),
                                VerticalDivider(
                                  color: color.lightText.withValues(
                                    alpha: 0.34,
                                  ),
                                  thickness: 1,
                                ),
                                ImageWithTextWidgets(
                                  imageName: eImageAssets.location,
                                  textName: kmTxt,
                                  imageWidth: Sizes.s13,
                                  imageHeight: Sizes.s13,
                                  textStyle: AppCss.metrophobicRegular13
                                      .letterSpace(0.3)
                                      .textColor(color.foodDarkColor),
                                ),
                              ],
                            ),
                            TextWidgetsCommon(
                              text: orderTypes.toString().toUpperCase(),
                              style: AppCss.minaBold10
                                  .letterSpace(0.5)
                                  .textColor(color.green),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        )
        .paddingAll(Sizes.s10)
        .inkWell(
          onTap: () =>
              route.pushNamed(context, routeName.foodRestaurantsDetailsScreen),
        )
        .decorated(
          boxShadow: [
            BoxShadow(
              color: color.boxShadowColor.withValues(alpha: 0.3),
              blurRadius: 10,
              spreadRadius: 1,
              offset: const Offset(0, 0),
            ),
          ],
          borderRadius: BorderRadius.circular(AppRadius.r13),
          color: appColor(context).isDarkMode == false
              ? color.foodWhiteColor
              : color.foodElementBgColor,
        );
  }

  Widget appBarUi(context) {
    final color = appColor(context).appTheme;
    return Builder(
      builder: (innerContext) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                ImageWithSquareWidgets(
                  image: eImageAssets.location,
                  backColor: color.foodPrimaryColor.withValues(alpha: 0.15),
                  cHeight: Sizes.s34,
                  cWidth: Sizes.s34,
                  radius: AppRadius.r6,
                  iHPaddingSize: Sizes.s5,
                  iVPaddingSize: Sizes.s5,
                ),
                HSpace(Insets.i12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        TextWidgetsCommon(
                          text: language(context, appFonts.homeTxt),
                          style: AppCss.metrophobicSemiBold16
                              .letterSpace(0.5)
                              .textHeight(1.3),
                        ).paddingOnly(right: Sizes.s4),
                        SvgPicture.asset(
                          eSvgAssets.downArrow,
                          width: Sizes.s22,
                          height: Sizes.s18,
                        ),
                      ],
                    ),
                    VSpace(Insets.i3),
                    TextWidgetsCommon(
                      text: language(context, appFonts.preston),
                      style: AppCss.metrophobicRegular14
                          .textHeight(1.3)
                          .letterSpace(0.5)
                          .textColor(color.lightText),
                    ).paddingOnly(right: Sizes.s4),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                Image.asset(
                  appColor(context).isDarkMode == false
                      ? eImageAssets.notificationTextIcon
                      : eImageAssets.darkNotificationTextIcon,
                  height: Sizes.s34,
                  width: Sizes.s34,
                ).inkWell(
                  onTap: () =>
                      route.pushNamed(context, routeName.notificationScreen),
                ),
                HSpace(Insets.i8),
                ImageWithCircleWidgets(
                  image: eImageAssets.menu,
                  imgColor: appColor(context).isDarkMode == false
                      ? appTheme.black
                      : appTheme.foodWhiteColor,
                  backColor: color.foodElementBgColor,
                  cHeight: Sizes.s34,
                  cWidth: Sizes.s34,
                  paddingSizeVertical: Sizes.s8,
                  paddingSizeHorizontal: Sizes.s7,
                ).inkWell(
                  onTap: () {
                    innerContext
                        .findAncestorStateOfType<ScaffoldState>()
                        ?.openEndDrawer();
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget featuredRestaurantsUi(context) {
    return ListView.builder(
      scrollDirection: Axis.vertical,
      padding: EdgeInsets.zero,
      itemCount: appArray.featuredRestaurantsList(context).length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        var data = appArray.featuredRestaurantsList(context)[index];
        return HomeWidget()
            .featuaredRestaurantsUi(
              context,
              data["image"],
              data["title"],
              data["subDetails"],
              data["ratingTxt"],
              data["minutsTxt"],
              data["kmTxt"],
              data["orderTypes"],
            )
            .paddingSymmetric(vertical: Sizes.s8);
      },
    ).paddingOnly(right: Sizes.s15);
  }

  Widget stayTypeUI(context, {Color? selectedColor}) {
    final color = appColor(context).appTheme;
    return BlocBuilder<EcommerceHomeBloc, EcommerceHomeState>(
      builder: (context, state) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: hotelArray.stayTypeList!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            bool isSelected = state.selectedIndexData == index;
            return Row(
              children: [
                GestureDetector(
                  onTap: () => context.read<EcommerceHomeBloc>().add(
                    TabSelectedData(index),
                  ),
                  child: Container(
                    height: Sizes.s38,
                    padding: EdgeInsets.symmetric(
                      horizontal: Sizes.s12,
                      vertical: Sizes.s8,
                    ),
                    margin: EdgeInsets.zero,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? selectedColor ?? color.hotelBookingPrimaryColor
                          : appColor(context).isDarkMode == false
                          ? color.hotelBookingElementBgColor
                          : color.hotelDarkModeColor,
                      borderRadius: BorderRadius.circular(AppRadius.r8),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          hotelArray.stayTypeList![index]["imageName"],
                          height: Sizes.s20,
                          width: Sizes.s20,
                          color: isSelected ? color.white : color.lightText,
                        ),
                        HSpace(Insets.i4),
                        TextWidgetsCommon(
                          text: hotelArray.stayTypeList![index]["stayType"],
                          style: AppCss.interRegular14.textColor(
                            isSelected ? color.white : color.lightText,
                          ),
                        ).alignment(Alignment.centerLeft),
                      ],
                    ),
                  ),
                ),
              ],
            ).padding(right: Sizes.s16);
          },
        ).height(Sizes.s40);
      },
    );
  }
}
