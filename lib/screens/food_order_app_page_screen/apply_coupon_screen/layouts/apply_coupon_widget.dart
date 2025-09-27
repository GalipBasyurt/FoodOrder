import 'package:dotted_line/dotted_line.dart';
import 'package:food_order/config.dart';
import 'package:food_order/widgets/comman_read_more_text_widget.dart';
import 'package:food_order/widgets/comman_text_with_underline_gap_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/image_with_square_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class ApplyCouponWidget {
  Widget applyCouponUi(context, index, data) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Sizes.s12),
      decoration: CommanWidget().boxShadowRoundedCorner(
        context,
        AppRadius.r10,
        colors: appColor(context).appTheme.foodWhiteColor,
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.centerLeft,
            children: [
              Image.asset(data["offBgImg"], fit: BoxFit.fill),
              TextWidgetsCommon(
                text: data["offText"],
                style: AppCss.metrophobicBold18.textColor(data["offColor"]),
              ).paddingOnly(left: Sizes.s16),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  ImageWithSquareWidgets(
                    image: data["imagePay"],
                    cWidth: Sizes.s32,
                    cHeight: Sizes.s32,
                    radius: AppRadius.r6,
                    iHPaddingSize: Sizes.s5,
                    iVPaddingSize: Sizes.s5,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextWidgetsCommon(
                        text: data["codeApply"],
                        style: AppCss.metrophobicSemiBold14.letterSpace(0.5),
                      ).paddingOnly(bottom: Sizes.s3),
                      TextWidgetsCommon(
                        text: data["saveMoney"],
                        style: AppCss.metrophobicRegular14
                            .letterSpace(0.5)
                            .textColor(appColor(context).appTheme.green),
                      ),
                    ],
                  ).paddingOnly(left: Sizes.s7),
                ],
              ),
              CommanTextWithUnderlineGapWidget(
                isLineNotDisplay: true,
                lineHeight: 0.5,
                title: language(context, appFonts.apply.toUpperCase()),
                lineColor: data["applyColor"],
                titleStyle: AppCss.metrophobicSemiBold14
                    .letterSpace(0.5)
                    .textColor(data["applyColor"]),
              ).inkWell(
                onTap: () =>
                    route.pushNamed(context, routeName.addCartDetailsScreen),
              ),
            ],
          ).padding(horizontal: Sizes.s15, top: Sizes.s12),
          DottedLine(
            dashGapLength: 2,
            dashColor: appColor(
              context,
            ).appTheme.dashColor.withValues(alpha: 0.3),
          ).marginSymmetric(vertical: Sizes.s12, horizontal: Sizes.s8),
          CommanReadMoreTextWidget(
            readText: data["moreText"],
            style: AppCss.metrophobicRegular14
                .textHeight(1.4)
                .letterSpace(0.5)
                .textColor(appColor(context).appTheme.lightText),
            trimExpandedText: "More Details",
            lessStyle: AppCss.metrophobicMedium13.copyWith(
              color: appColor(context).appTheme.darkText,
              decoration: TextDecoration.underline,
              decorationStyle: TextDecorationStyle.solid,
              decorationColor: appColor(context).appTheme.lightText,
              decorationThickness: 2.0,
            ),
            moreStyle: AppCss.metrophobicMedium13.copyWith(
              color: appColor(context).appTheme.darkText,
              decoration: TextDecoration.underline,
              decorationStyle: TextDecorationStyle.solid,
              decorationColor: appColor(context).appTheme.lightText,
              decorationThickness: 2.0,
            ),
          ).padding(horizontal: Sizes.s16, bottom: Sizes.s10),
        ],
      ),
    );
  }
}
