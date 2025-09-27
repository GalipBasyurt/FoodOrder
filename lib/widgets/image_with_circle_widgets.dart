import '../config.dart';

class ImageWithCircleWidgets extends StatelessWidget {
  final String? image;
  final Color? backColor;
  final double? cHeight;
  final double? cWidth;
  final double? radius;
  final double? paddingSizeHorizontal;
  final double? paddingSizeVertical;
  final Color? imgColor;
  final GestureTapCallback? onTap;
  final BoxBorder? border;
  final List<BoxShadow>? boxShadow;
  const ImageWithCircleWidgets({
    super.key,
    this.image,
    this.backColor,
    this.cHeight,
    this.cWidth,
    this.radius,
    this.imgColor,
    this.paddingSizeHorizontal,
    this.paddingSizeVertical,
    this.onTap,
    this.border,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(image!, fit: BoxFit.fill, color: imgColor)
        .padding(
          horizontal: paddingSizeHorizontal ?? Sizes.s13,
          vertical: paddingSizeVertical ?? Sizes.s13,
        )
        .decorated(
          border: border,
          boxShadow: boxShadow,
          color: backColor ?? appColor(context).appTheme.elementBg,
          shape: BoxShape.circle,
        )
        .height(cHeight ?? Sizes.s54)
        .width(cWidth ?? Sizes.s54)
        .inkWell(onTap: onTap);
  }
}
