import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../../config.dart';

class TopDiscountAllCategoryScreen extends StatelessWidget {
  const TopDiscountAllCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(context, appFonts.topDiscount)
            .paddingOnly(top: Sizes.s10),
      ),
      body: Column(
        children: [
          VSpace(Insets.i15),
          ListView.builder(
            shrinkWrap: true,
            itemCount: appArray.topDiscountList(context).length,
            itemBuilder: (context, index) {
              var e = appArray.topDiscountList(context)[index]; // Extract item
              return CommanTopDiscounts(
                indexData: index, // Pass index to CommanTopDiscounts
                isVerticalList: true,
                imageName: e['image'],
                title: e['title'],
                ratingText: e['ratingTxt'],
                delivery: e['delivery'],
                minutsTxt: e['minutsTxt'],
              ).padding(bottom: Sizes.s10);
            },
          ),
        ],
      ).paddingSymmetric(horizontal: Sizes.s15),
    );
  }
}
