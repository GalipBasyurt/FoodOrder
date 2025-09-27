import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/comman_widget%20copy.dart';

import '../../config.dart';

class LearningCommanTitleWithTextformfield extends StatelessWidget {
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
  final Color? color;
  final Widget? prefixIcon;
  final Widget? sufixIcon;
  final bool? obscureText;
  final bool? isPrefixIcon;
  final TextStyle? hintStyle;
  final double? textSp;

  const LearningCommanTitleWithTextformfield({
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
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: CommanWidget().learningBoxShadowRoundedCorner(
        context,
        colors: appColor(context).isDarkMode == false
            ? null
            : appColor(context).appTheme.groceryDarkColor,
      ),
      child: CommanTextFormFieldWidget(
        controller: controller,
        hintText: hintText,
        style: AppCss.outfitRegular14.textColor(
          appColor(context).appTheme.ecommerceDarkColor,
        ),
        hintStyle:
            hintStyle ??
            AppCss.outfitRegular14.textColor(
              appColor(context).appTheme.lightText,
            ),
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
                : appColor(
                    context,
                  ).appTheme.groceryDarkColor.withValues(alpha: 0.05)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.r8),
          borderSide: BorderSide(
            color: appColor(context).isDarkMode == false
                ? appColor(
                    context,
                  ).appTheme.hotelBookingPrimaryColor.withValues(alpha: 0.1)
                : appColor(context).appTheme.groceryDarkColor,
            width: 1,
          ),
        ),
      ),
    );
  }
}
