import '../config.dart';

class TextWidgetsCommon extends StatelessWidget {
  final String? text;
  final TextAlign? textAlign;
  final TextStyle? style;
  final Color? color;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool? softWrap;
  TextWidgetsCommon({
    super.key,
    this.text,
    this.textAlign,
    this.style,
    this.color,
    this.overflow,
    this.maxLines,
    this.softWrap,
  });
  @override
  Widget build(BuildContext context) {
    return Text(
      language(context, text ?? ""),
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      style:
          style ??
          AppCss.metrophobicblack18
              .textHeight(1.6)
              .letterSpace(0.3)
              .textColor(color ?? appColor(context).appTheme.darkText),
      textAlign: textAlign,
    );
  }
}
