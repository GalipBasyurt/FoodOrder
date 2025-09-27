import '../../../../../../config.dart';

class CustomRangeThumbShape extends RangeSliderThumbShape {
  final double outerRadius;
  final double innerRadius;
  final Color? circelColor;
  CustomRangeThumbShape({
    this.outerRadius = 12,
    this.innerRadius = 5,
    this.circelColor,
  });
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.fromRadius(outerRadius);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = false,
    bool isOnTop = false,
    required SliderThemeData sliderTheme,
    TextDirection textDirection = TextDirection.ltr,
    Thumb thumb = Thumb.start,
    bool isPressed = false,
  }) {
    final Canvas canvas = context.canvas;
    final Paint outerPaint = Paint()
      ..color = circelColor ?? appTheme.hotelBookingPrimaryColor
      ..style = PaintingStyle.fill;
    final Paint innerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, outerRadius, outerPaint);
    canvas.drawCircle(center, innerRadius, innerPaint);
  }
}
