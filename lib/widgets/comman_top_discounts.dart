import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/food_restaurants_details/food_restaurants_details_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_read_more_text_widget.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/comman_text_with_icon_right_side.dart';
import 'package:food_order/widgets/image_with_text_widgets.dart';
import 'package:food_order/widgets/rating_with_star_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class CommanTopDiscounts extends StatelessWidget {
  final bool? isSelected;
  final bool? isRatingColor;
  final bool? isVegIcon;
  final bool? isAddToCart;
  final bool? isDeliveryAddress;
  final bool? isMyWishList;
  final bool? isVerticalList;
  final bool? isVegIconDisplay;
  final String? imageName;
  final String? title;
  final String? ratingText;
  final String? delivery;
  final String? minutsTxt;
  final String? firstPrice;
  final String? secondPrice;
  final String? readText;
  final int? indexData;
  final Color? ratingColor;
  //
  // final dynamic item;

  const CommanTopDiscounts({
    super.key,
    this.isSelected = false,
    this.isRatingColor = false,
    this.isVegIcon = false,
    this.isAddToCart = false,
    this.imageName,
    this.title,
    this.ratingText,
    this.delivery,
    this.minutsTxt,
    this.indexData,
    this.firstPrice,
    this.secondPrice,
    this.readText,
    this.isDeliveryAddress,
    this.isMyWishList,
    this.isVerticalList,
    this.isVegIconDisplay = false,
    this.ratingColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(Sizes.s15),
                        topRight: Radius.circular(Sizes.s15),
                      ),
                      child: Image.asset(
                        imageName!,
                        width: isVerticalList == true
                            ? double.infinity
                            : isSelected == true
                            ? double.infinity
                            : Sizes.s262,
                        height: isSelected == true ? Sizes.s95 : Sizes.s135,
                        fit: BoxFit.cover,
                      ),
                    ),
                    isMyWishList == true
                        ? Align(
                            alignment: Alignment.topRight,
                            child: Image.asset(
                              eImageAssets.heart,
                              height: Sizes.s48,
                              width: Sizes.s48,
                            ),
                          )
                        : SizedBox.shrink(),
                    isSelected == true
                        ? SizedBox.shrink()
                        : Positioned(
                            top: Sizes.s10,
                            left: Sizes.s11,
                            child:
                                Row(
                                      children: [
                                        TextWidgetsCommon(
                                          text: ratingText,
                                          style: AppCss.metrophobicBold12
                                              .textColor(appTheme.darkText),
                                        ),
                                        Image.asset(
                                          eImageAssets.star,
                                          height: Sizes.s12,
                                          width: Sizes.s12,
                                        ).paddingOnly(left: Sizes.s4),
                                      ],
                                    )
                                    .paddingSymmetric(
                                      horizontal: Sizes.s8,
                                      vertical: Sizes.s6,
                                    )
                                    .decorated(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(Sizes.s30),
                                      ),
                                      color: color.white,
                                    ),
                          ),
                  ],
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommanTextWithIconRightSide(
                          titleTxt: language(context, title!),
                          isImageDisplay: isVegIconDisplay ?? true,
                          imageName: eImageAssets.vegIcon,
                          imageHeight: Sizes.s13,
                          imageWidth: Sizes.s13,
                        ),
                        isSelected == true
                            ? RatingWithStarWidgets(
                                ratingText: language(context, ratingText!),
                                color:
                                    ratingColor ??
                                    (isRatingColor!
                                        ? color.foodRatingColors
                                        : color.foodRatingColors),
                              ).paddingOnly(right: Sizes.s15)
                            : SizedBox.shrink(),
                      ],
                    ),
                    isAddToCart == false
                        ? Row(
                            children: [
                              ImageWithTextWidgets(
                                imageName: eImageAssets.deliveryScooter,
                                textName: language(context, delivery!),
                                imageWidth: Sizes.s18,
                                imageHeight: Sizes.s14,
                                textStyle: AppCss.metrophobicRegular12
                                    .letterSpace(0.3)
                                    .textColor(appTheme.lightText),
                              ).padding(right: Sizes.s10),
                              ImageWithTextWidgets(
                                imageName: eImageAssets.timer,
                                textName: language(context, minutsTxt!),
                                imageWidth: Sizes.s14,
                                imageHeight: Sizes.s14,
                                textStyle: AppCss.metrophobicRegular12
                                    .letterSpace(0.3)
                                    .textColor(appTheme.lightText),
                              ),
                            ],
                          ).paddingOnly(bottom: Sizes.s12)
                        : SizedBox.shrink(),
                    isAddToCart == false
                        ? SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: BlocBuilder<HomeBloc, HomeState>(
                              builder: (context, state) {
                                return Row(
                                  children:
                                      (isSelected == true
                                              ? appArray.foodsLists
                                              : appArray.foodsLists.sublist(
                                                  0,
                                                  appArray.foodsLists.length -
                                                      1,
                                                ))
                                          .asMap()
                                          .entries
                                          .map((entry) {
                                            int list2Index = entry.key;
                                            String text = entry.value;
                                            bool isSelectedList2 =
                                                state
                                                    .selectedList2Items[indexData] ==
                                                list2Index;
                                            return GestureDetector(
                                              onTap: () {
                                                context.read<HomeBloc>().add(
                                                  SelectList2Item(
                                                    indexData!,
                                                    list2Index,
                                                  ),
                                                );
                                              },
                                              child:
                                                  TextWidgetsCommon(
                                                        text: language(
                                                          context,
                                                          text,
                                                        ),
                                                        style: AppCss
                                                            .metrophobicMedium12
                                                            .letterSpace(0.3)
                                                            .textColor(
                                                              color.lightText,
                                                            ),
                                                      )
                                                      .alignment(
                                                        Alignment.center,
                                                      )
                                                      .paddingSymmetric(
                                                        vertical: Sizes.s5,
                                                        horizontal: Sizes.s16,
                                                      )
                                                      .decorated(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              Sizes.s5,
                                                            ),
                                                        border: Border.all(
                                                          color: isSelectedList2
                                                              ? color
                                                                    .foodPrimaryColor
                                                              : color
                                                                    .foodElementBgColor,
                                                        ),
                                                        color:
                                                            appColor(
                                                                  context,
                                                                ).isDarkMode ==
                                                                false
                                                            ? color
                                                                  .foodElementBgColor
                                                            : color
                                                                  .foodRatingColors,
                                                      )
                                                      .paddingOnly(
                                                        right: Sizes.s6,
                                                      ),
                                            );
                                          })
                                          .toList(),
                                );
                              },
                            ),
                          ).paddingOnly(bottom: Sizes.s15)
                        : SizedBox.shrink(),
                    isAddToCart == true
                        ? CommanRichtextWidget(
                            titleTxt1: firstPrice ?? "\$18/",
                            titleTxt2: secondPrice ?? "\$12",
                          )
                        : SizedBox.shrink(),
                    isAddToCart == true
                        ? BlocBuilder<
                            FoodRestaurantsDetailsBloc,
                            FoodRestaurantsDetailsState
                          >(
                            builder: (context, stateData) {
                              int quantity =
                                  stateData.itemQuantities[indexData] ?? 0;
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child:
                                        CommanReadMoreTextWidget(
                                          readText:
                                              language(context, readText!) ??
                                              language(
                                                context,
                                                appFonts.detailsData,
                                              ),
                                          lessStyle: AppCss.metrophobicMedium12
                                              .textColor(appTheme.lightText),
                                          moreStyle: AppCss.metrophobicMedium12
                                              .textColor(appTheme.lightText),
                                        ).padding(
                                          right: Sizes.s16,
                                          bottom: Sizes.s6,
                                        ),
                                  ),
                                  HSpace(Sizes.s20),
                                  quantity == 0
                                      ? Expanded(
                                          flex: 0,
                                          child: GestureDetector(
                                            onTap: () => context
                                                .read<
                                                  FoodRestaurantsDetailsBloc
                                                >()
                                                .add(AddItem(indexData!)),
                                            child:
                                                Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        TextWidgetsCommon(
                                                          textAlign:
                                                              TextAlign.center,
                                                          text: language(
                                                            context,
                                                            appFonts.add,
                                                          ),
                                                          style: AppCss
                                                              .metrophobicSemiBold13
                                                              .textColor(
                                                                color
                                                                    .foodPrimaryColor,
                                                              ),
                                                        ),
                                                        Icon(
                                                          Icons.add,
                                                          color: color
                                                              .foodPrimaryColor,
                                                          size: Sizes.s20,
                                                        ).paddingOnly(
                                                          left: Sizes.s3,
                                                        ),
                                                      ],
                                                    )
                                                    .paddingSymmetric(
                                                      horizontal: Sizes.s10,
                                                      vertical: Sizes.s5,
                                                    )
                                                    .decorated(
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: color
                                                              .foodPrimaryColor
                                                              .withValues(
                                                                alpha: 0.1,
                                                              ),
                                                          blurRadius: 11,
                                                          offset: const Offset(
                                                            0,
                                                            2,
                                                          ),
                                                        ),
                                                      ],
                                                      border: Border.all(
                                                        color: color
                                                            .foodPrimaryColor,
                                                        width: Sizes.s1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            AppRadius.r5,
                                                          ),
                                                      color:
                                                          color.foodWhiteColor,
                                                    )
                                                    .paddingOnly(
                                                      right: Sizes.s16,
                                                      bottom: Sizes.s12,
                                                    ),
                                          ),
                                        )
                                      : CommanRemoveQuantityAddWidget(
                                          indexData: indexData,
                                          backColor: color.foodWhiteColor,
                                        ).paddingOnly(
                                          right: Sizes.s16,
                                          bottom: Sizes.s11,
                                        ),
                                ],
                              );
                            },
                          )
                        : SizedBox.shrink(),
                  ],
                ).paddingOnly(left: Sizes.s15),
              ],
            )
            .decorated(
              color: appColor(context).isDarkMode == false
                  ? color.foodWhiteColor
                  : color.foodElementBgColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(Sizes.s15),
                bottomRight: Radius.circular(Sizes.s15),
              ),
              boxShadow: [
                BoxShadow(
                  color: appColor(context).isDarkMode == false
                      ? Color.fromRGBO(211, 209, 216, 0.45)
                      : appTheme.darkText,
                  blurRadius: 30,
                  spreadRadius: 1,
                  offset: const Offset(15, 15),
                ),
              ],
            )
            .padding(bottom: Sizes.s15),
        isSelected == true
            ? SizedBox.shrink()
            : BlocBuilder<HomeBloc, HomeState>(
                buildWhen: (previous, current) =>
                    previous.likedItems != current.likedItems,
                builder: (context, state) {
                  bool isLiked = state.likedItems[indexData] ?? false;
                  return Positioned(
                    right: Sizes.s5,
                    top: Sizes.s108,
                    child: GestureDetector(
                      onTap: () {
                        context.read<HomeBloc>().add(LikeFoodEvent(indexData!));
                      },
                      child: Image.asset(
                        (isLiked == true)
                            ? eImageAssets.likeRed
                            : eImageAssets.heart,
                        height: Sizes.s58,
                        width: Sizes.s58,
                      ),
                    ),
                  );
                },
              ),
      ],
    );
  }
}
