import '../../config.dart';

class HotelAbovespdottedlinegapbeforespWidget extends StatelessWidget {
  final double? aboveSp;
  final double? beforeSp;
  const HotelAbovespdottedlinegapbeforespWidget({
    super.key,
    this.aboveSp,
    this.beforeSp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        VSpace(aboveSp ?? Insets.i25),
        DottedLine(
          dashLength: Sizes.s8,
          dashGapLength: Sizes.s8,
          dashColor: appColor(context).appTheme.hotelDashColor,
        ),
        VSpace(beforeSp ?? Insets.i25),
      ],
    );
  }
}
