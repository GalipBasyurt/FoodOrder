import 'package:flutter/gestures.dart';

import '../config.dart';

class CommanRichtextWidget extends StatelessWidget {
  final String? titleTxt1;
  final String? titleTxt2;
  final TextStyle? style1;
  final TextStyle? style2;
  final GestureRecognizer? recognizerFirstText;
  final GestureRecognizer? recognizerSecondText;
  final bool? isSpace;
  final bool? isSecondTextDisplay;
  final TextAlign? textAligns;

  const CommanRichtextWidget({
    super.key,
    this.titleTxt1,
    this.titleTxt2,
    this.style1,
    this.style2,
    this.recognizerFirstText,
    this.recognizerSecondText,
    this.isSpace = false,
    this.isSecondTextDisplay = true,
    this.textAligns,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: textAligns ?? TextAlign.center,
      text: TextSpan(
        text: language(context, titleTxt1!),
        recognizer: recognizerFirstText ?? TapGestureRecognizer(),
        style:
            style1 ??
            AppCss.metrophobicSemiBold16
                .textHeight(1.3)
                .textColor(appColor(context).appTheme.foodPrimaryColor),
        children: <TextSpan>[
          if (isSpace == true)
            TextSpan(text: ' \u00A0\u00A0\u00A0', style: style1),
          if (isSecondTextDisplay == true)
            TextSpan(
              text: language(context, titleTxt2!),
              recognizer: recognizerSecondText ?? TapGestureRecognizer(),
              style:
                  style2 ??
                  AppCss.metrophobicSemiBold16
                      .textHeight(1.3)
                      .textColor(appColor(context).appTheme.lightText),
            ),
        ],
      ),
    );
  }
}
