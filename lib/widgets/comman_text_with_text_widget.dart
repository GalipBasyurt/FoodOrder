import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanTextWithTextWidget extends StatelessWidget {
  final String? title;
  final String? price;
  final TextStyle? styleLeft;
  final TextStyle? styleRight;
  final GestureTapCallback? onTap;
  final double? leftTitleRightPadding;
  final CrossAxisAlignment? crossAxisAlignments;

  const CommanTextWithTextWidget({
    super.key,
    this.title,
    this.price,
    this.styleLeft,
    this.styleRight,
    this.onTap,
    this.leftTitleRightPadding,
    this.crossAxisAlignments,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //crossAxisAlignment: crossAxisAlignments!,
      children: [
        TextWidgetsCommon(
          text: title,
          style:
              styleLeft ??
              AppCss.metrophobicMedium14
                  .textHeight(1.6)
                  .textColor(appColor(context).appTheme.lightText),
        ).padding(right: leftTitleRightPadding),
        TextWidgetsCommon(
          text: price,
          style:
              styleRight ??
              AppCss.metrophobicMedium14
                  .textHeight(1.6)
                  .textColor(appColor(context).appTheme.lightText),
        ).inkWell(onTap: onTap),
      ],
    );
  }
}
