import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AllFoodCategoriesScreen extends StatelessWidget {
  const AllFoodCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(context, language(context, appFonts.foodCategories))
            .paddingOnly(top: Sizes.s10),
      ),
      body: SingleChildScrollView(
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: appArray.allFoodCategoriesList.length,
          itemBuilder: (context, index) {
            var data = appArray.allFoodCategoriesList[index];
            return Center(
              child: Container(
                height: Sizes.s70,
                width: double.infinity,
                margin: EdgeInsets.only(
                  top: Sizes.s15,
                  bottom: Sizes.s15,
                  left: Sizes.s18,
                  right: Sizes.s30,
                ),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(eImageAssets.foodCategoriesBg),
                    fit: BoxFit.fill,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.centerLeft,
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: Sizes.s28,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextWidgetsCommon(
                            text: language(context, data["title"]),
                            style: AppCss.metrophobicSemiBold16.letterSpace(
                              0.8,
                            ),
                          ).paddingOnly(bottom: Sizes.s6),
                          TextWidgetsCommon(
                            text: language(context, data["subTitle"]),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: AppCss.metrophobicMedium14
                                .letterSpace(0.8)
                                .textColor(
                                  appColor(context).appTheme.lightText,
                                ),
                          ).width(Sizes.s215),
                        ],
                      ),
                    ),
                    Positioned(
                      right: -Sizes.s14,
                      top: -Sizes.s22,
                      bottom: -Sizes.s20,
                      child: Image.asset(
                        data["imageName"],
                        width: Sizes.s82,
                        height: Sizes.s82,
                      ),
                    ),
                  ],
                ),
              ),
            ).inkWell(
              onTap: () {
                final homeBloc = BlocProvider.of<HomeBloc>(context);
                homeBloc.add(SelectFoodCategories(index));
                route.pushNamed(
                  context,
                  routeName.foodCategoriesSearchOtherCategoriesScreen,
                  arg: {"title": data["title"]},
                );
              },
            );
          },
        ),
      ),
    );
  }
}
