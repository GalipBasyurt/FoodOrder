import 'package:food_order/widgets/comman_rightimg_centertitle_leftimg_widget.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class NotificationScreenOnly extends StatelessWidget {
  const NotificationScreenOnly({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          // appBar: CommanWidget().appBar(context, appFonts.notification),
          body: SingleChildScrollView(
            child: Column(
              children: [
                CommanRightimgCentertitleLeftimgWidget(
                  isShowRightImage: false,
                  assetImageName: eImageAssets.backArrow,
                  assetHeight: Sizes.s22,
                  assetWidth: Sizes.s22,
                  backImgColor: appColor(context).isDarkMode == false
                      ? null
                      : appColor(context).appTheme.white,
                  title: appFonts.notification,
                  titleStyle: AppCss.metrophobicSemiBold20.textColor(
                    appColor(context).appTheme.ecommerceDarkColor,
                  ),
                ).padding(
                  horizontal: Sizes.s20,
                  top: Sizes.s15,
                  bottom: Sizes.s50,
                ),
                SingleChildScrollView(
                  child: Transform.translate(
                    offset: Offset(0, -Sizes.s20),
                    child: Stack(
                      children: [
                        Container(
                          // margin: EdgeInsets.only(top: Sizes.s25),
                          height: Sizes.s190,
                          width: double.infinity,
                          color: appColor(context).isDarkMode == false
                              ? appColor(context).appTheme.dividerClr
                              : appColor(
                                  context,
                                ).appTheme.elementBg.withValues(alpha: 0.2),
                        ),
                        ListView.builder(
                          itemCount: appArray.notificationList(context).length,
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            bool isLastItem =
                                index ==
                                appArray.notificationList(context).length - 1;
                            var data = appArray.notificationList(
                              context,
                            )[index];
                            return Row(
                              children: [
                                Column(
                                  children: [
                                    ImageWithCircleWidgets(
                                      image: data["imageName"],
                                      imgColor: appColor(
                                        context,
                                      ).appTheme.black.withValues(alpha: 0.8),
                                      backColor: appColor(
                                        context,
                                      ).appTheme.elementBg,
                                      cHeight: Sizes.s50,
                                      cWidth: Sizes.s50,
                                      paddingSizeHorizontal: Sizes.s10,
                                      paddingSizeVertical: Sizes.s10,
                                    ),
                                    if (!isLastItem)
                                      Container(
                                        width: 2,
                                        height: Sizes.s50,
                                        color: appColor(
                                          context,
                                        ).appTheme.dividerClr,
                                      ),
                                  ],
                                ),
                                Expanded(
                                  child: Transform.translate(
                                    offset: Offset(0, -10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            TextWidgetsCommon(
                                              text: data["title"],
                                              style: AppCss
                                                  .metrophobicSemiBold14
                                                  .textHeight(1.5),
                                            ),
                                            HSpace(Insets.i5),
                                            TextWidgetsCommon(
                                              text: " •  ${data["time"]}",
                                              style: AppCss.nunitoRegular12
                                                  .textHeight(1.5),
                                            ),
                                          ],
                                        ),
                                        VSpace(Insets.i6),
                                        TextWidgetsCommon(
                                          text: data["subTitle"],
                                          style: AppCss.metrophobicRegular12
                                              .textHeight(1.3)
                                              .textColor(
                                                appColor(
                                                  context,
                                                ).appTheme.lightText,
                                              ),
                                        ).paddingOnly(right: Sizes.s15),
                                        if (!isLastItem)
                                          Divider(
                                            color: appColor(
                                              context,
                                            ).appTheme.dividerClr,
                                            thickness: 1,
                                          ).padding(vertical: Sizes.s12),
                                      ],
                                    ).padding(left: Sizes.s16),
                                  ),
                                ),
                              ],
                            );
                          },
                        ).paddingOnly(
                          left: Sizes.s15,
                          right: Sizes.s15,
                          top: Sizes.s20,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
