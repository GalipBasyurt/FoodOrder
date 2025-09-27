import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_search_with_filter_widget.dart';
import 'package:food_order/widgets/comman_text_with_view_all.dart';

import '../../../../../config.dart';

class HomeScreen extends StatelessWidget {
  final GlobalKey<ScaffoldState>? scaffoldKey;

  const HomeScreen({super.key, this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (scaffoldKey!.currentState!.isDrawerOpen == true) {
          Navigator.of(context).pop(); // Closes the drawer
          return; // Prevents exiting screen
        } else {
          route.pushNamedAndRemoveUntil(
            context,
            routeName.appkartMainDashboard,
          );
          return; // Prevents default back behavior
        }
      },
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return Column(
            children: [
              HomeWidget()
                  .appBarUi(context)
                  .padding(top: Sizes.s22, right: Sizes.s15, bottom: Sizes.s15),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      CommanSearchWithFilterWidget(
                        prefixColor: appColor(context).isDarkMode == false
                            ? appTheme.darkText
                            : appTheme.lightText,
                        contentPaddings: EdgeInsets.only(top: Sizes.s12),
                        filterImageTap: () {
                          showModalBottomSheet<void>(
                            context: context,
                            isScrollControlled: true,
                            builder: (BuildContext context) {
                              return BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 2,
                                  sigmaY: 2,
                                  tileMode: TileMode.clamp,
                                ),
                                child: FilterWidget().filterTypeUi(context),
                              );
                            },
                          );
                        },
                      ).height(Sizes.s46).paddingOnly(right: Sizes.s15),
                      Image.asset(eImageAssets.slidingImg).padding(
                        top: Sizes.s20,
                        right: Sizes.s15,
                        bottom: Sizes.s20,
                      ),
                      CommanTextWithSeeAll(
                        titleText: language(
                          context,
                          language(context, appFonts.foodCategories),
                        ),
                      ).paddingOnly(right: Sizes.s15),
                      Transform.translate(
                        offset: Offset(-Sizes.s5, 0),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: appArray.foodCategories(context).length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            bool isSelected = state.selectedIndex == index;
                            var data = appArray.foodCategories(context)[index];
                            return HomeWidget()
                                .foodCategoriesUi(
                                  context,
                                  index,
                                  isSelected,
                                  data['image'],
                                  data['title'],
                                )
                                .padding(horizontal: Sizes.s5);
                          },
                        ).height(Sizes.s110),
                      ),
                      VSpace(Insets.i5),
                      CommanTextWithSeeAll(
                        titleText: language(
                          context,
                          language(context, appFonts.topDiscount),
                        ),
                      ).paddingOnly(right: Sizes.s15),
                      VSpace(Insets.i5),
                      HomeListWidget().topDiscountUi(context),
                      CommanTextWithSeeAll(
                        titleText: language(
                          context,
                          language(context, appFonts.topBrandOffer),
                        ),
                      ).paddingOnly(
                        top: Sizes.s5,
                        right: Sizes.s15,
                        bottom: Sizes.s15,
                      ),
                      HomeListWidget().topBrandListUi(context),
                      CommanTextWithSeeAll(
                        titleText: language(
                          context,
                          language(context, appFonts.featuredRestaurants),
                        ),
                      ).paddingOnly(
                        top: Sizes.s20,
                        right: Sizes.s15,
                        bottom: Sizes.s12,
                      ),
                      HomeWidget().featuredRestaurantsUi(context),
                      VSpace(Sizes.s20),
                    ],
                  ),
                ),
              ),
            ],
          ).padding(left: Sizes.s15);
        },
      ),
    );
  }
}
