import 'package:dotted_line/dotted_line.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanOrderTrackWidget extends StatelessWidget {
  final String? trackActiveImageName;
  final String? trackInActiveImageName;
  final Color? activeDottedLineColor;
  final Color? inActiveDottedLineColor;
  final TextStyle? statusTextStyle;
  final TextStyle? dateTextStyle;
  final TextStyle? timeTextStyle;
  final double? offsetYSize;

  const CommanOrderTrackWidget({
    super.key,
    this.trackActiveImageName,
    this.trackInActiveImageName,
    this.activeDottedLineColor,
    this.inActiveDottedLineColor,
    this.statusTextStyle,
    this.dateTextStyle,
    this.timeTextStyle,
    this.offsetYSize,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: appArray.orderStatusList.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        bool isLastItem = index == appArray.orderStatusList.length - 1;
        var data = appArray.orderStatusList[index];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                data["isActive"] == false
                    ? SvgPicture.asset(
                        trackInActiveImageName ?? eSvgAssets.trackOrderGray,
                        fit: BoxFit.fill,
                      )
                    : SvgPicture.asset(
                        trackActiveImageName ?? eSvgAssets.trackOrderYellow,
                        fit: BoxFit.fill,
                      ),
                if (!isLastItem)
                  DottedLine(
                    dashLength: 3,
                    dashGapLength: 2,
                    lineThickness: 1,
                    dashColor: data["isActive"] == false
                        ? inActiveDottedLineColor ?? Colors.grey
                        : activeDottedLineColor ??
                              appColor(context).appTheme.foodPrimaryColor,
                    dashGapColor: Colors.white,
                    direction: Axis.vertical,
                    lineLength: Sizes.s48,
                  ),
              ],
            ),
            Transform.translate(
              offset: Offset(Sizes.s0, offsetYSize ?? -Sizes.s4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidgetsCommon(
                    text: language(context, data["status"]),
                    style: (data["isActive"] == true)
                        ? statusTextStyle
                              ?.letterSpace(0.5)
                              .textColor(activeDottedLineColor!)
                        : (statusTextStyle ??
                              AppCss.metrophobicMedium14.letterSpace(0.5)),
                  ),
                  VSpace(Insets.i5),
                  TextWidgetsCommon(
                    text: language(context, data["date"]),
                    style:
                        dateTextStyle ??
                        AppCss.metrophobicRegular12
                            .letterSpace(0.5)
                            .textColor(appColor(context).appTheme.lightText),
                  ),
                ],
              ).padding(left: Sizes.s8),
            ),
            Spacer(),
            TextWidgetsCommon(
              text: language(context, data["time"]),
              style: (data["isActive"] == true)
                  ? timeTextStyle?.textColor(activeDottedLineColor!)
                  : timeTextStyle ??
                        AppCss.metrophobicMedium14
                            .textHeight(1.1)
                            .letterSpace(0.3)
                            .textColor(appColor(context).appTheme.lightText),
            ),
          ],
        );
      },
    );
  }
}
