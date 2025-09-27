import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class ImageWithTextWidgets extends StatelessWidget {
  String? imageName;
  double? imageHeight;
  double? imageWidth;
  double? hSpace;
  String? textName;
  TextStyle? textStyle;
  Color? imageColor;
  ImageWithTextWidgets({
    super.key,
    this.imageName,
    this.textStyle,
    this.textName,
    this.imageHeight,
    this.hSpace,
    this.imageColor,
    this.imageWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          imageName!,
          color: imageColor,
          height: imageHeight ?? Sizes.s12,
          width: imageWidth ?? Sizes.s10,
          fit: BoxFit.fill,
        ),
        hSpace != null ? HSpace(hSpace!) : SizedBox.shrink(),
        TextWidgetsCommon(
          text: textName,
          style:
              textStyle ??
              AppCss.metrophobicMedium13.textColor(appTheme.lightText),
        ).paddingOnly(left: Sizes.s5),
      ],
    );
  }
}
