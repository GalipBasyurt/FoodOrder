import 'dart:ui';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/food_restaurants_details/food_restaurants_details_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_text_with_view_all.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/image_with_text_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class FoodRestaurantsDetailsScreen extends StatelessWidget {
  FoodRestaurantsDetailsScreen({super.key});

  final List<Widget> imageSliders = appArray.imageUrls.map((image) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomRight: Radius.circular(AppRadius.r20),
        bottomLeft: Radius.circular(AppRadius.r20),
      ),
      child: Image.asset(image, fit: BoxFit.cover, width: double.infinity),
    );
  }).toList();

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                BlocBuilder<
                  FoodRestaurantsDetailsBloc,
                  FoodRestaurantsDetailsState
                >(
                  builder: (context, state) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        CarouselSlider(
                          items: imageSliders,
                          options: CarouselOptions(
                            height: MediaQuery.of(context).size.height * 0.23,
                            autoPlay: true,
                            viewportFraction: 1.0,
                            onPageChanged: (index, reason) => context
                                .read<FoodRestaurantsDetailsBloc>()
                                .add(UpdateIndexEvent(index)),
                          ),
                        ),
                        Transform.translate(
                          offset: Offset(Sizes.s0, -Sizes.s60),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ImageWithCircleWidgets(
                                    image: isArabic(context)
                                        ? eImageAssets.rightArrow
                                        : eImageAssets.backArrow,
                                    imgColor: color.white.withValues(
                                      alpha: 0.8,
                                    ),
                                    backColor: color.white.withValues(
                                      alpha: 0.2,
                                    ),
                                    cHeight: Sizes.s34,
                                    cWidth: Sizes.s34,
                                    paddingSizeHorizontal: Sizes.s6,
                                    paddingSizeVertical: Sizes.s6,
                                  )
                                  .paddingOnly(left: Sizes.s14)
                                  .inkWell(onTap: () => route.pop(context)),
                              ImageWithCircleWidgets(
                                image: eImageAssets.searchIcon,
                                imgColor: color.white.withValues(alpha: 0.8),
                                backColor: color.white.withValues(alpha: 0.2),
                                cHeight: Sizes.s34,
                                cWidth: Sizes.s34,
                                paddingSizeHorizontal: Sizes.s8,
                                paddingSizeVertical: Sizes.s8,
                              ).paddingOnly(right: Sizes.s14),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: Sizes.s5,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(imageSliders.length, (
                              index,
                            ) {
                              bool isActive = state.currentIndex == index;
                              return Container(
                                margin: EdgeInsets.symmetric(horizontal: 2),
                                padding: EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: isActive
                                      ? Border.all(color: color.white, width: 1)
                                      : null,
                                ),
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 300),
                                  width: isActive ? Sizes.s8 : Sizes.s8,
                                  height: isActive ? Sizes.s8 : Sizes.s8,
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? color.white
                                        : color.white.withValues(alpha: 0.4),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidgetsCommon(
                          text: appFonts.theCozyCorner,
                          style: AppCss.metrophobicBold18
                              .letterSpace(0.5)
                              .textColor(appColor(context).appTheme.darkText),
                        ),
                        BlocBuilder<
                          FoodRestaurantsDetailsBloc,
                          FoodRestaurantsDetailsState
                        >(
                          builder: (context, state) {
                            return GestureDetector(
                              onTap: () => context
                                  .read<FoodRestaurantsDetailsBloc>()
                                  .add(SwitchOnData(!state.switchOn)),
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                width: 55,
                                height: 20,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: state.switchOn
                                      ? Colors.green
                                      : Colors.red,
                                ),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  //  This is IMPORTANT!
                                  children: [
                                    AnimatedPositioned(
                                      duration: Duration(milliseconds: 300),
                                      left: state.switchOn ? 28 : 0,
                                      right: state.switchOn ? 0 : 28,
                                      top: -14,
                                      //  Push out of track vertically
                                      bottom: -14,
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        padding: EdgeInsets.all(Sizes.s7),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: color.elementBg,
                                        ),
                                        child: Image.asset(
                                          state.switchOn
                                              ? eImageAssets.vegIcon
                                              : eImageAssets.nonVegIcon,
                                          width: 25,
                                          height: 25,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ).padding(
                      top: Sizes.s22,
                      bottom: Sizes.s10,
                      horizontal: Sizes.s15,
                    ),
                    Row(
                      children: [
                        ImageWithTextWidgets(
                          imageName: eImageAssets.star,
                          imageHeight: Sizes.s14,
                          imageWidth: Sizes.s14,
                          textStyle: AppCss.metrophobicMedium14.textColor(
                            appColor(context).appTheme.darkText,
                          ),
                          textName: "4.5",
                        ).padding(right: Sizes.s20),
                        ImageWithTextWidgets(
                          imageName: eImageAssets.deliveryScooter,
                          imageHeight: Sizes.s16,
                          imageWidth: Sizes.s16,
                          textStyle: AppCss.metrophobicMedium14
                              .letterSpace(0.3)
                              .textColor(appColor(context).appTheme.darkText),
                          textName: language(context, appFonts.free),
                        ).padding(right: Sizes.s20),
                        ImageWithTextWidgets(
                          imageName: eImageAssets.timer,
                          imageHeight: Sizes.s12,
                          imageWidth: Sizes.s12,
                          textStyle: AppCss.metrophobicMedium14
                              .letterSpace(0.3)
                              .textColor(appColor(context).appTheme.darkText),
                          textName: language(context, appFonts.mins),
                        ),
                      ],
                    ).paddingSymmetric(horizontal: Sizes.s15),
                    TextWidgetsCommon(
                      text: appFonts.restaurantDetailsTxt,
                      style: AppCss.metrophobicRegular12
                          .textHeight(1.8)
                          .letterSpace(0.5)
                          .textColor(color.lightText),
                    ).padding(
                      top: Sizes.s12,
                      bottom: Sizes.s25,
                      horizontal: Sizes.s15,
                    ),
                    CommanTextWithSeeAll(
                      titleText: appFonts.todayOffer,
                    ).paddingSymmetric(horizontal: Sizes.s15),
                    Transform.translate(
                      offset: Offset(-5, 0),
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: appArray.todayOfferList(context).length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return CommanTopBrandsOffer(
                            imageName: appArray.todayOfferList(
                              context,
                            )[index]['image'],
                            offerText: appArray.todayOfferList(
                              context,
                            )[index]['offer'],
                            price: appArray.todayOfferList(
                              context,
                            )[index]['price'],
                            imageHeight: Sizes.s90,
                            titleName: language(context, appFonts.todayOffer),
                            imageWidth: Sizes.s165,
                          ).padding(horizontal: Sizes.s5);
                        },
                      ).height(Sizes.s130),
                    ).paddingOnly(left: Sizes.s20),
                    VSpace(Insets.i12),
                    TextWidgetsCommon(
                      text: appFonts.recommended,
                      style: AppCss.metrophobicSemiBold15
                          .letterSpace(0.5)
                          .textHeight(1.9),
                    ).padding(bottom: Sizes.s16, horizontal: Sizes.s15),
                    BlocBuilder<
                          FoodRestaurantsDetailsBloc,
                          FoodRestaurantsDetailsState
                        >(
                          builder: (context, stateData) {
                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: appArray
                                  .topDiscountAddToCartList(context)
                                  .length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                int quantity =
                                    stateData.itemQuantities[index] ?? 0;
                                var e = appArray.topDiscountAddToCartList(
                                  context,
                                )[index];
                                return CommanTopDiscounts(
                                      indexData: index,
                                      isSelected: true,
                                      isVegIconDisplay: true,
                                      isAddToCart: true,
                                      imageName: e['image'],
                                      title: language(context, e['title']!),
                                      ratingText: e['ratingTxt'],
                                      firstPrice: e['firstPrice'],
                                      secondPrice: e['secondPrice'],
                                      readText: e['readMoreText'],
                                    )
                                    .padding(bottom: Sizes.s5)
                                    .inkWell(
                                      onTap: () {
                                        showModalBottomSheet<void>(
                                          context: context,
                                          isScrollControlled: true,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.vertical(
                                              top: Radius.circular(25),
                                            ),
                                          ),
                                          barrierColor: Colors.black.withValues(
                                            alpha: 0.85,
                                          ),
                                          enableDrag: true,
                                          isDismissible: true,
                                          builder: (BuildContext context) {
                                            return BackdropFilter(
                                              filter: ImageFilter.blur(
                                                sigmaX: 0,
                                                sigmaY: 1.2,
                                                tileMode: TileMode.clamp,
                                              ),
                                              child: RestaurantsDetailsWidget()
                                                  .bottomSheetUi(
                                                    context,
                                                    index,
                                                    quantity,
                                                    e['image'],
                                                  ),
                                            );
                                          },
                                        );
                                      },
                                    );
                              },
                            );
                          },
                        )
                        .paddingSymmetric(horizontal: Sizes.s15),
                  ],
                ),
              ],
            ),
          ),
          bottomNavigationBar: RestaurantsDetailsWidget()
              .bottomViewData(context)
              .paddingOnly(bottom: Sizes.s10),
        ),
      ),
    );
  }
}
