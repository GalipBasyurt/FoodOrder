import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_showDialog_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../../config.dart';

class FoodDeliveredScreen extends StatelessWidget {
  const FoodDeliveredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(Sizes.s70),
            child: CommanWidget()
                .appBar(context, appFonts.foodDelivered)
                .paddingOnly(top: Sizes.s10),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  eImageAssets.foodDelivered,
                  height: Sizes.s140,
                  width: Sizes.s165,
                ).center().paddingOnly(top: Sizes.s10),
                AddCartWidget().billingUi(context),
                ListView.builder(
                  itemCount: appArray.myAddressList(context).length - 2,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var data = appArray.myAddressList(context)[index];
                    return AddNewAddressWidget().cardAddressUi(
                      context,
                      index,
                      data["imageName"],
                      data["title"],
                      data["address"],
                      data["zipCode"],
                    );
                  },
                ),
                CommanButton(text: appFonts.giveFeedbackNow)
                    .paddingOnly(top: Sizes.s15, bottom: Sizes.s20)
                    .inkWell(
                      onTap: () {
                        CommanShowdialogWidget().show(
                          context,
                          appFonts.howFeeling,
                          appFonts.valueFeedback,
                          widgetData: RestaurantsDetailsWidget().emojiSelected(
                            context,
                          ),
                          appFonts.submitNow,
                          true,
                          textFieldBackColor:
                              appColor(context).isDarkMode == false
                              ? null
                              : appColor(context).appTheme.foodBottomColor,
                          textStyle: AppCss.metrophobicRegular14.textColor(
                            appColor(context).isDarkMode == false
                                ? appColor(context).appTheme.lightText
                                : appColor(context).appTheme.white,
                          ),
                          textFieldBorderColor:
                              appColor(context).isDarkMode == false
                              ? null
                              : appTheme.darkText,
                          Sizes.s100,
                          Sizes.s250,
                        );
                      },
                    ),
                CommanButton(
                  text: appFonts.iDoLater,
                  color: appColor(context).appTheme.elementBg,
                ).inkWell(
                  onTap: () {
                    CommanShowdialogWidget().show(
                      context,
                      appFonts.thankYou,
                      appFonts.thankYouFeedback,
                      imageName: eImageAssets.thankYouImg,
                      appFonts.backToHome,
                      false,
                      Sizes.s140,
                      Sizes.s165,
                    );
                  },
                ),
              ],
            ).padding(horizontal: Sizes.s15, bottom: Sizes.s15),
          ),
        ),
      ),
    );
  }
}
