import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanTextWithUnderlineGapWidget extends StatelessWidget {
  final Color? lineColor;
  final String? title;
  final TextStyle? titleStyle;
  final bool? isLineNotDisplay;
  final double? lineHeight;
  const CommanTextWithUnderlineGapWidget({
    super.key,
    this.lineColor,
    this.title,
    this.titleStyle,
    this.isLineNotDisplay,
    this.lineHeight,
  });

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return Container(
      padding: EdgeInsets.only(bottom: 1),
      decoration: isLineNotDisplay == true
          ? BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: lineColor ?? color.hotelBookingPrimaryColor,
                  width: lineHeight ?? 1.0,
                ),
              ),
            )
          : null,
      child: TextWidgetsCommon(
        // text: title ?? hotelFont.moreDetails,
        style:
            titleStyle ??
            AppCss.mulishBold12.textColor(color.hotelBookingPrimaryColor),
      ),
    );
  }
}
