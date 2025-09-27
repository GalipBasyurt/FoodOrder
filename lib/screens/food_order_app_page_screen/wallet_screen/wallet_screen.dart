import 'package:food_order/widgets/comman_text_with_text_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(context, appFonts.myWallet)
            .paddingOnly(top: Sizes.s10),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.centerLeft,
              children: [
                Image.asset(
                  eImageAssets.myWalletBg,
                  height: Sizes.s70,
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.fill,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidgetsCommon(
                      text: appFonts.totalAvailableBalance,
                      style: AppCss.metrophobicRegular14
                          .letterSpace(0.5)
                          .textColor(appTheme.black),
                    ).paddingOnly(bottom: Sizes.s7),
                    TextWidgetsCommon(
                      text: "\$120.25",
                      style: AppCss.metrophobicBold18
                          .letterSpace(0.5)
                          .textColor(appTheme.black),
                    ),
                  ],
                ).paddingOnly(left: Sizes.s15),
              ],
            ),
            TextWidgetsCommon(
              text: appFonts.history,
              style: AppCss.metrophobicSemiBold16,
            ).padding(top: Sizes.s18, horizontal: Sizes.s5),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: appArray.walletHistoryList.length,
              itemBuilder: (context, index) {
                var data = appArray.walletHistoryList[index];
                return Column(
                  children: [
                    Divider(
                      color: appColor(context).isDarkMode == false
                          ? appColor(context).appTheme.dividerClr
                          : appTheme.dividerClr.withValues(alpha: 0.2),
                      thickness: 1,
                    ).padding(
                      top: index == 0 ? Sizes.s2 : Sizes.s9,
                      bottom: Sizes.s9,
                    ),
                    CommanTextWithTextWidget(
                      title: language(context, data["paymentName"]),
                      styleLeft: AppCss.dmSansMedium14
                          .letterSpace(0.5)
                          .textColor(
                            appColor(context).isDarkMode == false
                                ? appTheme.foodDarkColor
                                : appTheme.white,
                          ),
                      price: language(context, data["paymentPrice"]),
                      styleRight: AppCss.metrophobicSemiBold14.textColor(
                        appColor(context).isDarkMode == false
                            ? appTheme.darkText
                            : appTheme.white,
                      ),
                    ),
                    VSpace(Insets.i8),
                    CommanTextWithTextWidget(
                      title: language(context, data["paymentDate"]),
                      styleLeft: AppCss.dmSansRegular12.textColor(
                        appTheme.lightText,
                      ),
                      price: language(context, data["paymentType"]) == ""
                          ? ""
                          : language(context, data["paymentType"]),
                      styleRight: AppCss.metrophobicMedium14.textColor(
                        data["paymentTypeColor"] == ""
                            ? Colors.white
                            : data["paymentTypeColor"],
                      ),
                    ),
                  ],
                );
              },
            ).paddingSymmetric(horizontal: Sizes.s5),
          ],
        ).paddingSymmetric(horizontal: Sizes.s15, vertical: Sizes.s10),
      ),
    );
  }
}
