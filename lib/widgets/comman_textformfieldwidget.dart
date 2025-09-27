import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../config.dart';

class CommanTextFormFieldWidget extends StatelessWidget {
  final GestureTapCallback? onTap;
  final TapRegionCallback? onTapOutside;
  final BorderRadius? borderRadius;
  final BorderRadius? enabledBorder;
  final BorderSide? borderSide;
  final String? hintText;
  final Color? color;
  final Color? courseColor;
  final double? width;
  final String? imageIcon;
  final TextEditingController? controller;
  final TextStyle? style;
  final TextStyle? hintStyle;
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
  final bool? isDense;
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
  final BoxConstraints? prefixIconConstraints;

  const CommanTextFormFieldWidget({
    super.key,
    this.onTap,
    this.borderRadius,
    this.enabledBorder,
    this.borderSide,
    this.hintText,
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
    this.hintStyle,
    this.isDense,
    this.prefixIconConstraints,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      onSaved: onSaved,
      onTap: onTap,
      cursorColor: courseColor ?? appTheme.darkText,
      readOnly: readOnly ?? false,
      cursorOpacityAnimates: false,
      focusNode: focusNode,
      scrollPadding: EdgeInsets.zero,
      validator: validator,
      keyboardType: keyboardType ?? TextInputType.text,
      maxLength: maxLength,
      obscureText: obscureText ?? false,
      minLines: minLines,
      maxLines: maxLines,
      inputFormatters: inputFormatters,
      style:
          style ??
          AppCss.metrophobicRegular14
              .textHeight(1.5)
              .letterSpace(0.5)
              .textColor(color ?? appColor(context).appTheme.lightText),
      //textCapitalization: TextCapitalization.none,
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
            isDense: isDense,
            filled: true,
            prefixIconConstraints: prefixIconConstraints,
            hintMaxLines: 1,
            hintStyle:
                hintStyle ??
                AppCss.metrophobicRegular14.textColor(
                  color ?? appColor(context).appTheme.lightText,
                ),
            errorMaxLines: errorMaxLine ?? 2,
            errorStyle: TextStyle(
              fontSize: Sizes.s9,
              color: appColor(context).appTheme.red,
            ),
            contentPadding:
                contentPadding ??
                EdgeInsets.symmetric(
                  vertical: Sizes.s14,
                  horizontal: Sizes.s15,
                ),
            // border: InputBorder.none,
            focusedBorder:
                border ??
                OutlineInputBorder(
                  borderRadius:
                      borderRadius ??
                      BorderRadius.all(Radius.circular(Sizes.s6)),
                  borderSide:
                      borderSide ??
                      BorderSide(
                        color:
                            courseColor ?? appColor(context).appTheme.darkText,
                        width: 1,
                      ),
                ),
            fillColor: color ?? appColor(context).appTheme.elementBg,
            border:
                border ??
                OutlineInputBorder(
                  borderRadius:
                      borderRadius ??
                      BorderRadius.all(Radius.circular(Sizes.s6)),
                  borderSide:
                      borderSide ??
                      BorderSide(
                        color: appColor(context).appTheme.trans,
                        width: Sizes.s2,
                      ),
                ),
            hintText: language(context, hintText!),
            /*  hintStyle: style ??
                AppCss.metrophobicRegular14
                    .textHeight(1.5)
                    .textColor(color ?? appColor(context).appTheme.lightText),*/
            enabledBorder:
                border ??
                OutlineInputBorder(
                  borderRadius:
                      enabledBorder ??
                      BorderRadius.all(Radius.circular(Sizes.s6)),
                  borderSide: BorderSide(
                    width: Sizes.s2,
                    color: appColor(context).appTheme.trans,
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
