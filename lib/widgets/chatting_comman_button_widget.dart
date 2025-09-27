import 'package:food_order/widgets/image_common.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class ChattingCommanButtonWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final double? left;
  final double? bottom;
  final double? right;
  final Color? color;
  final Color? textColor;
  final String? text;
  final TextStyle? style;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final GestureTapCallback? onTap;
  final String? image;
  final double? imageHeight; // Height of the image
  final double? imageWidth; // Width of the image
  final Gradient? gradient;
  final List<BoxShadow>? boxShadow;
  final BoxBorder? border;

  const ChattingCommanButtonWidget({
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
    this.gradient,
    this.boxShadow,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? Sizes.s46,
      decoration: BoxDecoration(
        gradient:
            gradient ??
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color ?? appColor(context).appTheme.chattingPrimaryShadow1Color,
                color ?? appColor(context).appTheme.chattingPrimaryShadow2Color,
              ],
            ),
        //color: color ?? appColor(context).appTheme.ecommercePrimaryColor,
        boxShadow: boxShadow,
        border: border,
        borderRadius:
            borderRadius ?? BorderRadius.all(Radius.circular(Sizes.s8)),
      ),
      padding: padding ?? EdgeInsets.zero,
      // Default padding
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
          image != null ? HSpace(Sizes.s12) : const SizedBox.shrink(),
          TextWidgetsCommon(
            text: text!,
            style:
                style ??
                AppCss.manropeSemiBold18
                    .letterSpace(0.2)
                    .textColor(textColor ?? appColor(context).appTheme.white),
          ).center(),
        ],
      ),
    ).inkWell(onTap: onTap);
  }
}
