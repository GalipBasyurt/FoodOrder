import 'package:food_order/widgets/image_common.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class EcommerceCommanButtonWidget extends StatelessWidget {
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

  const EcommerceCommanButtonWidget({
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
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? Sizes.s42,
      decoration: BoxDecoration(
        color: color ?? appColor(context).appTheme.ecommercePrimaryColor,
        borderRadius:
            borderRadius ?? BorderRadius.all(Radius.circular(Sizes.s5)),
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
          image != null ? HSpace(Sizes.s12) : const SizedBox.shrink(),
          TextWidgetsCommon(
            text: text!.toUpperCase(),
            style:
                style ??
                AppCss.latoSemiBold16
                    .letterSpace(0.5)
                    .textColor(textColor ?? appColor(context).appTheme.white),
          ).center(),
        ],
      ),
    ).inkWell(onTap: onTap);
  }
}
