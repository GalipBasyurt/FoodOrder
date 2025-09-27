import 'package:food_order/widgets/commonRadioBtn.dart';
import 'package:food_order/widgets/image_with_circle_widgets.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../config.dart';

class CommanExpansionTileWidget<T> extends StatelessWidget {
  final String image;
  final String title;
  final List<T> arrayList;
  final String Function(T) displayText;
  final String Function(T) value;
  final String? selectedValue;
  final Color? selectedColorRadioBtn,
      unSelectedColorRadioBtn,
      fillCardColor,
      imgColor,
      backColor;
  final Function(T)? onTapItem;

  const CommanExpansionTileWidget({
    super.key,
    required this.image,
    required this.title,
    required this.arrayList,
    required this.displayText,
    required this.value,
    this.selectedValue,
    this.onTapItem,
    this.selectedColorRadioBtn,
    this.unSelectedColorRadioBtn,
    this.fillCardColor,
    this.imgColor,
    this.backColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return ExpansionTile(
      backgroundColor: fillCardColor,
      tilePadding: EdgeInsets.only(right: Sizes.s10),
      iconColor: color.black,
      initiallyExpanded: false,
      trailing: Image.asset(
        eImageAssets.settingDownArrow,
        color: color.foodDarkColor,
        height: Sizes.s22,
        width: Sizes.s22,
      ),
      collapsedIconColor: color.foodWhiteColor,
      title: Row(
        children: [
          ImageWithCircleWidgets(
            image: image,
            backColor: fillCardColor ?? color.elementBg,
            imgColor: appColor(context).isDarkMode == false
                ? color.black
                : color.white,
            cHeight: Sizes.s35,
            cWidth: Sizes.s35,
            paddingSizeHorizontal: Sizes.s7,
            paddingSizeVertical: Sizes.s7,
          ).padding(right: Sizes.s6),
          Expanded(
            child: TextWidgetsCommon(
              text: language(context, title),
              style: AppCss.metrophobicMedium14.textColor(
                appColor(context).isDarkMode == false
                    ? appColor(context).appTheme.foodDarkColor
                    : appColor(context).appTheme.white,
              ),
            ),
          ),
        ],
      ),
      children: List.generate(arrayList.length, (index) {
        final item = arrayList[index];
        final itemValue = value(item);
        return InkWell(
          onTap: () => onTapItem?.call(item),
          child: Container(
            // color: fillCardColor,
            child: Column(
              children: [
                Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextWidgetsCommon(
                          text: language(context, displayText(item)),
                          style: AppCss.metrophobicRegular14.textColor(
                            appColor(context).appTheme.foodDarkColor,
                          ),
                        ),
                        CommonRadioBtn(
                          onTap: () => onTapItem?.call(item),
                          isSelected: itemValue == selectedValue,
                          isSelectedColor: selectedColorRadioBtn,
                          unSelectedColor: unSelectedColorRadioBtn,
                          colors: appTheme.white,
                        ),
                        /* Icon(Icons.check,
                                color: appColor(context).isDarkMode == false
                                    ? color.black
                                    : color.white,
                                size: Sizes.s20),*/
                      ],
                    )
                    .alignment(Alignment.topLeft)
                    .paddingSymmetric(
                      vertical: Sizes.s12,
                      horizontal: Sizes.s16,
                    ),
                if (index != arrayList.length - 1)
                  Divider(
                    thickness: 1,
                    color: appColor(context).isDarkMode == false
                        ? color.dividerClr
                        : color.lightText.withValues(alpha: 0.1),
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
