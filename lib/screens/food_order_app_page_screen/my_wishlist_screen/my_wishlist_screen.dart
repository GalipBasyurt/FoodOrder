import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../../config.dart';

class MyWishlistScreen extends StatelessWidget {
  const MyWishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(Sizes.s70),
            child: CommanWidget()
                .appBar(context, language(context, appFonts.myWishlist))
                .paddingOnly(top: Sizes.s10),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.filteredFoodCategories.length,
                      itemBuilder: (context, index) {
                        return CommanTopDiscounts(
                              indexData: index,
                              isSelected: true,
                              isRatingColor: true,
                              isMyWishList: true,
                              ratingColor: appColor(context).isDarkMode == false
                                  ? appTheme.elementBg
                                  : appTheme.darkText,
                              imageName:
                                  state.filteredFoodCategories[index]['image'],
                              title:
                                  state.filteredFoodCategories[index]['title'],
                              ratingText: state
                                  .filteredFoodCategories[index]['ratingTxt'],
                              delivery: state
                                  .filteredFoodCategories[index]['delivery'],
                              minutsTxt: state
                                  .filteredFoodCategories[index]['minutsTxt'],
                            )
                            .inkWell(
                              onTap: () => route.pushNamed(
                                context,
                                routeName.foodRestaurantsDetailsScreen,
                              ),
                            )
                            .paddingSymmetric(vertical: Sizes.s2);
                      },
                    );
                  },
                ),
              ],
            ).padding(horizontal: Sizes.s15, top: Sizes.s10),
          ),
        ),
      ),
    );
  }
}
