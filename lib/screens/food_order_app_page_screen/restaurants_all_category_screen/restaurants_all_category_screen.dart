import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../../config.dart';

class RestaurantsAllCategoryScreen extends StatelessWidget {
  const RestaurantsAllCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(context, appFonts.featuredRestaurants)
            .paddingOnly(top: Sizes.s10),
      ),
      body: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: appArray.featuredRestaurantsList(context).length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          var data = appArray.featuredRestaurantsList(context)[index];
          return HomeWidget()
              .featuaredRestaurantsUi(
                context,
                data["image"],
                data["title"],
                data["subDetails"],
                data["ratingTxt"],
                data["minutsTxt"],
                data["kmTxt"],
                data["orderTypes"],
              )
              .paddingSymmetric(vertical: Sizes.s8);
        },
      ).paddingSymmetric(horizontal: Sizes.s15),
    );
  }
}
