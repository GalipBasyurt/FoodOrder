import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class HotelImageWithTextWidget extends StatelessWidget {
  final String? imageName;
  final double? imageHeight;
  final double? imageWidth;
  final double? spaceBetween;
  final String? title;
  final TextStyle? titleStyle;
  final Color? imageColor;
  final CrossAxisAlignment? crossAxisAlignments;
  final MainAxisAlignment? mainAxisAlignments;

  const HotelImageWithTextWidget({
    super.key,
    this.imageName,
    this.imageHeight,
    this.imageWidth,
    this.spaceBetween,
    this.title,
    this.titleStyle,
    this.imageColor,
    this.crossAxisAlignments,
    this.mainAxisAlignments,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignments ?? MainAxisAlignment.start,
      crossAxisAlignment: crossAxisAlignments ?? CrossAxisAlignment.center,
      children: [
        Image.asset(
          imageName!,
          height: imageHeight ?? Sizes.s20,
          width: imageWidth ?? Sizes.s20,
          color: imageColor,
        ),
        HSpace(spaceBetween ?? Insets.i5),
        TextWidgetsCommon(
          text: title,
          /*softWrap: true,
          overflow: TextOverflow.ellipsis,*/
          style:
              titleStyle ??
              AppCss.mulishMedium14.textColor(
                appColor(context).appTheme.lightText,
              ),
        ),
      ],
    );
  }
}
