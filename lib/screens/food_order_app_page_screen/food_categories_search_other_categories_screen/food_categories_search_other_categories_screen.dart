import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_search_with_filter_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class FoodCategoriesSearchOtherCategoriesScreen extends StatelessWidget {
  const FoodCategoriesSearchOtherCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    String title = args?["title"] ?? "Categories"; // Handle null safety
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(Sizes.s70),
            child: CommanWidget()
                .appBar(context, title)
                .paddingOnly(top: Sizes.s10),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                CommanSearchWithFilterWidget(
                  prefixColor: appColor(context).isDarkMode == false
                      ? appTheme.darkText
                      : appTheme.lightText,
                  filterImageTap: () {
                    showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      builder: (BuildContext context) {
                        return FilterWidget().filterTypeUi(context);
                      },
                    );
                  },
                ).padding(
                  top: Sizes.s10,
                  bottom: Sizes.s30,
                  horizontal: Sizes.s5,
                ),
                BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    return state.filteredFoodCategories.isEmpty
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              TextWidgetsCommon(
                                text: appFonts.noResultFound,
                                textAlign: TextAlign.center,
                                style: AppCss.metrophobicBold18
                                    .letterSpace(0.5)
                                    .textColor(
                                      appColor(context).appTheme.darkText,
                                    ),
                              ).paddingOnly(bottom: Sizes.s15),
                              TextWidgetsCommon(
                                text: appFonts.pleaseTryAnotherKeywords,
                                textAlign: TextAlign.center,
                                style: AppCss.metrophobicRegular14
                                    .letterSpace(0.5)
                                    .textColor(
                                      appColor(context).appTheme.lightText,
                                    )
                                    .textHeight(1.4),
                              ),
                            ],
                          ).paddingSymmetric(horizontal: Sizes.s15)
                        : ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: state.filteredFoodCategories.length,
                            itemBuilder: (context, index) {
                              return CommanTopDiscounts(
                                indexData: index,
                                isSelected: true,
                                isRatingColor: true,
                                ratingColor:
                                    appColor(context).isDarkMode == false
                                    ? appTheme.elementBg
                                    : appTheme.darkText,
                                imageName: state
                                    .filteredFoodCategories[index]['image'],
                                title: state
                                    .filteredFoodCategories[index]['title'],
                                ratingText: state
                                    .filteredFoodCategories[index]['ratingTxt'],
                                delivery: state
                                    .filteredFoodCategories[index]['delivery'],
                                minutsTxt: state
                                    .filteredFoodCategories[index]['minutsTxt'],
                              ).paddingSymmetric(vertical: Sizes.s2);
                            },
                          );
                  },
                ),
              ],
            ).paddingSymmetric(horizontal: Sizes.s15),
          ),
        ),
      ),
    );
  }
}
