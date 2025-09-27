import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class RatingWithStarWidgets extends StatelessWidget {
  final String? ratingText;
  final Color? color, starColor;
  final double? radius;
  final double? imageHeight;
  final double? imageWidth;
  final double? paddingHorizontal;
  final double? paddingVertical;
  final TextStyle? textStyle;

  const RatingWithStarWidgets({
    super.key,
    this.ratingText,
    this.color,
    this.radius,
    this.imageHeight,
    this.imageWidth,
    this.textStyle,
    this.paddingHorizontal,
    this.paddingVertical,
    this.starColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              eImageAssets.star,
              color: starColor,
              height: imageHeight ?? Sizes.s12,
              width: imageWidth ?? Sizes.s12,
            ).paddingOnly(right: Sizes.s4),
            TextWidgetsCommon(
              text: ratingText,
              style:
                  textStyle ??
                  AppCss.metrophobicMedium12.textColor(
                    appColor(context).isDarkMode == false
                        ? appTheme.black
                        : appTheme.white,
                  ),
            ),
          ],
        )
        .paddingSymmetric(
          horizontal: paddingHorizontal ?? Sizes.s7,
          vertical: paddingVertical ?? Sizes.s4,
        )
        .decorated(
          borderRadius: BorderRadius.all(Radius.circular(radius ?? Sizes.s10)),
          color: color ?? appColor(context).appTheme.foodRatingColor,
        );
  }
}
