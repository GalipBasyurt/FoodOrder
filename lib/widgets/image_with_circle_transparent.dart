import 'package:flutter_svg/flutter_svg.dart';

import '../config.dart';

class ImageWithCircleTransparent extends StatelessWidget {
  final Color? backColor;
  final String? imageName;
  final double? heightcon, iconSize;
  final double? widthcon, imgSize;
  final double? imageHeight;
  final double? imageWidth;
  final BoxShape? shape;
  const ImageWithCircleTransparent({
    super.key,
    this.backColor,
    this.imageName = null,
    this.heightcon,
    this.iconSize,
    this.widthcon,
    this.imageHeight,
    this.imgSize,
    this.imageWidth,
    this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: iconSize ?? heightcon ?? Sizes.s34,
      height: iconSize ?? widthcon ?? Sizes.s34,
      padding: shape == BoxShape.rectangle
          ? EdgeInsets.symmetric(horizontal: Sizes.s5)
          : EdgeInsets.all(Sizes.s5),
      decoration: BoxDecoration(
        borderRadius: shape == BoxShape.rectangle
            ? BorderRadius.all(Radius.circular(Sizes.s6))
            : null,
        color:
            backColor ??
            appColor(context).appTheme.foodPrimaryColor.withValues(alpha: 0.2),
        shape: shape ?? BoxShape.circle,
      ),
      child: SvgPicture.asset(
        imageName ?? eImageAssets.nonVegIcon,
        height: imgSize ?? imageHeight ?? Sizes.s24,
        width: imgSize ?? imageWidth ?? Sizes.s24,
      ).paddingSymmetric(vertical: Sizes.s3),
    );
  }
}
