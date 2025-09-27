import 'package:food_order/bloc/food_order_bloc/bottom_bloc/filter_bloc/filter_bloc.dart';
import 'package:food_order/widgets/CustomRangeThumbShape.dart';

import '../../../../../../config.dart';

class RangeSliderWidget extends StatelessWidget {
  final Color? activeColor;
  final Color? circelColor;
  final TextStyle? valueIndicatorTextStyle;
  const RangeSliderWidget({
    super.key,
    this.activeColor,
    this.valueIndicatorTextStyle,
    this.circelColor,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterBloc, FilterState>(
      builder: (context, state) {
        return SliderTheme(
          data: SliderTheme.of(context).copyWith(
            valueIndicatorColor:
                activeColor ?? appTheme.hotelBookingPrimaryColor,
            valueIndicatorTextStyle:
                valueIndicatorTextStyle ??
                AppCss.mulishSemiBold10.textColor(appTheme.white),
            trackHeight: Sizes.s4,
            rangeThumbShape: CustomRangeThumbShape(
              outerRadius: 8,
              innerRadius: 4,
              circelColor: circelColor,
            ),
          ),
          child: RangeSlider(
            values: RangeValues(state.minPrice, state.maxPrice),
            min: 0,
            max: 1000,
            divisions: 100,
            activeColor: activeColor ?? appTheme.hotelBookingPrimaryColor,
            inactiveColor: appTheme.dividerClr,
            labels: RangeLabels(
              '\$${state.minPrice.round()}',
              '\$${state.maxPrice.round()}',
            ),
            onChanged: (rangeValues) {
              context.read<FilterBloc>().add(
                PriceRangeEvent(
                  minPrice: rangeValues.start,
                  maxPrice: rangeValues.end,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
