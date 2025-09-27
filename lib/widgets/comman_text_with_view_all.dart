import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanTextWithSeeAll extends StatelessWidget {
  final String? titleText;
  final TextStyle? titleTextStyle;
  final String? viewText;
  final TextStyle? viewTextColor;
  const CommanTextWithSeeAll({
    super.key,
    this.titleText,
    this.viewText,
    this.viewTextColor,
    this.titleTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: TextWidgetsCommon(
              text: language(context, titleText!),
              style:
                  titleTextStyle ??
                  AppCss.metrophobicSemiBold16
                      .textHeight(1.9)
                      .letterSpace(0.5)
                      .textColor(appColor(context).appTheme.foodDarkColor),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Flexible(
            child:
                TextWidgetsCommon(
                  text: language(context, viewText ?? appFonts.viewAll),
                  style:
                      viewTextColor ??
                      AppCss.metrophobicMedium13
                          .textHeight(1.3)
                          .letterSpace(0.5)
                          .textColor(
                            appColor(context).appTheme.foodPrimaryColor,
                          ),
                ).inkWell(
                  onTap: () {
                    if (titleText ==
                        language(context, appFonts.foodCategories)) {
                      route.pushNamed(
                        context,
                        routeName.allFoodCategoriesScreen,
                      );
                    } else if (titleText ==
                        language(context, appFonts.topDiscount)) {
                      route.pushNamed(
                        context,
                        routeName.topDiscountAllCategoryScreen,
                      );
                    } else if (titleText ==
                        language(context, appFonts.topBrandOffer)) {
                      route.pushNamed(
                        context,
                        routeName.topBrandsOfferAllScreen,
                      );
                    } else if (language(context, titleText!) ==
                        language(context, appFonts.todayOffer)) {
                      route.pushNamed(
                        context,
                        routeName.topBrandsOfferAllScreen,
                        arg: {"title": appFonts.todayOffer},
                      );
                    } else if (titleText ==
                        language(context, appFonts.featuredRestaurants)) {
                      route.pushNamed(
                        context,
                        routeName.restaurantsAllCategoryScreen,
                      );
                    }
                  },
                ),
          ),
        ],
      ),
    );
  }
}
