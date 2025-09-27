import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/home_screen_bloc/home_bloc.dart';
import 'package:food_order/widgets/comman_textformfieldwidget.dart';

import '../config.dart';

class CommanSearchWithFilterWidget extends StatelessWidget {
  final String? svgRightImg;
  final GestureTapCallback? filterImageTap;
  final GestureTapCallback? searchTap;
  final Color? svgColor;
  final Color? prefixColor;
  final Color? fillColor;
  final Color? colors;
  final TextStyle? style;
  final String? hintText;
  final double? endIndent, indent, svgRightLeftPadding, svgRightRightPadding;
  final EdgeInsetsGeometry? contentPaddings;

  const CommanSearchWithFilterWidget({
    super.key,
    this.filterImageTap,
    this.svgRightImg,
    this.searchTap,
    this.svgColor,
    this.prefixColor,
    this.style,
    this.fillColor,
    this.colors,
    this.hintText,
    this.endIndent,
    this.indent,
    this.svgRightLeftPadding,
    this.svgRightRightPadding,
    this.contentPaddings,
  });

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return IntrinsicHeight(
      child:
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                flex: 2,
                child: BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    return CommanTextFormFieldWidget(
                      hintText: language(
                        context,
                        hintText ?? appFonts.searchTxt,
                      ),
                      hintStyle:
                          style ??
                          AppCss.metrophobicRegular14
                              .textHeight(1.2)
                              .letterSpace(0.5)
                              .textColor(color.lightText),
                      controller:
                          state.searchFoodCategoriesParticularController,
                      prefixIcon: Image.asset(
                        eImageAssets.searchIcon,
                        color: prefixColor ?? null,
                        height: Sizes.s4,
                        width: Sizes.s4,
                      ).padding(left: Sizes.s2, vertical: Sizes.s14),
                      onChanged: (value) {
                        context.read<HomeBloc>().add(SearchDataEvent(value));
                      },
                      onTap: searchTap,
                      color:
                          colors ??
                          appColor(context).appTheme.foodElementBgColor,
                      border: InputBorder.none,
                      obscureText: false,
                      readOnly: false,
                      contentPadding:
                          contentPaddings ?? EdgeInsets.only(top: Sizes.s15),
                      style:
                          style ??
                          AppCss.metrophobicRegular14
                              .letterSpace(0.5)
                              .textColor(color.lightText),
                    ).paddingOnly(left: Sizes.s2);
                  },
                ),
              ),
              VerticalDivider(
                color: appColor(
                  context,
                ).appTheme.lightText.withValues(alpha: 0.34),
                endIndent: endIndent,
                indent: indent,
                thickness: 1,
              ).padding(vertical: Sizes.s5),
              HSpace(Sizes.s5),
              SvgPicture.asset(
                    svgRightImg ?? eSvgAssets.filter,
                    color: svgColor ?? null,
                    fit: BoxFit.fill,
                    height: Sizes.s20,
                    width: Sizes.s20,
                  )
                  .padding(
                    right: svgRightRightPadding ?? Sizes.s16,
                    left: svgRightLeftPadding,
                    vertical: Sizes.s13,
                  )
                  .inkWell(onTap: filterImageTap),
            ],
          ).decorated(
            color: colors ?? color.foodElementBgColor,
            borderRadius: BorderRadius.all(Radius.circular(AppRadius.r6)),
          ),
    );
  }
}
