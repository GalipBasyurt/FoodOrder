import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/bottom_bloc/setting_bloc/setting_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/payment_option_bloc/payment_option_bloc.dart';
import 'package:food_order/config.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_square_check_box_widget.dart';
import 'package:food_order/widgets/comman_title_with_textformField.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/commonRadioBtn.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

class AddNewAddressWidget {
  Widget buildTab(
    BuildContext context,
    imageIcon,
    String title,
    int index,
    int selectedIndex,
  ) {
    bool isSelected = selectedIndex == index;
    return Tab(
      child: Container(
        height: Sizes.s32,
        width: Sizes.s76,
        decoration: BoxDecoration(
          color: isSelected
              ? appColor(context).appTheme.foodPrimaryColor
              : (appColor(context).isDarkMode == false
                    ? appColor(context).appTheme.elementBg
                    : appColor(context).appTheme.foodBottomColor),
          borderRadius: BorderRadius.circular(Sizes.s7),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              imageIcon,
              color: isSelected
                  ? appColor(context).appTheme.black
                  : appColor(context).appTheme.lightText,
              width: Sizes.s16,
              height: Sizes.s16,
            ).paddingOnly(right: Sizes.s2),
            TextWidgetsCommon(
              text: title,
              style: AppCss.metrophobicRegular14
                  .letterSpace(0.5)
                  .textColor(
                    isSelected
                        ? appColor(context).appTheme.black
                        : appColor(context).appTheme.lightText,
                  ),
            ).alignment(Alignment.centerLeft),
          ],
        ),
      ),
    );
  }

  Widget buildTabBarView(context) {
    bool isChecked = false;
    return SingleChildScrollView(
      child: Column(
        children: [
          CommanTitleWithTextformfield(
            titleText: appFonts.fullName,
            hintText: appFonts.enterYourName,
          ),
          CommanTitleWithTextformfield(
            titleText: appFonts.foodPhoneNo,
            hintText: appFonts.enterYourPhoneNo,
          ),
          CommanTitleWithTextformfield(
            titleText: appFonts.streetAddress,
            hintText: appFonts.enterYourStreetAddress,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 1,
                child: CommanTitleWithTextformfield(
                  titleText: appFonts.city,
                  hintText: appFonts.enterYourCity,
                ).paddingOnly(right: Sizes.s15),
              ),
              Expanded(
                flex: 1,
                child: CommanTitleWithTextformfield(
                  titleText: appFonts.zIPCode,
                  hintText: appFonts.enterYourZIPCode,
                ),
              ),
            ],
          ),
          CommanTitleWithTextformfield(
            titleText: appFonts.country,
            hintText: appFonts.enterYourCountry,
          ),
          Row(
            children: [
              BlocBuilder<SettingBloc, SettingState>(
                builder: (context, state) {
                  final bool isSelected = state.selected == true;
                  return CommanSquareCheckBoxWidget(
                    onTap: () => context.read<SettingBloc>().add(
                      RadioButtonSelect(!isSelected),
                    ),
                    isSelected: isSelected,
                    checkConWidth: Sizes.s18,
                    checkConHeight: Sizes.s18,
                    shape: BoxShape.rectangle,
                    iconColor: appColor(context).appTheme.black,
                    checkFillContainerColor: appColor(
                      context,
                    ).appTheme.foodPrimaryColor,
                    borderColor: appTheme.ecommerceLightColor.withValues(
                      alpha: 0.001,
                    ),
                    checkFillColor: appTheme.ecommerceLightColor.withValues(
                      alpha: 0.10,
                    ),
                    unSelectedConWidth: Sizes.s18,
                    unSelectedConHeight: Sizes.s18,
                  );
                },
              ).padding(right: Sizes.s8),
              TextWidgetsCommon(
                text: appFonts.setDefaultAddress,
                style: AppCss.metrophobicMedium14
                    .letterSpace(0.5)
                    .textColor(appTheme.darkText),
              ),
            ],
          ).paddingOnly(top: Sizes.s5, bottom: Sizes.s30),
          CommanButton(text: appFonts.saveAddress).inkWell(
            onTap: () => route.pushNamed(context, routeName.myAddressScreen),
          ),
        ],
      ).paddingSymmetric(vertical: Sizes.s15),
    );
  }

  Widget cardAddressUi(
    context,
    indexs,
    imageName,
    title,
    subtitle,
    zipCode, {
    GestureTapCallback? onTap,
    bool? radioBtn,
    isDisplayRadio,
    Color? selectedColorRadioBtn,
    colors,
  }) {
    final color = appColor(context).appTheme;
    return Container(
      margin: EdgeInsets.symmetric(vertical: Sizes.s12),
      decoration: CommanWidget().boxShadowRoundedCorner(
        context,
        appColor(context).isDarkMode == false ? 30 : 0,
        offset: Offset(
          appColor(context).isDarkMode == false ? 15 : 0,
          appColor(context).isDarkMode == false ? 15 : 0,
        ),
        boxShadowColor: appTheme.foodShadowColors.withValues(alpha: 0.25),
        colors:
            colors ??
            (appColor(context).isDarkMode == false
                ? null
                : appTheme.petDarkColor),
        borderColors: appColor(context).isDarkMode == false
            ? appColor(context).appTheme.white
            : appColor(context).appTheme.foodRatingColors,
        spreadRadius: 0,
      ),
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.only(right: Sizes.s12),
            height: Sizes.s85,
            width: Sizes.s75,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(AppRadius.r10)),
              image: DecorationImage(
                image: AssetImage(eImageAssets.map),
                fit: BoxFit.fill,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          imageName,
                          color: appColor(context).isDarkMode == true
                              ? appTheme.white
                              : appTheme.black,
                          height: Sizes.s20,
                          width: Sizes.s20,
                        ).paddingOnly(right: Sizes.s6),
                        TextWidgetsCommon(
                          text: title,
                          style: AppCss.metrophobicMedium18
                              .letterSpace(0.3)
                              .textColor(color.darkText),
                        ),
                      ],
                    ),
                    isDisplayRadio == true
                        ? CommonRadioBtn(
                            onTap: onTap,
                            isSelected: radioBtn,
                            unSelectedColor:
                                appColor(context).isDarkMode == false
                                ? null
                                : appTheme.white,
                            isSelectedColor: selectedColorRadioBtn,
                          )
                        : SizedBox.shrink(),
                  ],
                ),
                TextWidgetsCommon(
                  text: subtitle,
                  style: AppCss.metrophobicRegular12
                      .textHeight(1.6)
                      .letterSpace(0.9)
                      .textColor(color.lightText),
                ).paddingOnly(top: Sizes.s6, right: Sizes.s10),
                TextWidgetsCommon(
                  text: "ZipCode : $zipCode",
                  style: AppCss.metrophobicRegular12.textColor(color.lightText),
                ).paddingOnly(
                  top: Sizes.s6,
                  right: isArabic(context) ? Sizes.s10 : Sizes.s0,
                ),
              ],
            ),
          ),
        ],
      ).paddingAll(Sizes.s11),
    );
  }

  Widget addressList(
    context,
    List<Map<String, dynamic>> addressList, {
    bool? isDisplayRadio,
    Color? selectedColorRadioBtn,
    Color? backColor,
  }) {
    return BlocBuilder<PaymentOptionBloc, PaymentOptionState>(
      builder: (context, state) {
        return ListView.builder(
          itemCount: addressList!.length,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return AddNewAddressWidget()
                .cardAddressUi(
                  context,
                  index,
                  addressList[index]["imageName"],
                  addressList[index]["title"],
                  addressList[index]["address"],
                  addressList[index]["zipCode"],
                  onTap: () => context.read<PaymentOptionBloc>().add(
                    SelectPaymentOption(index),
                  ),
                  radioBtn:
                      context.watch<PaymentOptionBloc>().state.selectedOption ==
                      index,
                  colors: backColor,
                  selectedColorRadioBtn:
                      selectedColorRadioBtn ?? appTheme.plantPrimaryColor,
                  isDisplayRadio: isDisplayRadio,
                )
                .inkWell(
                  onTap: () => context.read<PaymentOptionBloc>().add(
                    SelectPaymentOption(index),
                  ),
                );
          },
        );
      },
    );
  }
}
