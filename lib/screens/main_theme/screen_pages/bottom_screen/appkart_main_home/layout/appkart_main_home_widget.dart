import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/config.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class AppkartMainHomeWidget {
  Widget appkartMainAppBar(context, {String? title, subTitle}) {
    return Builder(
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(
            top: Sizes.s20,
            bottom: Sizes.s25,
            left: Sizes.s15,
            right: Sizes.s15,
          ),
          decoration: BoxDecoration(
            color: appTheme.appkartTopAppBarColor,
            //border: Border.all(color: appTheme.chattingBorderColor, width: 1),
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(AppRadius.r20),
              bottomLeft: Radius.circular(AppRadius.r20),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(appkartMainSvgAssets.appKartLogo),
                      HSpace(Sizes.s10),
                      TextWidgetsCommon(
                        text: appkartMainFont.appkart,
                        style: AppCss.bricolageGrotesqueMedium23.textColor(
                          appTheme.white,
                        ),
                      ),
                    ],
                  ),
                  ImageWithCircleWidgets(
                    image: appkartMainImageAssets.settings,
                    imgColor: appTheme.white,
                    backColor: appTheme.white.withValues(alpha: 0.15),
                    cHeight: Sizes.s35,
                    cWidth: Sizes.s35,
                    onTap: () => Scaffold.of(context).openEndDrawer(),
                    //onTap: () => _scaffoldKey.currentState?.openEndDrawer();,
                    paddingSizeHorizontal: Sizes.s6,
                    paddingSizeVertical: Sizes.s6,
                  ),
                ],
              ),
              VSpace(Sizes.s25),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidgetsCommon(
                    text: title ?? appkartMainFont.fullApps,
                    style: AppCss.interSemibold16.textColor(appTheme.white),
                  ),
                  VSpace(Sizes.s8),
                  TextWidgetsCommon(
                    text: subTitle ?? appkartMainFont.multiPurposeApps,
                    style: AppCss.interRegular14
                        .textHeight(1.3)
                        .textColor(appTheme.appkartTopSubTitleColor),
                  ).paddingOnly(right: Sizes.s50),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget mainThemeDescription(context, data) {
    return Expanded(
      flex: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidgetsCommon(
            text: data["themeName"],
            style: AppCss.interSemibold16
                .textHeight(1.9)
                .textColor(
                  appColor(context).isDarkMode == false
                      ? appColor(context).appTheme.appkartHomeTitleColor
                      : appTheme.white,
                ),
          ),
          VSpace(Sizes.s3),
          TextWidgetsCommon(
            text: data["themeSubTitle"],
            style: AppCss.interRegular14
                .textHeight(1.3)
                .textColor(appTheme.appkartUnselectedBottomColor),
          ),
          TextWidgetsCommon(
            text: data['totalScreen'],
            style: AppCss.interRegular14
                .textHeight(1.3)
                .textColor(appTheme.appkartUnselectedBottomColor),
          ),
        ],
      ),
    );
  }

  Widget widgetCommanUi(context, {String? indexData, title}) {
    return Container(
      margin: EdgeInsets.only(bottom: Sizes.s15),
      padding: EdgeInsets.symmetric(vertical: Sizes.s11, horizontal: Sizes.s14),
      decoration: CommanWidget().boxShadowRoundedCornerAppkartMain(
        context,
        borderColors: appColor(context).isDarkMode == false
            ? null
            : appTheme.appkartTopAppBarColor,
        colors: appColor(context).isDarkMode == false
            ? appTheme.white
            : appTheme.appkartTopAppBarColor,
      ),
      child: Row(
        children: [
          TextWidgetsCommon(
            text: indexData,
            style: AppCss.interMedium18.textColor(appTheme.appkartBottomColor),
          ),
          HSpace(Sizes.s12),
          TextWidgetsCommon(
            text: title,
            style: AppCss.interMedium16.textColor(
              appColor(context).appTheme.appkartHomeTitleColor,
            ),
          ),
        ],
      ),
    );
  }
}
