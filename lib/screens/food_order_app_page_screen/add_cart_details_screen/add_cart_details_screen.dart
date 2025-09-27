import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'package:food_order/common/extension/spacing.dart';
import 'package:food_order/common/extension/text_style_extensions.dart';
import 'package:food_order/common/extension/widget_extension.dart';
import 'package:food_order/common/theme/app_css.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/screens/food_order_app_page_screen/add_cart_details_screen/layouts/add_cart_widget.dart';
import 'package:food_order/screens/food_order_app_page_screen/food_restaurants_details_screen/restaurants_details_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AddCartDetailsScreen extends StatelessWidget {
  final String? appBarTitle;
  final bool? backIconDisplay;

  const AddCartDetailsScreen({
    super.key,
    this.appBarTitle,
    this.backIconDisplay,
  });

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: appColor(context).isDarkMode == false
              ? null
              : appTheme.darkText,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(Sizes.s70),
            child: CommanWidget()
                .appBar(
                  backgroundColor: appColor(context).isDarkMode == false
                      ? null
                      : appTheme.darkText,
                  imageBackArrowColor: appColor(context).isDarkMode == false
                      ? appTheme.black
                      : appColor(context).appTheme.white,
                  context,
                  language(context, appBarTitle ?? "The Cozy Corner"),
                  showBackButton: backIconDisplay ?? true,
                )
                .paddingOnly(top: 10),
          ),
          body: PopScope(
            canPop: true,
            onPopInvokedWithResult: (bool didPop, Object? result) async {
              if (didPop) return;
              BlocProvider.of<DashboardBloc>(context).add(TabSelectedEvent(0));
            },
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidgetsCommon(
                    text: language(context, appFonts.addItems),
                    style: AppCss.metrophobicSemiBold16.letterSpace(0.5),
                  ),
                  VSpace(Insets.i18),
                  CommonOrderLayout(isAddToCart: true),
                  Transform.scale(
                    scale: 1.05,
                    child: AddCartWidget().couponApplyUi(context),
                  ),
                  AddCartWidget().billingUi(context),
                  AddCartWidget().deliveryAddressUi(context),
                ],
              ).padding(horizontal: Sizes.s15),
            ),
          ),
          bottomNavigationBar: RestaurantsDetailsWidget()
              .bottomViewData(
                context,
                btnName: language(context, appFonts.payNow),
              )
              .paddingOnly(bottom: Sizes.s5),
        ),
      ),
    );
  }
}
