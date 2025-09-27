import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class HotelCommanTitleWithTextformfield extends StatelessWidget {
  final String? titleText;
  final String? hintText;
  final String? errorText;
  final String? prefixImageName;
  final TextEditingController? controller;
  final TextInputType? keybordType;
  final ValueChanged<String>? onChanged;
  final int? minLine;
  final int? maxLine;
  final int? maxLength;
  final FormFieldValidator<dynamic>? validator;
  final TextStyle? titleTextStyle;
  final TextStyle? hintTextStyle;
  final Color? color, borderColor;
  final Widget? prefixIcon;
  final Widget? sufixIcon;
  final bool? obscureText;
  final bool? isPrefixIcon;
  final TextStyle? hintStyle;
  final double? textSp;

  const HotelCommanTitleWithTextformfield({
    super.key,
    this.titleText,
    this.hintText,
    this.errorText,
    this.keybordType,
    this.validator,
    this.maxLength,
    this.minLine,
    this.maxLine,
    this.controller,
    this.onChanged,
    this.titleTextStyle,
    this.hintTextStyle,
    this.color,
    this.prefixIcon,
    this.sufixIcon,
    this.prefixImageName,
    this.obscureText,
    this.hintStyle,
    this.isPrefixIcon,
    this.textSp,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleText == ""
            ? SizedBox.shrink()
            : TextWidgetsCommon(
                text: titleText,
                style: AppCss.mulishSemiBold14
                    .letterSpace(0.3)
                    .textColor(appColor(context).appTheme.chattingDarkColor),
              ).paddingOnly(bottom: Sizes.s10, top: textSp ?? Sizes.s18),
        Container(
          decoration: CommanWidget().hotelBoxShadowRoundedCorner(
            context,
            borderColor: appColor(context).isDarkMode == false
                ? null
                : appColor(
                    context,
                  ).appTheme.hotelDarkModeColor.withValues(alpha: 0.9),
          ),
          child: CommanTextFormFieldWidget(
            controller: controller,
            hintText: hintText,
            style: AppCss.mulishMedium14
                .letterSpace(0.3)
                .textColor(appColor(context).appTheme.lightText),
            hintStyle:
                hintStyle ??
                AppCss.mulishMedium14
                    .letterSpace(0.3)
                    .textColor(appColor(context).appTheme.lightText),
            keyboardType: keybordType ?? TextInputType.text,
            maxLength: maxLength,
            onChanged: onChanged,
            obscureText: obscureText,
            minLines: minLine ?? 1,
            maxLines: maxLine ?? 1,
            validator: validator,
            courseColor: appTheme.hotelBookingPrimaryColor,
            prefixIcon: isPrefixIcon == false
                ? null
                : Container(
                    padding: isPrefixIcon == false
                        ? EdgeInsets.zero
                        : EdgeInsets.only(
                            left: Sizes.s15,
                            right: Sizes.s10,
                            top: Sizes.s15,
                            bottom: Sizes.s15,
                          ),
                    child: Image.asset(
                      prefixImageName ?? groceryImageAssets.sms,
                      color: appColor(context).isDarkMode == false
                          ? null
                          : appTheme.white,
                      height: Sizes.s20,
                      width: Sizes.s20,
                    ),
                  ),
            suffixIcon: sufixIcon,
            color:
                color ??
                (appColor(context).isDarkMode == false
                    ? appColor(context).appTheme.white.withValues(alpha: 0.05)
                    : appTheme.hotelDarkModeColor),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.r8),
              borderSide: BorderSide(
                color:
                    borderColor ??
                    (appColor(context).isDarkMode == false
                        ? appColor(context).appTheme.hotelBookingPrimaryColor
                              .withValues(alpha: 0.1)
                        : appTheme.white.withValues(alpha: 0.1)),
                width: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
