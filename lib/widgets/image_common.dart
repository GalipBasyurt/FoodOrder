import '../config.dart';

class CommonImage extends StatelessWidget {
  double? height;
  double? width;
  String? image;
  BoxFit? fit;
  Color? colors;

  CommonImage({
    super.key,
    this.height,
    this.width,
    this.image,
    this.fit,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image!,
      width: height,
      height: width,
      color: colors,
      fit: fit ?? BoxFit.fill,
    );
  }
}
