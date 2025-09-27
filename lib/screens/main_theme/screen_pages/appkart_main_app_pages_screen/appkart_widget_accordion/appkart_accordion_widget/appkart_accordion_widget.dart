import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/exspontile_custom_bloc/accordion_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/payment_option_bloc/payment_option_bloc.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../../config.dart';

class AppkartAccordionWidget {
  Widget titleDescription(context, index, item, isExpanded, {double? height}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () =>
              context.read<AccordionBloc>().add(ToggleAccordionItem(index)),
          child: Container(
            alignment: Alignment.center,
            height: height,
            margin: EdgeInsets.only(bottom: Sizes.s10),
            padding: EdgeInsets.symmetric(horizontal: Sizes.s12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidgetsCommon(
                  text: item["title"],
                  style: AppCss.interMedium16.textColor(
                    appColor(context).appTheme.appkartHomeTitleColor,
                  ),
                ),
                Icon(
                  isExpanded ? Icons.remove : Icons.add,
                  size: Sizes.s20,
                  color: Colors.grey[700],
                ),
              ],
            ),
          ),
        ),
        if (isExpanded)
          TextWidgetsCommon(
            text: item["content"],
            style: AppCss.interRegular14
                .textHeight(1.5)
                .textColor(appTheme.appkartUnselectedBottomColor),
          ).padding(horizontal: Sizes.s10, bottom: Sizes.s12),
      ],
    );
  }

  Widget secondAccordion(context) {
    return BlocBuilder<AccordionBloc, AccordionState>(
      builder: (context, state) {
        final expandedIndex = state.expandedIndex;
        return ListView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: appkartMainArray.accordionItems.length,
          itemBuilder: (context, index) {
            final item = appkartMainArray.accordionItems[index];
            final isExpanded = index == expandedIndex;
            return Column(
              children: [
                GestureDetector(
                  onTap: () => context.read<AccordionBloc>().add(
                    ToggleAccordionItem(index),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: Sizes.s10),
                    padding: EdgeInsets.symmetric(horizontal: Sizes.s12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidgetsCommon(
                          text: item["title"],
                          style: AppCss.interMedium16.textColor(
                            appColor(context).appTheme.appkartHomeTitleColor,
                          ),
                        ),
                        Icon(
                          isExpanded ? Icons.remove : Icons.add,
                          size: Sizes.s20,
                          color: Colors.grey[700],
                        ),
                      ],
                    ),
                  ),
                ),
                if (isExpanded)
                  TextWidgetsCommon(
                    text: item["content"],
                    style: AppCss.interRegular14
                        .textHeight(1.5)
                        .textColor(appTheme.appkartUnselectedBottomColor),
                  ).padding(horizontal: Sizes.s10, bottom: Sizes.s12),
                if (index < appkartMainArray.accordionItems.length - 1)
                  Divider(
                    color: appTheme.dividerClr,
                    thickness: 1,
                  ).paddingOnly(bottom: Sizes.s5),
              ],
            );
          },
        );
      },
    );
  }

  Widget checkRadioBtnUi(context, {String? title}) {
    return Container(
      margin: EdgeInsets.only(bottom: Sizes.s20),
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.symmetric(vertical: Sizes.s16, horizontal: Sizes.s20),
      decoration: CommanWidget().boxShadowRoundedCornerAppkartMain(context),
      child: TextWidgetsCommon(
        text: title ?? appkartMainFont.checkbox,
        style: AppCss.interMedium16.textColor(appTheme.appkartBottomColor),
      ),
    );
  }

  Widget checkBoxListUi() {
    return ListView.builder(
      itemCount: appkartMainArray.checkLists.length,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<PaymentOptionBloc, PaymentOptionState>(
              builder: (context, state) {
                bool? isSelected = state.selectedOption == index;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(Sizes.s6),
                      width: Sizes.s20,
                      height: Sizes.s20,
                      color: appTheme.hotelSortByColor,
                      child: GestureDetector(
                        onTap: () => context.read<PaymentOptionBloc>().add(
                          SelectPaymentOption(index),
                        ),
                        child: Container(
                          width: Sizes.s10,
                          height: Sizes.s10,
                          color: isSelected
                              ? appTheme.appkartBottomColor
                              : appTheme.hotelSortByColor,
                        ),
                      ),
                    ),
                    TextWidgetsCommon(
                      text: appkartMainArray.checkLists[index]["radioName"],
                      style: AppCss.poppinsMedium14.textHeight(1.5),
                    ).paddingOnly(left: Sizes.s15),
                  ],
                );
              },
            ).paddingOnly(bottom: Sizes.s20),
          ],
        );
      },
    );
  }
}
