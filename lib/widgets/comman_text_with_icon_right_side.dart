import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanTextWithIconRightSide extends StatelessWidget {
  final String titleTxt;
  final TextStyle? textStyle;
  final bool isImageDisplay;
  final String? imageName;
  final double? imageHeight;
  final double? imageWidth;

  const CommanTextWithIconRightSide({
    super.key,
    required this.titleTxt,
    required this.isImageDisplay,
    this.imageName,
    this.imageHeight,
    this.imageWidth,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextWidgetsCommon(
          text: titleTxt,
          style: textStyle ?? AppCss.metrophobicSemiBold14.letterSpace(0.5),
        ).padding(top: Sizes.s12, bottom: Sizes.s7),
        isImageDisplay!
            ? Image.asset(
                imageName ?? eImageAssets.vegIcon,
                height: imageHeight ?? Sizes.s13,
                width: imageWidth ?? Sizes.s13,
              ).padding(top: Sizes.s12, bottom: Sizes.s7, left: Sizes.s7)
            : SizedBox.shrink(),
      ],
    );
  }
}
