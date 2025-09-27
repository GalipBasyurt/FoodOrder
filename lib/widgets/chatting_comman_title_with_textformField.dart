import 'package:food_order/widgets/comman_textformfieldwidget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class ChattingCommanTitleWithTextformfield extends StatelessWidget {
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
  final TextStyle? titleTextStyle;
  final TextStyle? hintTextStyle;
  final Color? color;
  final Widget? prefixIcon;
  final Widget? sufixIcon;
  final double? hSize;
  final bool? obscureTexts;

  const ChattingCommanTitleWithTextformfield({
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
    this.hSize,
    this.obscureTexts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidgetsCommon(
          text: titleText,
          style: AppCss.manropeSemiBold15
              .letterSpace(0.4)
              .textColor(appColor(context).appTheme.chattingDarkColor),
        ).paddingOnly(bottom: Sizes.s6, top: Sizes.s15),
        VSpace(hSize ?? Insets.i5),
        CommanTextFormFieldWidget(
          controller: controller,
          hintText: hintText,
          style: AppCss.manropeRegular14
              .letterSpace(0.3)
              .textColor(appColor(context).appTheme.chattingTextColor),
          hintStyle: AppCss.manropeRegular14
              .letterSpace(0.3)
              .textColor(appColor(context).appTheme.chattingTextColor),
          keyboardType: keybordType ?? TextInputType.text,
          maxLength: maxLength,
          obscureText: obscureTexts ?? false,
          onChanged: onChanged,
          minLines: minLine ?? 1,
          maxLines: maxLine ?? 1,
          validator: validator,
          prefixIcon: prefixIcon,
          suffixIcon: sufixIcon,
          color:
              color ??
              appColor(
                context,
              ).appTheme.chattingTextFormFieldColor.withValues(alpha: 0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.r8),
            borderSide: BorderSide(
              color: appColor(
                context,
              ).appTheme.chattingTextFormFieldColor.withValues(alpha: 0.15),
              width: 1,
            ),
          ),
        ).paddingOnly(bottom: Sizes.s5),
      ],
    );
  }
}
