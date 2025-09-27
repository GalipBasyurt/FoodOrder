import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/emoji_bloc/emojibloc_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_richtext_widget.dart';
import 'package:food_order/widgets/comman_text_with_icon_right_side.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/rating_with_star_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class RestaurantsDetailsWidget {
  Widget bottomSheetUi(context, indexs, quantity, imageNames) {
    return BackdropFilter(
      filter: ImageFilter.blur(
        sigmaX: 1.5,
        sigmaY: 0.1,
        tileMode: TileMode.clamp,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(Sizes.s15),
                        topRight: Radius.circular(Sizes.s15),
                      ),
                      child: Image.asset(
                        imageNames,
                        width: double.infinity,
                        height: Sizes.s170,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommanTextWithIconRightSide(
                              titleTxt: 'Cooked Italian Pasta',
                              isImageDisplay: true,
                              imageName: eImageAssets.vegIcon,
                              imageHeight: Sizes.s13,
                              imageWidth: Sizes.s13,
                            ),
                            Row(
                              children: [
                                CommanRichtextWidget(
                                  titleTxt1: "\$18.00 / ",
                                  titleTxt2: "\$12.00",
                                ),
                                RatingWithStarWidgets(
                                  ratingText: "4.6",
                                  color: appColor(
                                    context,
                                  ).appTheme.foodElementBgColor,
                                ).paddingOnly(left: Sizes.s6),
                              ],
                            ),
                          ],
                        ),
                        CommanRemoveQuantityAddWidget(
                          indexData: indexs,
                          backColor: appColor(context).appTheme.foodWhiteColor,
                        ).height(Sizes.s32),
                      ],
                    ),
                    TextWidgetsCommon(
                      text: appFonts.detailsData,
                      style: AppCss.metrophobicRegular12
                          .textHeight(1.5)
                          .letterSpace(0.5)
                          .textColor(appColor(context).appTheme.lightText),
                    ).padding(top: Sizes.s8),
                    VSpace(Insets.i19),
                    TextWidgetsCommon(
                      text: appFonts.includeRequest,
                      style: AppCss.metrophobicSemiBold14
                          .textHeight(1.5)
                          .letterSpace(0.4)
                          .textColor(appColor(context).appTheme.darkText),
                    ).padding(bottom: Sizes.s8),
                    CommanTextFormFieldWidget(
                      hintText: appFonts.dontMake,
                      onChanged: (value) =>
                          context.read<HomeBloc>().add(SearchDataEvent(value)),
                      border: InputBorder.none,
                      keyboardType: TextInputType.multiline,
                      obscureText: false,
                      maxLines: 2,
                      readOnly: false,
                      color: appColor(context).isDarkMode == false
                          ? null
                          : appColor(context).appTheme.foodBottomColor,
                      hintStyle: AppCss.metrophobicRegular14
                          .letterSpace(0.3)
                          .textColor(
                            appColor(context).isDarkMode == false
                                ? appColor(context).appTheme.lightText
                                : appColor(context).appTheme.white,
                          ),
                      style: AppCss.metrophobicRegular14
                          .letterSpace(0.3)
                          .textColor(
                            appColor(context).isDarkMode == false
                                ? appColor(context).appTheme.lightText
                                : appColor(context).appTheme.white,
                          ),
                    ),
                  ],
                ).padding(all: Sizes.s15),
                VSpace(Insets.i10),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: RestaurantsDetailsWidget()
                      .bottomViewData(context)
                      .paddingOnly(bottom: Sizes.s10),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget bottomViewData(context, {btnName}) {
    return Container(
      height: Sizes.s78,
      margin: EdgeInsets.symmetric(horizontal: Sizes.s10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.r20)),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -3),
            blurRadius: 6,
            color: appColor(context).appTheme.black.withValues(alpha: 0.14),
          ),
        ],
        color: appTheme.furnitureDarkColor,
      ),
      padding: EdgeInsets.all(Sizes.s18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidgetsCommon(
                  text: "\$18.00",
                  style: AppCss.metrophobicBold16
                      .textHeight(1.1)
                      .textColor(appColor(context).appTheme.foodPrimaryColor),
                ),
                VSpace(Sizes.s2),
                TextWidgetsCommon(
                  text: language(context, appFonts.itemAdded2),
                  style: AppCss.metrophobicRegular12
                      .textHeight(1.7)
                      .letterSpace(0.4)
                      .textColor(appColor(context).appTheme.white),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child:
                CommanButton(
                  text: language(context, btnName ?? appFonts.viewCart),
                  borderRadius: BorderRadius.all(Radius.circular(AppRadius.r8)),
                  height: Sizes.s34,
                ).inkWell(
                  onTap: () {
                    btnName == language(context, appFonts.payNow)
                        ? route.pushNamed(
                            context,
                            routeName.paymentOptionScreen,
                          )
                        : route.pushNamed(
                            context,
                            routeName.addCartDetailsScreen,
                          );
                  },
                ),
          ),
        ],
      ),
    );
  }

  Widget emojiSelected(BuildContext context) {
    final emojiList = appArray.emojiImageList;
    return BlocBuilder<EmojiblocBloc, EmojiblocState>(
      builder: (context, state) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: emojiList.asMap().entries.map((entry) {
              final index = entry.key;
              final emojiPath = entry.value;
              final isSelected = index == state.selectedIndex;

              return GestureDetector(
                onTap: () {
                  context.read<EmojiblocBloc>().add(EmojiSelectedEvent(index));
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 50,
                      width: 50,
                      margin: EdgeInsets.symmetric(horizontal: Sizes.s5),
                      padding: EdgeInsets.all(Sizes.s10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? appTheme.foodPrimaryColor
                            : appTheme.groceryBorderColor,
                      ),
                      child: Center(
                        child: Image.asset(
                          emojiPath['emojiImage'],
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    isSelected
                        ? Positioned(
                            top: -10,
                            child: Image.asset(
                              eImageAssets.circleImageEffect,
                              height: 70,
                              width: 70,
                              fit: BoxFit.contain,
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
