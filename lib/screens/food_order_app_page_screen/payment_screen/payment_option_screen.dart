import 'package:dotted_line/dotted_line.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/payment_option_bloc/payment_option_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class PaymentOptionScreen extends StatelessWidget {
  const PaymentOptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(Sizes.s70),
            child: CommanWidget()
                .appBar(context, appFonts.paymentOption)
                .paddingOnly(top: Sizes.s10),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AddCartWidget().deliveryAddressUi(context),
                BlocBuilder<PaymentOptionBloc, PaymentOptionState>(
                  builder: (context, state) {
                    return ListView.builder(
                      itemCount: appArray.paymentList(context).length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        bool isLastIndex =
                            index == appArray.paymentList(context).length - 1;
                        var data = appArray.paymentList(context);
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (index == 0) ...[
                              TextWidgetsCommon(
                                text: appFonts.creditDebit,
                                style: AppCss.metrophobicSemiBold16
                                    .letterSpace(0.5)
                                    .textColor(color.darkText),
                              ),
                              VSpace(Insets.i25),
                              Container(
                                decoration: CommanWidget()
                                    .boxShadowRoundedCorner(context, 11.0),
                                child:
                                    Column(
                                      children: [
                                        PaymentWidget().otherPaymentUi(
                                          context,
                                          data[0]["paymentLogo"],
                                          data[0]["paymentName"],
                                          () => context
                                              .read<PaymentOptionBloc>()
                                              .add(SelectPaymentOption(0)),
                                          state.selectedOption == 0,
                                          appFonts.expiresMonthDate,
                                          imageBackColor:
                                              appColor(context).isDarkMode ==
                                                  false
                                              ? null
                                              : appTheme.groceryDarkColor,
                                          unSelectedColorRadioBtn:
                                              appColor(context).isDarkMode ==
                                                  false
                                              ? appTheme.black
                                              : appTheme.white,
                                        ),
                                        DottedLine(
                                          dashColor: color.dashColor,
                                        ).marginSymmetric(vertical: Sizes.s7),
                                        // VisaCard
                                        PaymentWidget().otherPaymentUi(
                                          context,
                                          data[1]["paymentLogo"],
                                          data[1]["paymentName"],
                                          () => context
                                              .read<PaymentOptionBloc>()
                                              .add(SelectPaymentOption(1)),
                                          state.selectedOption == 1,
                                          appFonts.expiresMonthDate,
                                          imageBackColor:
                                              appColor(context).isDarkMode ==
                                                  false
                                              ? null
                                              : appTheme.groceryDarkColor,
                                          unSelectedColorRadioBtn:
                                              appColor(context).isDarkMode ==
                                                  false
                                              ? appTheme.black
                                              : appTheme.white,
                                        ),
                                        PaymentWidget().addNewCardUi(context),
                                        //add new card ui
                                      ],
                                    ).padding(
                                      horizontal: Sizes.s15,
                                      bottom: Sizes.s20,
                                      top: Sizes.s6,
                                    ),
                              ),
                            ] else if (index == 1) ...[
                              SizedBox(),
                              // Skipping VisaCard Since It's Already Shown Inside Index 0
                              TextWidgetsCommon(
                                text: appFonts.otherPayment,
                                style: AppCss.metrophobicSemiBold16
                                    .letterSpace(0.5)
                                    .textColor(color.darkText),
                              ),
                            ] else if (!isLastIndex) ...[
                              PaymentWidget().otherPaymentUi(
                                context,
                                data[index]["paymentLogo"],
                                data[index]["paymentName"],
                                () => context.read<PaymentOptionBloc>().add(
                                  SelectPaymentOption(index),
                                ),
                                context
                                        .watch<PaymentOptionBloc>()
                                        .state
                                        .selectedOption ==
                                    index,
                                null,
                                imageBackColor:
                                    appColor(context).isDarkMode == false
                                    ? null
                                    : appTheme.foodDarkColor,
                                unSelectedColorRadioBtn:
                                    appColor(context).isDarkMode == false
                                    ? appTheme.black
                                    : appTheme.white,
                              ),
                            ] else ...[
                              TextWidgetsCommon(
                                text: appFonts.payOnDelivery,
                                style: AppCss.metrophobicSemiBold16
                                    .letterSpace(0.4)
                                    .textHeight(1.9),
                              ),
                              PaymentWidget()
                                  .otherPaymentUi(
                                    context,
                                    data[index]["paymentLogo"],
                                    data[index]["paymentName"],
                                    () => context.read<PaymentOptionBloc>().add(
                                      SelectPaymentOption(index),
                                    ),
                                    context
                                            .watch<PaymentOptionBloc>()
                                            .state
                                            .selectedOption ==
                                        index,
                                    appFonts.linkVenmo,
                                    cashOnDeliveryBackColor: appTheme.hintText
                                        .withValues(alpha: 0.2),
                                    unSelectedColorRadioBtn:
                                        appColor(context).isDarkMode == false
                                        ? appTheme.black
                                        : appTheme.white,
                                  )
                                  .paddingOnly(right: Sizes.s18),
                            ],
                          ],
                        ).paddingSymmetric(vertical: Sizes.s8);
                      },
                    );
                  },
                ),
                BlocBuilder<DashboardBloc, DashboardState>(
                  builder: (context, state) {
                    return CommanButton(
                      text: state.selectedIndex == 3
                          ? "Change"
                          : language(context, appFonts.payNow),
                      onTap: () {
                        if (state.selectedIndex == 3) {
                          Navigator.pop(context);
                        } else {
                          Navigator.pushNamed(
                            context,
                            routeName.trackingOrderScreen,
                          );
                        }
                      },
                    );
                  },
                ),
              ],
            ).padding(horizontal: Sizes.s15, top: Sizes.s15, bottom: Sizes.s10),
          ),
        ),
      ),
    );
  }
}
