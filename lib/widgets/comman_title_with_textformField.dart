import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../config.dart';

class CommanTitleWithTextformfield extends StatelessWidget {
  final String? titleText;
  final String? hintText;
  final String? errorText;
  final TextEditingController? controller;
  final TextInputType? keybordType;
  final ValueChanged<String>? onChanged;
  final int? minLine;
  final int? maxLine;
  final int? maxLength;
  final FormFieldValidator<dynamic>? validator;
  final List<TextInputFormatter>? inputFormatters;

  const CommanTitleWithTextformfield({
    super.key,
    this.titleText,
    this.hintText,
    this.errorText,
    this.keybordType,
    this.validator,
    this.maxLength,
    this.minLine,
    this.maxLine,
    this.inputFormatters,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidgetsCommon(
          text: titleText,
          style: AppCss.metrophobicSemiBold16
              .letterSpace(0.5)
              .textColor(appColor(context).appTheme.darkText),
        ).paddingOnly(bottom: Sizes.s10, top: Sizes.s10),
        CommanTextFormFieldWidget(
          color: appColor(context).isDarkMode == false
              ? appColor(context).appTheme.elementBg
              : appColor(context).appTheme.foodBottomColor,
          controller: controller,
          hintText: hintText,
          hintStyle: AppCss.metrophobicRegular14.textColor(
            appColor(context).isDarkMode == false
                ? appColor(context).appTheme.lightText
                : appTheme.lightText,
          ),
          keyboardType: keybordType ?? TextInputType.text,
          maxLength: maxLength,
          inputFormatters: inputFormatters,
          onChanged: onChanged,
          minLines: minLine ?? 1,
          maxLines: maxLine ?? 1,
          validator: validator,
        ),
        VSpace(Insets.i10),
      ],
    );
  }
}

commonValidator(
  String value,
  String fieldName, {
  bool isEmail = false,
  bool isPhone = false,
  int? minLength,
  int? maxLength,
}) {
  if (value == null || value.isEmpty) {
    return '$fieldName is required';
  }
  if (isEmail) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email';
    }
  }
  if (isPhone) {
    final phoneRegex = RegExp(
      r'^[0-9]{10}$',
    ); // Assumes a 10-digit phone number
    if (!phoneRegex.hasMatch(value)) {
      return 'Enter a valid phone number (10 digits)';
    }
  }
  if (minLength != null && value.length < minLength) {
    return '$fieldName must be at least $minLength characters';
  }
  if (maxLength != null && value.length > maxLength) {
    return '$fieldName must be at most $maxLength characters';
  }
  return null; // Validation passed
}
