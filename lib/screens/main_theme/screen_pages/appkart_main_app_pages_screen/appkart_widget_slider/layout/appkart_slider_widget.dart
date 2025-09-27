import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/food_restaurants_details/food_restaurants_details_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/hotel_choose_room_widget.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';

import '../../../../../../config.dart';

class AppkartSliderWidget {
  Widget plantSlider(context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: EdgeInsets.only(top: Sizes.s180),
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            color: appColor(context).isDarkMode == false
                ? appTheme.dividerClr
                : appTheme.groceryDarkColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(AppRadius.r50),
              topRight: Radius.circular(AppRadius.r50),
            ),
          ),
        ),
        Positioned(
          top: Sizes.s40,
          left: Sizes.s30,
          right: Sizes.s30,
          child: HotelChooseRoomWidget().sliderWithIndicatorUi(
            context,
            plantArray.imageUrlsData.map((image) {
              return HotelChooseRoomWidget().imageData(
                context,
                image,
                fit: BoxFit.fill,
                imageHeight: Sizes.s300,
                width: Sizes.s280,
              );
            }).toList(),
            plantArray.imageUrlsData.length,
            6.0,
            activeSize: Size(8, 8),
            imageHeight: 0.24,
            spceingBetweenDot: 0.5,
            activeColor: appTheme.plantPrimaryColor,
            inactiveColor: appTheme.plantPrimaryColor.withValues(alpha: 0.2),
          ),
        ),
      ],
    ).height(Sizes.s300);
  }

  Widget foodOrderSlider(context) {
    final color = appColor(context).appTheme;
    final List<Widget> imageSliders = appArray.imageUrls.map((image) {
      return ClipRRect(
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(AppRadius.r20),
          bottomLeft: Radius.circular(AppRadius.r20),
        ),
        child: Image.asset(image, fit: BoxFit.cover, width: double.infinity),
      );
    }).toList();
    return BlocBuilder<FoodRestaurantsDetailsBloc, FoodRestaurantsDetailsState>(
      builder: (context, state) {
        return Stack(
          alignment: Alignment.center,
          children: [
            CarouselSlider(
              items: imageSliders,
              options: CarouselOptions(
                height: MediaQuery.of(context).size.height * 0.23,
                autoPlay: true,
                viewportFraction: 1.0,
                onPageChanged: (index, reason) => context
                    .read<FoodRestaurantsDetailsBloc>()
                    .add(UpdateIndexEvent(index)),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Transform.translate(
                  offset: Offset(Sizes.s0, -Sizes.s20),
                  child:
                      ImageWithCircleWidgets(
                            image: eImageAssets.backArrow,
                            imgColor: color.white.withValues(alpha: 0.8),
                            backColor: color.white.withValues(alpha: 0.2),
                            cHeight: Sizes.s34,
                            cWidth: Sizes.s34,
                            paddingSizeHorizontal: Sizes.s6,
                            paddingSizeVertical: Sizes.s6,
                          )
                          .paddingOnly(left: Sizes.s14)
                          .inkWell(onTap: () => route.pop(context)),
                ),
                Transform.translate(
                  offset: Offset(Sizes.s0, -Sizes.s20),
                  child: ImageWithCircleWidgets(
                    image: eImageAssets.searchIcon,
                    imgColor: color.white.withValues(alpha: 0.8),
                    backColor: color.white.withValues(alpha: 0.2),
                    cHeight: Sizes.s34,
                    cWidth: Sizes.s34,
                    paddingSizeHorizontal: Sizes.s8,
                    paddingSizeVertical: Sizes.s8,
                  ).paddingOnly(right: Sizes.s14),
                ),
              ],
            ),
            Positioned(
              bottom: Sizes.s5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(imageSliders.length, (index) {
                  bool isActive = state.currentIndex == index;
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 2),
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: isActive
                          ? Border.all(color: color.white, width: 1)
                          : null,
                    ),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: isActive ? Sizes.s8 : Sizes.s8,
                      height: isActive ? Sizes.s8 : Sizes.s8,
                      decoration: BoxDecoration(
                        color: isActive
                            ? color.white
                            : color.white.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        );
      },
    );
  }
}
