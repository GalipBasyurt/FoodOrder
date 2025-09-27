import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../config.dart';

class CommonOrderLayout extends StatelessWidget {
  final String? btnTitle, appTitle;
  final bool? isAddToCart;
  const CommonOrderLayout({
    super.key,
    this.btnTitle,
    this.appTitle,
    this.isAddToCart,
  });
  @override
  Widget build(BuildContext context) {
    return (isAddToCart == true)
        ? ListView.builder(
            itemCount: appArray.addCartItemsList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              var data = appArray.addCartItemsList[index];
              return AddCartWidget()
                  .cardDataUi(
                    context,
                    index,
                    data["image"],
                    language(context, data["title"]!),
                    language(context, data["subTitle"]!),
                    language(context, data["price"]!),
                    isAddToCart: true,
                  )
                  .paddingOnly(bottom: Sizes.s18);
            },
          )
        : Scaffold(
            appBar: CommanWidget().appBar(context, appTitle ?? appFonts.order),
            body: ListView.builder(
              itemCount: appArray.addCartItemsList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var data = appArray.addCartItemsList[index];
                return AddCartWidget()
                    .cardDataUi(
                      context,
                      index,
                      data["image"],
                      language(context, data["title"]!),
                      language(context, data["subTitle"]!),
                      language(context, data["price"]!),
                      isAddToCart: isAddToCart ?? false,
                      btnText: btnTitle ?? appFonts.trackOrder,
                    )
                    .paddingOnly(bottom: Sizes.s18);
              },
            ).paddingSymmetric(horizontal: Sizes.s15),
          );
  }
}
