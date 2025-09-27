import 'package:food_order/widgets/image_common.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class HotelCommanButtonWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final double? left;
  final double? bottom;
  final double? right;
  final Color? color;
  final Color? textColor;
  final Color? borderColor;
  final String? text;
  final TextStyle? style;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final GestureTapCallback? onTap;
  final String? image;
  final double? imageHeight; // Height of the image
  final double? imageWidth; // Width of the image
  final double? hSpace;

  const HotelCommanButtonWidget({
    super.key,
    this.height,
    this.width,
    this.left,
    this.bottom,
    this.right,
    this.color,
    this.textColor,
    this.text,
    this.margin,
    this.borderRadius,
    this.onTap,
    this.style,
    this.image,
    this.imageHeight,
    this.imageWidth,
    this.padding,
    this.hSpace,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? Sizes.s50,
      decoration: BoxDecoration(
        color: color ?? appColor(context).appTheme.hotelBookingPrimaryColor,
        border: Border.all(
          color:
              borderColor ??
              appTheme.chattingBorderColor.withValues(alpha: 0.15),
          width: 1,
        ),
        borderRadius:
            borderRadius ?? BorderRadius.all(Radius.circular(Sizes.s6)),
      ),
      padding: padding ?? EdgeInsets.zero, // Default padding
      margin:
          margin ??
          EdgeInsets.only(
            left: left ?? 0,
            right: right ?? 0,
            bottom: bottom ?? 0,
          ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          image != null
              ? CommonImage(
                  image: image,
                  width: imageWidth,
                  height: imageHeight,
                )
              : const SizedBox.shrink(),
          image != null ? HSpace(hSpace ?? Sizes.s12) : const SizedBox.shrink(),
          TextWidgetsCommon(
            text: text!,
            style:
                style ??
                AppCss.mulishMedium16.textColor(
                  textColor ?? appColor(context).appTheme.white,
                ),
          ).center(),
        ],
      ),
    ).inkWell(onTap: onTap);
  }
}
