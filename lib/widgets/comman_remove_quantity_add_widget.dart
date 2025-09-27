import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/food_restaurants_details/food_restaurants_details_bloc.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class CommanRemoveQuantityAddWidget extends StatelessWidget {
  final int? indexData;
  final Color? borderColor;
  final Color? backColor;
  final Color? imagePlusMinusColor;
  final Color? quantityColor;
  final TextStyle? quantityStyle;
  final bool? isVerticalDividerDisplay;
  final double? borderRadius;
  final double? iconMinusSize, iconPlusSize;
  final List<BoxShadow>? boxShadows;

  const CommanRemoveQuantityAddWidget({
    super.key,
    this.indexData,
    this.borderColor,
    this.backColor,
    this.quantityColor,
    this.imagePlusMinusColor,
    this.quantityStyle,
    this.isVerticalDividerDisplay = false,
    this.borderRadius,
    this.iconMinusSize,
    this.iconPlusSize,
    this.boxShadows,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FoodRestaurantsDetailsBloc, FoodRestaurantsDetailsState>(
      builder: (context, stateData) {
        int quantity = stateData.itemQuantities[indexData] ?? 0;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: iconMinusSize ?? Sizes.s32,
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  context.read<FoodRestaurantsDetailsBloc>().add(
                    RemoveItem(indexData!),
                  );
                },
                icon: SvgPicture.asset(
                  eSvgAssets.minusIcon,
                  width: Sizes.s10,
                  color: imagePlusMinusColor,
                ),
              ),
            ),
            isVerticalDividerDisplay == true
                ? Container(
                    margin: EdgeInsets.only(right: Sizes.s20),
                    height: Sizes.s20,
                    width: 1,
                    color: appColor(context).isDarkMode == false
                        ? appColor(
                            context,
                          ).appTheme.ecommerceDarkColor.withValues(alpha: 0.07)
                        : appTheme.black,
                  )
                : SizedBox.shrink(),
            TextWidgetsCommon(
              text: quantity.toString(),
              style:
                  quantityStyle ??
                  AppCss.metrophobicSemiBold14.textColor(
                    quantityColor ??
                        appColor(context).appTheme.foodPrimaryColor,
                  ),
            ),
            isVerticalDividerDisplay == true
                ? Container(
                    margin: EdgeInsets.only(left: Sizes.s20),
                    height: Sizes.s20,
                    width: 1,
                    color: appColor(context).isDarkMode == false
                        ? appColor(
                            context,
                          ).appTheme.ecommerceDarkColor.withValues(alpha: 0.07)
                        : appTheme.black,
                  )
                : SizedBox.shrink(),
            SizedBox(
              height: iconPlusSize ?? Sizes.s32,
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  context.read<FoodRestaurantsDetailsBloc>().add(
                    AddItem(indexData!),
                  );
                },
                icon: SvgPicture.asset(
                  eSvgAssets.plusIcon,
                  color: imagePlusMinusColor,
                ),
              ),
            ),
          ],
        );
      },
    ).decorated(
      boxShadow:
          boxShadows ??
          [
            BoxShadow(
              color: appColor(
                context,
              ).appTheme.foodPrimaryColor.withValues(alpha: 0.1),
              blurRadius: 11,
              offset: const Offset(0, 2),
            ),
          ],
      border: Border.all(
        color: borderColor ?? appColor(context).appTheme.foodPrimaryColor,
        width: Sizes.s1,
      ),
      borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.r6),
      color: backColor ?? appColor(context).appTheme.white,
    );
  }
}
