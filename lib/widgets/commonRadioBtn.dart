import '../config.dart';

class CommonRadioBtn extends StatelessWidget {
  final GestureTapCallback? onTap;
  final bool? isSelected;
  final Color? isSelectedColor;
  final Color? unSelectedColor;
  final Color? colors;

  const CommonRadioBtn({
    super.key,
    this.onTap,
    this.isSelected,
    this.isSelectedColor,
    this.unSelectedColor,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Sizes.s20, // Outer circle size
        height: Sizes.s20,
        decoration: BoxDecoration(
          color: colors,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected!
                ? isSelectedColor ?? appColor(context).appTheme.foodPrimaryColor
                : unSelectedColor ??
                      appColor(context).appTheme.black.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
        child: isSelected!
            ? Center(
                child: Container(
                  width: Sizes.s10,
                  height: Sizes.s10,
                  decoration: BoxDecoration(
                    color:
                        isSelectedColor ??
                        appColor(context).appTheme.foodPrimaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
