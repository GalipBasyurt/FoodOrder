import 'package:food_order/bloc/home_screen_bloc/ecommerce_home_bloc.dart';
import 'package:food_order/bloc/hotel_home_bloc/hotel_home_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_text_with_text_widget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class HotelHomeWidget {
  Widget hotelSeeAll(context, title, {GestureTapCallback? onTap}) {
    return CommanTextWithTextWidget(
      title: title,
      styleLeft: AppCss.mulishBold18.textColor(
        appColor(context).isDarkMode == false
            ? appColor(context).appTheme.ecommerceDarkColor
            : appTheme.white,
      ),
      price: hotelFont.seeall,
      styleRight: AppCss.mulishMedium14.textColor(
        appTheme.hotelBookingPrimaryColor,
      ),
      onTap: onTap,
    );
  }

  Widget priceAndTypeUi(
    context,
    price,
    type, {
    TextStyle? priceStyle,
    TextStyle? typeStyle,
  }) {
    final color = appColor(context).appTheme;
    return Row(
      children: [
        TextWidgetsCommon(
          text: price,
          style:
              priceStyle ??
              AppCss.outfitRegular12.textHeight(1.5).textColor(color.white),
        ),
        TextWidgetsCommon(
          text: type,
          style:
              typeStyle ??
              AppCss.outfitRegular10.textHeight(1.8).textColor(color.white),
        ),
      ],
    );
  }

  Widget starAndRatingUi(
    context,
    rating, {
    TextStyle? ratingStyle,
    double? imageHeight,
    hSpace,
    imageWidth,
    Color? starColor,
  }) {
    return Row(
      children: [
        Image.asset(
          hotelImageAssets.hotelStarIcon,
          color: starColor,
          height: imageHeight ?? Sizes.s16,
          width: imageWidth ?? Sizes.s16,
        ),
        HSpace(hSpace ?? Insets.i5),
        TextWidgetsCommon(
          text: rating,
          style:
              ratingStyle ??
              AppCss.mulishBold12.textColor(appTheme.hotelTextColor),
        ),
      ],
    );
  }

  Widget topDestinationUi(
    context,
    indexData,
    imageName,
    title,
    subtitle,
    rating,
    price,
    type, {
    bool? isGridView,
  }) {
    final color = appColor(context).appTheme;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.bottomRight,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(Sizes.s15),
                topRight: Radius.circular(Sizes.s15),
              ),
              child: Image.asset(
                imageName,
                width: isGridView == true ? Sizes.s170 : Sizes.s262,
                height: isGridView == true ? Sizes.s145 : Sizes.s180,
                fit: BoxFit.cover,
              ),
            ),
            Container(
              width: isGridView == true ? Sizes.s170 : Sizes.s262,
              padding: EdgeInsets.only(
                left: Sizes.s12,
                right: Sizes.s12,
                top: Sizes.s12,
                bottom: Sizes.s8,
              ),
              decoration: CommanWidget().hotelBoxShadowRoundedCorner(
                context,
                borderColor: appColor(context).isDarkMode == false
                    ? null
                    : color.white.withValues(alpha: 0.10),
                colors: appColor(context).isDarkMode == false
                    ? null
                    : color.hotelDarkModeColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppRadius.r12),
                  bottomRight: Radius.circular(AppRadius.r12),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  VSpace(Insets.i8),
                  TextWidgetsCommon(
                    text: title,
                    style: AppCss.mulishSemiBold14
                        .textHeight(1.2)
                        .letterSpace(0.3)
                        .textColor(color.hotelHomeTitleColor),
                  ),
                  VSpace(Insets.i5),
                  Row(
                    //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        hotelImageAssets.hotelLocation,
                        height: Sizes.s14,
                        width: Sizes.s14,
                      ).padding(right: Sizes.s3),
                      Flexible(
                        child: TextWidgetsCommon(
                          text: subtitle,
                          overflow: isGridView == true
                              ? TextOverflow.ellipsis
                              : TextOverflow.visible,
                          maxLines: 1,
                          style: AppCss.mulishRegular12
                              .textHeight(1.7)
                              .textColor(color.hotelHomeLightColor),
                        ),
                      ),
                    ],
                  ),
                  VSpace(Sizes.s10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      HotelHomeWidget().priceAndTypeUi(
                        context,
                        price,
                        hotelFont.night,
                        priceStyle: isGridView == true
                            ? AppCss.mulishBold12.textColor(
                                color.hotelBookingPrimaryColor,
                              )
                            : AppCss.mulishBold14.textColor(
                                color.hotelBookingPrimaryColor,
                              ),
                        typeStyle: isGridView == true
                            ? AppCss.mulishBold12.textColor(
                                color.hotelHomeLightColor,
                              )
                            : AppCss.mulishBold13.textColor(
                                color.hotelHomeLightColor,
                              ),
                      ),
                      HotelHomeWidget()
                          .starAndRatingUi(
                            context,
                            rating,
                            ratingStyle: AppCss.mulishBold12.textColor(
                              color.hotelHomeTitleColor,
                            ),
                          )
                          .padding(right: Sizes.s4),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ).paddingOnly(right: isGridView == true ? Sizes.s0 : Sizes.s12),
        Positioned(
          bottom: isGridView == true ? Sizes.s106 : Sizes.s80,
          right: isGridView == true ? Sizes.s18 : Sizes.s32,
          child: BlocBuilder<HotelHomeBloc, HotelHomeState>(
            builder: (context, stateData) {
              bool isLikedData = stateData.wishItem[indexData] ?? false;
              return GestureDetector(
                onTap: () => context.read<HotelHomeBloc>().add(
                  WishListItemSelected(indexData),
                ),
                child: Container(
                  padding: EdgeInsets.all(Sizes.s6),
                  height: Sizes.s32,
                  width: Sizes.s32,
                  decoration: CommanWidget().hotelBoxShadowRoundedCorner(
                    context,
                    radius: AppRadius.r25,
                  ),
                  child: Image.asset(
                    (isLikedData == true)
                        ? hotelImageAssets.hotelLikeIcon
                        : hotelImageAssets.hotelDisLikeIcon,
                    height: Sizes.s20,
                    width: Sizes.s20,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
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

  Widget topDestinationUI(context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: hotelArray.hotelTopDestinationList.asMap().entries.map((
          entry,
        ) {
          int index = entry.key;
          var data = entry.value;
          return HotelHomeWidget()
              .topDestinationUi(
                context,
                index,
                data["imageName"],
                data["title"],
                data["subtitle"],
                data["rating"],
                data["price"],
                data["type"],
              )
              .padding(right: Sizes.s8); // spacing between items
        }).toList(),
      ).padding(left: Sizes.s20),
    );
  }
}
