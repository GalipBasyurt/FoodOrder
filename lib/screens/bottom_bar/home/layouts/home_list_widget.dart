import 'package:food_order/routes/screen_list.dart';

import '../../../../../../config.dart';

class HomeListWidget {
  Widget topBrandListUi(context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: appArray.topBrandList(context).length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Row(
          children: [
            CommanTopBrandsOffer(
              imageName: appArray.topBrandList(context)[index]['image'],
              offerText: appArray.topBrandList(context)[index]['offer'],
              price: appArray.topBrandList(context)[index]['price'],
              titleName: language(context, appFonts.topBrandOffer),
              // isSelected: true,
              isVerticalList: false,
            )
            /*  Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  Image.asset(eImageAssets.todayBrandOfferBg,
                      width: Sizes.s105, height: Sizes.s120, fit: BoxFit.fill),
                  Positioned(
                      bottom: Sizes.s8,
                      left: 0,
                      right: 0,
                      child: Column(mainAxisSize: MainAxisSize.max, children: [
                        TextWidgetsCommon(
                                text: appArray.topBrandList(context)[index]
                                    ['offer'],
                                style: AppCss.metrophobicSemiBold12
                                    .letterSpace(0.3)
                                    .textColor(appColor(context)
                                        .appTheme
                                        .foodDarkColor))
                            .paddingOnly(bottom: Sizes.s4, top: Sizes.s8),
                        TextWidgetsCommon(
                                text: appArray.topBrandList(context)[index]
                                    ['price'],
                                style: AppCss.metrophobicRegular12
                                    .letterSpace(0.5)
                                    .textColor(
                                        appColor(context).appTheme.lightText))
                            .padding(bottom: Sizes.s1)
                      ])),
                  Positioned(
                      top: Sizes.s4,
                      left: 0,
                      right: 0,
                      child: Align(
                          alignment: Alignment.center,
                          child: Image.asset(
                              appArray.topBrandList(context)[index]['image'],
                              height: Sizes.s36,
                              width: Sizes.s36,
                              fit: BoxFit.fill)))
                ])*/
            .padding(horizontal: Sizes.s5),
          ],
        );
      },
    ).height(Sizes.s100);
  }

  Widget topDiscountUi(context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ...appArray.topDiscountList(context).asMap().entries.map((entry) {
            int index = entry.key;
            var e = entry.value;
            return CommanTopDiscounts(
              indexData: index,
              imageName: e['image'],
              title: e['title'],
              ratingText: e['ratingTxt'],
              delivery: e['delivery'],
              minutsTxt: e['minutsTxt'],
            ).paddingOnly(right: Sizes.s15);
          }),
        ],
      ),
    );
  }
}
