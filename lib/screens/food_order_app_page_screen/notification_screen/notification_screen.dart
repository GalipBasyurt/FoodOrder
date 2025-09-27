import 'package:food_order/widgets/comman_rightimg_centertitle_leftimg_widget.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              CommanRightimgCentertitleLeftimgWidget(
                isShowRightImage: true,
                assetImageName: isArabic(context)
                    ? eImageAssets.rightArrow
                    : eImageAssets.backArrow,
                assetHeight: Sizes.s22,
                assetWidth: Sizes.s22,
                backImgColor: appColor(context).isDarkMode == false
                    ? appTheme.black
                    : appTheme.white,
                title: language(context, appFonts.notification),
                titleStyle: AppCss.metrophobicSemiBold20
                    .letterSpace(0.5)
                    .textColor(appColor(context).appTheme.ecommerceDarkColor),
                cRightHeight: Sizes.s28,
                cRightWidth: Sizes.s28,
                cRightPaddingVertical: Sizes.s4,
                cRightPaddingHorizontal: Sizes.s6,
                svgColor: appColor(context).isDarkMode == false
                    ? appTheme.black
                    : appTheme.white,
                svgDecoration: BoxDecoration(
                  color: appColor(context).isDarkMode == false
                      ? appTheme.white
                      : appTheme.darkText,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: appColor(context).appTheme.black,
                    width: 1,
                  ),
                ),
                svgOnTap: () =>
                    route.pushNamed(context, routeName.notificationEmptyScreen),
                svgImageName: eSvgAssets.delete,
              ).padding(
                horizontal: Sizes.s20,
                top: Sizes.s25,
                bottom: Sizes.s25,
              ),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Transform.translate(
                    offset: Offset(0, Sizes.s5),
                    child: Stack(
                      children: [
                        Container(
                          // margin: EdgeInsets.only(top: Sizes.s5),
                          height: Sizes.s190,
                          width: double.infinity,
                          color: appColor(context).appTheme.foodElementBgColor,
                        ),
                        ListView.builder(
                          itemCount: appArray.notificationList(context).length,
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            bool isLastItem =
                                index ==
                                appArray.notificationList(context).length - 1;
                            final shouldHideFirst =
                                !isLastItem &&
                                appArray.notificationList(context).first! ==
                                    true;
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
                                      backColor: (index == 0)
                                          ? appTheme.white
                                          : (index == 1)
                                          ? appTheme.white
                                          : appColor(
                                              context,
                                            ).appTheme.elementBg,
                                      cHeight: Sizes.s50,
                                      cWidth: Sizes.s50,
                                      paddingSizeHorizontal: Sizes.s10,
                                      paddingSizeVertical: Sizes.s10,
                                    ),
                                    if (!isLastItem)
                                      Container(
                                        width: 1,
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
                                        SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: [
                                              TextWidgetsCommon(
                                                text: data["title"],
                                                style: AppCss
                                                    .metrophobicSemiBold14
                                                    .letterSpace(0.9)
                                                    .textHeight(1.5),
                                              ),
                                              HSpace(Insets.i5),
                                              TextWidgetsCommon(
                                                text: " •  ${data["time"]}",
                                                style: AppCss.nunitoRegular12
                                                    .letterSpace(0.5)
                                                    .textHeight(1.5),
                                              ),
                                            ],
                                          ),
                                        ),
                                        VSpace(Insets.i6),
                                        TextWidgetsCommon(
                                          text:
                                              '"${language(context, data["subTitle"])}"',
                                          style: AppCss.metrophobicRegular12
                                              .textHeight(1.3)
                                              .letterSpace(0.8)
                                              .textColor(
                                                appColor(
                                                  context,
                                                ).appTheme.lightText,
                                              ),
                                        ).paddingOnly(right: Sizes.s15),
                                        if (!isLastItem &&
                                            appArray
                                                    .notificationList(context)
                                                    .first ==
                                                true)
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
                          top: Sizes.s15,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
