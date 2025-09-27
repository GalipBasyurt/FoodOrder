import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/ecommerce_search_list_bloc/ecommerce_search_bloc.dart';
import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/widgets/ecommerce_comman_textformfield_hintText_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class AppkartInputWidget {
  Widget appkartTextUi({String? title, Color? textColor}) {
    return TextWidgetsCommon(
      textAlign: TextAlign.start,
      text: title ?? appkartMainFont.classicForm,
      style: AppCss.interMedium16.textColor(
        textColor ?? appTheme.appkartBottomColor,
      ),
    );
  }

  Widget stripedProgressBarUi(context) {
    return Stack(
      children: [
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Container(
            height: 8,
            width: MediaQuery.of(context).size.width * 0.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade600, Colors.blue.shade600],
                tileMode: TileMode.repeated,
                transform: GradientRotation(0.785398), // 45 degrees
                stops: [0.0, 0.5],
              ),
              backgroundBlendMode: BlendMode.srcOver,
              color: Colors.transparent,
              image: DecorationImage(
                image: AssetImage(appkartMainImageAssets.sripedImg),
                repeat: ImageRepeat.repeat,
                alignment: Alignment.centerLeft,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget searchBarUI(context) {
    final color = appColor(context).appTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EcommerceCommanTextformfieldHinttextWidget(
          hintText: language(context, eThemeFont.searchProductHere),
          prefixIcon: Image.asset(
            eImageAssets.searchIcon,
            color: appColor(context).isDarkMode == false
                ? appColor(context).appTheme.ecommerceTitleColor
                : appColor(context).appTheme.lightText,
            height: Sizes.s4,
            width: Sizes.s4,
          ).padding(horizontal: Sizes.s14),
        ).height(Sizes.s45),
        VSpace(Insets.i30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidgetsCommon(
              text: language(context, eThemeFont.recent),
              style: AppCss.latoSemiBold16
                  .letterSpace(0.3)
                  .textColor(color.ecommerceTitleColor),
            ),
            GestureDetector(
              onTap: () {
                context.read<EcommerceSearchBloc>().add(ClearAllSearch());
              },
              child: TextWidgetsCommon(
                text: eThemeFont.clearAll,
                style: AppCss.latoRegular12.textColor(
                  color.ecommerceSeeAllColor,
                ),
              ),
            ),
          ],
        ).padding(horizontal: Sizes.s5, bottom: Sizes.s5),
        BlocBuilder<EcommerceSearchBloc, EcommerceSearchState>(
          builder: (context, state) {
            if (state.recentSearches.isEmpty) {
              return TextWidgetsCommon(
                text: "No recent searches",
                style: AppCss.latoSemiBold16.textColor(
                  color.ecommercePrimaryColor,
                ),
              ).alignment(Alignment.center).paddingOnly(top: Sizes.s60);
            }
            return ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: state.recentSearches.length,
              itemBuilder: (context, index) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidgetsCommon(
                      text: state.recentSearches[index]['searchName'] ?? 'ggg',
                      style: AppCss.latoRegular14
                          .letterSpace(0.5)
                          .textColor(color.lightText),
                    ).paddingOnly(left: Sizes.s5),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: color.ecommerceTextColor.withValues(alpha: 0.5),
                        size: Sizes.s17,
                      ),
                      onPressed: () => context.read<EcommerceSearchBloc>().add(
                        RemoveSearchItem(index),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }
}
