import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class OrderOnTrainScreen extends StatelessWidget {
  const OrderOnTrainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.only(
                        bottomLeft: Radius.circular(Sizes.s30),
                        bottomRight: Radius.circular(Sizes.s30),
                      ),
                      child: Image.asset(
                        eImageAssets.onTrainImg,
                        // height: Sizes.s184,
                        width: double.infinity,
                      ),
                    ),
                    ImageWithCircleWidgets(
                          image: isArabic(context)
                              ? eImageAssets.rightArrow
                              : eImageAssets.backArrow,
                          imgColor: appColor(
                            context,
                          ).appTheme.white.withValues(alpha: 0.8),
                          backColor: appColor(
                            context,
                          ).appTheme.white.withValues(alpha: 0.2),
                          cHeight: Sizes.s34,
                          cWidth: Sizes.s34,
                          paddingSizeHorizontal: Sizes.s6,
                          paddingSizeVertical: Sizes.s6,
                        )
                        .inkWell(onTap: () => route.pop(context))
                        .paddingOnly(top: Sizes.s20, left: Sizes.s14),
                  ],
                ),
                TextWidgetsCommon(
                  text: appFonts.enterPnr,
                  style: AppCss.metrophobicSemiBold20
                      .letterSpace(0.5)
                      .textHeight(1.5),
                ).paddingOnly(top: Sizes.s20),
                TextWidgetsCommon(
                  text: appFonts.getOrderDeliveredSeat,
                  style: AppCss.metrophobicRegular14
                      .letterSpace(0.5)
                      .textHeight(1.8)
                      .textColor(appColor(context).appTheme.lightText),
                ),
                Column(
                  children: [
                    CommanTextFormFieldWidget(
                      hintText: appFonts.pnrHintText,
                      onChanged: (value) =>
                          context.read<HomeBloc>().add(SearchDataEvent(value)),
                      obscureText: false,
                      maxLines: 1,
                      maxLength: 10,
                      prefixIcon: Image.asset(
                        eImageAssets.trainIcon,
                        color: appColor(context).isDarkMode == false
                            ? null
                            : appTheme.white,
                        height: Sizes.s8,
                        width: Sizes.s8,
                      ).paddingAll(Sizes.s10),
                      readOnly: false,
                      color: appColor(context).isDarkMode == false
                          ? null
                          : appTheme.darkText,
                      hintStyle: AppCss.metrophobicRegular12
                          .letterSpace(0.5)
                          .textColor(
                            appColor(context).isDarkMode == false
                                ? appColor(context).appTheme.lightText
                                : appTheme.white,
                          ),
                      style: AppCss.metrophobicRegular12.textColor(
                        appColor(context).appTheme.lightText,
                      ),
                    ).paddingOnly(top: Sizes.s12),
                    VSpace(Sizes.s32),
                    OrderTrainWidget().listOrderTrain(context),
                    CommanButton(
                      text: appFonts.continueTxt,
                      onTap: () {
                        route.pop(context);
                      },
                    ).paddingOnly(top: Sizes.s38),
                    VSpace(Sizes.s30),
                  ],
                ).paddingSymmetric(horizontal: Sizes.s15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
