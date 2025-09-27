import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class TopBrandsOfferAllScreen extends StatelessWidget {
  const TopBrandsOfferAllScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final title = args?['title'] ?? 'Title';
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(
              context,
              title == appFonts.todayOffer
                  ? appFonts.todayOffer
                  : appFonts.topBrandOffer,
            )
            .paddingOnly(top: Sizes.s10),
      ),
      body: title == appFonts.todayOffer
          ? Transform.translate(
              offset: Offset(-5, 0),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: appArray.todayOfferList(context).length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return CommanTopBrandsOffer(
                    imageName: appArray.todayOfferList(context)[index]['image'],
                    offerText: appArray.todayOfferList(context)[index]['offer'],
                    price: appArray.todayOfferList(context)[index]['price'],
                    imageHeight: Sizes.s90,
                    titleName: language(context, appFonts.todayOffer),
                    imageWidth: Sizes.s165,
                  ).padding(horizontal: Sizes.s5);
                },
              ).height(Sizes.s130),
            ).paddingOnly(left: Sizes.s20)
          : GridView.builder(
              itemCount: appArray.topBrandList(context).length,
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 0.99,
              ),
              itemBuilder: (context, index) {
                final brand = appArray.topBrandList(context)[index];
                return Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      clipBehavior: Clip.none,
                      children: [
                        Image.asset(
                          appColor(context).isDarkMode == true
                              ? eImageAssets.darkTodayOfferBg
                              : eImageAssets.topBrandOfferBg,
                          width: MediaQuery.of(context).size.width / 1,
                          height: Sizes.s140,
                          fit: BoxFit.fill,
                        ),
                        Positioned(
                          bottom: Sizes.s12,
                          left: 0,
                          right: 0,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              TextWidgetsCommon(
                                text: brand['offer'],
                                style: AppCss.metrophobicSemiBold15,
                              ).paddingOnly(bottom: Sizes.s6, top: Sizes.s8),
                              TextWidgetsCommon(
                                text: brand['price'],
                                style: AppCss.metrophobicRegular14.textColor(
                                  appColor(context).appTheme.lightText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: Sizes.s5,
                          left: 0,
                          right: 0,
                          child: Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                              brand['image']!,
                              height: Sizes.s50,
                              width: Sizes.s55,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ],
                    ).padding(vertical: Sizes.s5),
                  ],
                ).paddingSymmetric(vertical: Sizes.s5);
              },
            ).paddingSymmetric(horizontal: Sizes.s15),
    );
  }
}
