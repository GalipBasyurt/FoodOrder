import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../../config.dart';

class ApplyCouponScreen extends StatelessWidget {
  final String? appBarTitle;
  final bool? backIconDisplay;

  const ApplyCouponScreen({super.key, this.appBarTitle, this.backIconDisplay});

  @override
  Widget build(BuildContext context) {
    // final color = appColor(context).appTheme;
    return Scaffold(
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
              context,
              language(context, appBarTitle ?? appFonts.applyCoupon),
              showBackButton: backIconDisplay ?? true,
            )
            .paddingOnly(top: Sizes.s10),
      ),
      body: PopScope(
        canPop: true,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) return;
          BlocProvider.of<DashboardBloc>(context).add(TabSelectedEvent(0));
        },
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              CommanTextFormFieldWidget(
                hintText: language(context, appFonts.searchTxt),
                hintStyle: AppCss.metrophobicRegular14.textColor(
                  appColor(context).appTheme.lightText,
                ),
                color: appColor(context).appTheme.foodElementBgColor,
                prefixIcon: Image.asset(
                  eImageAssets.searchIcon,
                  color: appColor(
                    context,
                  ).appTheme.lightText.withValues(alpha: 0.8),
                  height: Sizes.s3,
                  width: Sizes.s3,
                ).padding(left: Sizes.s6, right: 0, vertical: Sizes.s14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(AppRadius.r6)),
                  borderSide: BorderSide(
                    color: appColor(context).appTheme.trans,
                    width: Sizes.s2,
                  ),
                ),
                obscureText: false,
                readOnly: false,
                style: AppCss.metrophobicRegular14.textColor(
                  appColor(context).appTheme.lightText,
                ),
              ).paddingOnly(bottom: Sizes.s20, top: Sizes.s10),
              ListView.builder(
                itemCount: appArray.applyCouponList(context).length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  var data = appArray.applyCouponList(context)[index];
                  return ApplyCouponWidget().applyCouponUi(
                    context,
                    index,
                    data,
                  );
                },
              ).paddingOnly(bottom: Sizes.s20),
            ],
          ).padding(horizontal: Sizes.s15),
        ),
      ),
    );
  }
}
