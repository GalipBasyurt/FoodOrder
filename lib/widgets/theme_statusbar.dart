import 'dart:developer';

import 'package:food_order/config.dart';

class ThemedStatusBar extends StatelessWidget {
  const ThemedStatusBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    log("appColor(context).isDarkMode::${appColor(context).isDarkMode}");
    return AnnotatedRegion(
      value: AppTheme.fromType(ThemeType.light).themeData == true
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      child: child,
    );
  }
}
