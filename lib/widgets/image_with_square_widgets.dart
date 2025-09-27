import '../config.dart';

class ImageWithSquareWidgets extends StatelessWidget {
  final String? image;
  final Color? backColor;
  final Color? imageColor;
  final double? cHeight;
  final double? cWidth;
  final double? radius;
  final double? iHPaddingSize;
  final double? iVPaddingSize;
  final List<BoxShadow>? boxShadow;
  final BoxBorder? border;
  const ImageWithSquareWidgets({
    super.key,
    this.image,
    this.backColor,
    this.cHeight,
    this.cWidth,
    this.radius,
    this.imageColor,
    this.iHPaddingSize,
    this.iVPaddingSize,
    this.boxShadow,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(image!, fit: BoxFit.fill, color: imageColor)
        .padding(
          horizontal: iHPaddingSize ?? Sizes.s13,
          vertical: iVPaddingSize ?? Sizes.s13,
        )
        .decorated(
          border: border,
          boxShadow: boxShadow,
          color: backColor ?? appColor(context).appTheme.elementBg,
          borderRadius: BorderRadius.all(
            Radius.circular(radius ?? AppRadius.r14),
          ),
        )
        .height(cHeight ?? Sizes.s54)
        .width(cWidth ?? Sizes.s54);
  }
}
