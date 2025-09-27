import 'package:food_order/screens/main_theme/common/assets/index.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';

import '../../config.dart';

class GroceryCommanTextformfieldPrefixIconWidget extends StatelessWidget {
  final String? hintText, imageName, suffixImageName;
  final double? prefixverticalPaddingImg,
      sufixVerticalPaddingImg,
      leftPaddingImg,
      rightPaddingImg,
      imageHeight,
      imageWidth,
      simageHeight,
      simageWidth;
  final GestureTapCallback? onTap;
  final Color? fillColor, rightImageColor, borderColor, courseColor, imageColor;
  final bool? isPrefixIconDisplay, obscureTexts;
  final TextStyle? hintStyle, textStyle;
  final EdgeInsetsGeometry? contentPadding;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? contentPaddings;
  final TextInputType? keyboardTypes;
  final Widget? suffixIcons;

  const GroceryCommanTextformfieldPrefixIconWidget({
    super.key,
    this.hintText,
    this.imageName,
    this.fillColor,
    this.suffixImageName,
    this.leftPaddingImg,
    this.rightPaddingImg,
    this.prefixverticalPaddingImg,
    this.sufixVerticalPaddingImg,
    this.onTap,
    this.imageHeight,
    this.imageWidth,
    this.simageHeight,
    this.simageWidth,
    this.rightImageColor,
    this.borderColor,
    this.isPrefixIconDisplay,
    this.hintStyle,
    this.textStyle,
    this.courseColor,
    this.imageColor,
    this.contentPadding,
    this.focusNode,
    this.contentPaddings,
    this.keyboardTypes,
    this.obscureTexts,
    this.suffixIcons,
  });

  @override
  Widget build(BuildContext context) {
    return CommanTextFormFieldWidget(
      courseColor: courseColor,
      hintText: hintText ?? groceryFont.enterYourEmailHint,
      contentPadding: contentPaddings ?? EdgeInsets.zero,
      focusNode: focusNode,
      obscureText: obscureTexts ?? false,
      maxLines: 1,
      prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
      style:
          textStyle ??
          AppCss.mulishMedium14
              .letterSpace(0.3)
              .textColor(appColor(context).appTheme.lightText),
      hintStyle:
          hintStyle ??
          AppCss.mulishMedium14
              .letterSpace(0.3)
              .textColor(appColor(context).appTheme.lightText),
      keyboardType: keyboardTypes ?? TextInputType.text,
      onTap: onTap,
      isDense: true,
      prefixIcon: isPrefixIconDisplay == false
          ? null
          : Transform.translate(
              offset: Offset(Sizes.s0, 0),
              child:
                  Image.asset(
                    imageName ?? groceryImageAssets.sms,
                    height: imageHeight ?? Sizes.s24,
                    color:
                        imageColor ??
                        (appColor(context).isDarkMode == false
                            ? null
                            : appColor(context).appTheme.white),
                    width: imageWidth ?? Sizes.s24,
                  ).padding(
                    vertical: prefixverticalPaddingImg ?? Sizes.s13,
                    left: leftPaddingImg ?? Sizes.s10,
                    right: rightPaddingImg ?? Sizes.s12,
                  ),
            ),
      suffixIcon:
          suffixIcons ??
          (suffixImageName != null
              ? Image.asset(
                  suffixImageName!,
                  color: rightImageColor,
                  height: simageHeight ?? Sizes.s24,
                  width: simageWidth ?? Sizes.s24,
                ).padding(
                  vertical: sufixVerticalPaddingImg ?? Sizes.s10,
                  right: rightPaddingImg ?? Sizes.s12,
                )
              : SizedBox.shrink()),
      color:
          fillColor ??
          (appColor(context).isDarkMode == false
              ? appColor(context).appTheme.white
              : appColor(context).appTheme.groceryElementBgColor),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.r8),
        borderSide: BorderSide(
          color:
              borderColor ??
              appColor(
                context,
              ).appTheme.chattingTextFormFieldColor.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
    );
  }
}
