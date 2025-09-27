import 'package:food_order/common/extension/spacing.dart';
import 'package:food_order/common/extension/text_style_extensions.dart';
import 'package:food_order/common/extension/widget_extension.dart';
import 'package:food_order/common/theme/app_css.dart';
import 'package:food_order/widgets/image_common.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class CommanButton extends StatelessWidget {
  final double? height, width, left, bottom, right;
  final Color? color, textColor;
  final String? text;
  final TextStyle? style;
  final EdgeInsetsGeometry? margin, padding;
  final BorderRadiusGeometry? borderRadius;
  final GestureTapCallback? onTap;
  final String? image;
  final double? imageHeight, imageWidth;
  final BoxBorder? border;
  final List<BoxShadow>? boxShadow;

  const CommanButton({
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
    this.border,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? Sizes.s50,
      decoration: BoxDecoration(
        boxShadow: boxShadow,
        border: border,
        color: color ?? appColor(context).appTheme.foodPrimaryColor,
        borderRadius:
            borderRadius ?? BorderRadius.all(Radius.circular(Sizes.s8)),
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
            text: language(context, text!),
            style:
                style ??
                AppCss.robotoRegular18
                    .letterSpace(0.5)
                    .textColor(textColor ?? appTheme.darkText),
          ).center(),
        ],
      ),
    ).inkWell(onTap: onTap);
  }
}
