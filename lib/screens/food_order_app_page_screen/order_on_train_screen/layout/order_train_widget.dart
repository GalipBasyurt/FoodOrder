import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class OrderTrainWidget {
  Widget listOrderTrain(context) {
    return ListView.builder(
      itemCount: appArray.orderOnTrainList(context).length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        bool isLastItem =
            index == appArray.orderOnTrainList(context).length - 1;
        var data = appArray.orderOnTrainList(context)[index];
        return Row(
          children: [
            Column(
              children: [
                ImageWithCircleWidgets(
                  image: data["imageName"],
                  imgColor: appColor(context).isDarkMode == false
                      ? appColor(context).appTheme.black.withValues(alpha: 0.8)
                      : appTheme.white,
                  backColor: appColor(context).isDarkMode == false
                      ? appColor(context).appTheme.elementBg
                      : appColor(context).appTheme.foodBottomColor,
                  cHeight: Sizes.s50,
                  cWidth: Sizes.s50,
                  paddingSizeHorizontal: Sizes.s10,
                  paddingSizeVertical: Sizes.s10,
                ),
                if (!isLastItem)
                  Container(
                    width: 1,
                    height: Sizes.s45,
                    color: appColor(context).appTheme.dividerClr,
                  ),
              ],
            ),
            Expanded(
              child: Transform.translate(
                offset: Offset(0, -6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidgetsCommon(
                      text: data["title"],
                      style: AppCss.metrophobicSemiBold14
                          .letterSpace(0.5)
                          .textHeight(1.5),
                    ),
                    VSpace(Insets.i5),
                    TextWidgetsCommon(
                      text: data["subTitle"],
                      style: AppCss.metrophobicRegular12
                          .textHeight(1.4)
                          .letterSpace(0.5)
                          .textColor(appColor(context).appTheme.lightText),
                    ).paddingOnly(right: Sizes.s15),
                    if (!isLastItem)
                      Divider(
                        color: appColor(context).appTheme.dividerClr,
                        thickness: 1,
                      ).padding(vertical: Sizes.s10),
                  ],
                ).padding(left: Sizes.s16),
              ),
            ),
          ],
        );
      },
    );
  }
}
