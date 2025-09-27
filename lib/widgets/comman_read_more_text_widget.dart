import 'package:readmore/readmore.dart';

import '../config.dart';

class CommanReadMoreTextWidget extends StatelessWidget {
  final String? readText;
  final TextStyle? style;
  final int? trimLines;
  final Color? color;
  final String? trimExpandedText;
  final TextStyle? moreStyle;
  final TextStyle? lessStyle;
  const CommanReadMoreTextWidget({
    super.key,
    required this.readText,
    this.style,
    this.trimLines,
    this.color,
    this.trimExpandedText,
    this.moreStyle,
    this.lessStyle,
  });

  @override
  Widget build(BuildContext context) {
    return ReadMoreText(
      readText!,
      trimLines: trimLines ?? 2,
      colorClickableText: color ?? appColor(context).appTheme.lightText,
      trimMode: TrimMode.Line,
      trimCollapsedText: trimExpandedText ?? 'Read More',
      moreStyle: moreStyle,
      lessStyle: lessStyle,
      style:
          style ??
          AppCss.metrophobicRegular12
              .textHeight(1.4)
              .letterSpace(0.5)
              .textColor(appColor(context).appTheme.lightText),
      trimExpandedText: ' Less',
    );
  }
}
