import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../config.dart';

class EcommerceCommanTextformfieldwidget extends StatelessWidget {
  final GestureTapCallback? onTap;
  final TapRegionCallback? onTapOutside;
  final BorderRadius? borderRadius;
  final BorderRadius? enabledBorder;
  final BorderSide? borderSide;
  final String? labelText;
  final Color? color;
  final Color? courseColor;
  final double? width;
  final String? imageIcon;
  final TextEditingController? controller;
  final TextStyle? style;
  final IconButton? icon;
  final bool? isIcon;
  final bool? isPerFixIcon;
  final FormFieldValidator? validator;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int? errorMaxLine;
  final bool? obscureText;
  final FormFieldSetter? onSaved;
  final bool? readOnly;
  final InputDecoration? decoration;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? contentPadding;
  final int? maxLines;
  final int? minLines;
  final InputBorder? border;

  const EcommerceCommanTextformfieldwidget({
    super.key,
    this.onTap,
    this.borderRadius,
    this.enabledBorder,
    this.borderSide,
    this.labelText,
    this.color,
    this.courseColor,
    this.width,
    this.imageIcon,
    this.controller,
    this.style,
    this.icon,
    this.isIcon,
    this.isPerFixIcon,
    this.validator,
    this.keyboardType,
    this.maxLength,
    this.obscureText,
    this.onSaved,
    this.readOnly,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.focusNode,
    this.contentPadding,
    this.errorMaxLine,
    this.decoration,
    this.maxLines,
    this.minLines,
    this.onTapOutside,
    this.inputFormatters,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      onSaved: onSaved,
      onTap: onTap,
      cursorColor:
          courseColor ?? appColor(context).appTheme.ecommercePrimaryColor,
      readOnly: readOnly ?? false,
      cursorOpacityAnimates: false,
      focusNode: focusNode,
      scrollPadding: EdgeInsets.zero,
      validator: validator,
      keyboardType: keyboardType ?? TextInputType.text,
      maxLength: maxLength,
      obscureText: obscureText ?? false,
      minLines: minLines,
      maxLines: maxLines ?? 1,
      inputFormatters: inputFormatters,
      textCapitalization: TextCapitalization.words,
      onTapOutside:
          onTapOutside ??
          (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
      textInputAction: TextInputAction.next,
      decoration:
          decoration ??
          InputDecoration(
            counter: const Offstage(),
            errorMaxLines: errorMaxLine ?? 2,
            errorStyle: TextStyle(
              fontSize: Sizes.s9,
              color: appColor(context).appTheme.red,
            ),
            floatingLabelAlignment: FloatingLabelAlignment.start,
            labelText: labelText ?? 'Text',
            labelStyle:
                style ??
                AppCss.latoRegular19
                    .textHeight(1.5)
                    .textColor(
                      color ?? appColor(context).appTheme.ecommerceTextColor,
                    ),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            contentPadding: contentPadding ?? EdgeInsets.only(left: Sizes.s20),
            focusedBorder:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(Sizes.s93)),
                  borderSide: BorderSide(
                    color: appColor(context).appTheme.ecommercePrimaryColor,
                    width: Sizes.s1,
                  ),
                ),
            fillColor: color ?? appColor(context).appTheme.elementBg,
            border:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(Sizes.s93)),
                  borderSide: BorderSide(
                    color: appColor(context).appTheme.ecommerceBorderColor,
                    width: Sizes.s1,
                  ),
                ),
            enabledBorder:
                border ??
                OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(Sizes.s93)),
                  borderSide: BorderSide(
                    color: appColor(context).appTheme.ecommerceBorderColor,
                    width: Sizes.s1,
                  ),
                ),
            prefixIcon: prefixIcon,
            suffixIcon:
                suffixIcon ??
                (isIcon == true
                    ? icon
                    : SvgPicture.asset(
                        "$imageIcon",
                        fit: BoxFit.scaleDown,
                        height: Sizes.s24,
                        width: Sizes.s24,
                      )),
          ),
    );
  }
}
