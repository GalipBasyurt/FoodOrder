import 'package:flutter_svg/flutter_svg.dart';

import '../config.dart';

class CommanSquareCheckBoxWidget extends StatelessWidget {
  final VoidCallback? onTap;
  final bool? isSelected;
  final double? checkConWidth;
  final double? checkConHeight;
  final double? paddingAll;
  final BoxShape? shape;
  final Color? checkFillContainerColor;
  final double? unSelectedConWidth;
  final double? unSelectedConHeight;
  final Color? iconColor;
  final Color? checkFillColor;
  final Color? borderColor;
  final Decoration? decoration;
  const CommanSquareCheckBoxWidget({
    super.key,
    this.onTap,
    this.isSelected,
    this.checkConWidth,
    this.checkConHeight,
    this.shape,
    this.checkFillContainerColor,
    this.unSelectedConWidth,
    this.unSelectedConHeight,
    this.iconColor,
    this.checkFillColor,
    this.decoration,
    this.borderColor,
    this.paddingAll,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: isSelected!
          ? Container(
              width: checkConWidth,
              height: checkConHeight,
              decoration: BoxDecoration(
                color: checkFillContainerColor,
                shape: shape!,
                borderRadius: shape == BoxShape.rectangle
                    ? BorderRadius.circular(Sizes.s3)
                    : null,
                border: Border.all(color: checkFillContainerColor!, width: 1),
              ),
              child: SvgPicture.asset(
                eSvgAssets.check,
                color: iconColor,
                height: Sizes.s10,
                width: Sizes.s10,
              ).paddingAll(paddingAll ?? Sizes.s1),
            )
          : Container(
              width: unSelectedConWidth,
              height: unSelectedConHeight,
              decoration:
                  decoration ??
                  BoxDecoration(
                    shape: shape!,
                    border: Border.all(
                      color: borderColor ?? Color.fromRGBO(189, 189, 189, 1),
                      width: 1.5,
                    ),
                    borderRadius: shape == BoxShape.rectangle
                        ? BorderRadius.circular(Sizes.s3)
                        : null,
                    color: checkFillColor ?? Colors.white,
                  ),
            ),
    );
  }
}
