import '../config.dart';

class CommanBorderWithCircleSquareImage extends StatelessWidget {
  final double? cHeight;
  final double? cWidth;
  final EdgeInsetsGeometry? cPadding;
  final BoxShape? shape;
  final Color? borderColor;
  final Color? colorCircle;
  final double? imageHeight;
  final double? imageWidth;
  final String? imageName;

  const CommanBorderWithCircleSquareImage({
    super.key,
    this.cHeight,
    this.cWidth,
    this.shape,
    this.borderColor,
    this.imageHeight,
    this.imageWidth,
    this.imageName,
    this.cPadding,
    this.colorCircle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: cPadding ?? EdgeInsets.all(Sizes.s16),
      height: cHeight ?? Sizes.s64,
      width: cWidth ?? Sizes.s64,
      decoration: BoxDecoration(
        color: colorCircle,
        shape: shape ?? BoxShape.circle,
        border: Border.all(
          color: borderColor ?? appColor(context).appTheme.dividerClr,
        ),
      ),
      child: Image.asset(
        imageName ?? eImageAssets.googleLogo,
        height: imageHeight ?? Sizes.s32,
        width: imageWidth ?? Sizes.s32,
      ),
    );
  }
}
