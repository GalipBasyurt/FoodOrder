import 'package:food_order/screens/main_theme/common/assets/image_assets.dart';

import '../../../../../../config.dart';

class InfiniteImageSlider extends StatefulWidget {
  const InfiniteImageSlider({super.key});

  @override
  _InfiniteImageSliderState createState() => _InfiniteImageSliderState();
}

class _InfiniteImageSliderState extends State<InfiniteImageSlider> {
  final List<String> originalImages = [
    ECommerceImageAssets().eSlider1,
    ECommerceImageAssets().eSlider2,
    ECommerceImageAssets().eSlider3,
  ];
  late List<String> images;
  late PageController _controller;
  int currentIndex = 1;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    images = [originalImages.last, ...originalImages, originalImages.first];
    _controller = PageController(
      initialPage: currentIndex,
      viewportFraction: 0.75,
    );
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(Duration(seconds: 3), (_) {
      currentIndex++;
      _controller.animateToPage(
        currentIndex,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  void _handlePageChanged(int index) {
    setState(() => currentIndex = index);
    if (index == images.length - 1) {
      Future.delayed(Duration(milliseconds: 300), () {
        _controller.jumpToPage(1);
        setState(() => currentIndex = 1);
      });
    } else if (index == 0) {
      Future.delayed(Duration(milliseconds: 300), () {
        _controller.jumpToPage(images.length - 2);
        setState(() => currentIndex = images.length - 2);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? appColor(context).appTheme.white
          : appColor(context).appTheme.ecommerceDarKWhiteColor,
      body: Column(
        children: [
          SizedBox(
            height: Sizes.s400,
            child: PageView.builder(
              controller: _controller,
              onPageChanged: _handlePageChanged,
              itemCount: images.length,
              itemBuilder: (context, index) {
                bool isCurrent = index == currentIndex;
                double angle = isCurrent
                    ? 0
                    : (index < currentIndex ? -0.079 : 0.08);
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.only(
                    left: Sizes.s15,
                    right: Sizes.s15,
                    top: isCurrent ? Sizes.s20 : Sizes.s40,
                    bottom: isCurrent ? Sizes.s50 : Sizes.s40,
                  ),
                  child: Transform.rotate(
                    angle: angle,
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(
                        Radius.circular(AppRadius.r5),
                      ),
                      child: Image.asset(
                        images[index],
                        height: Sizes.s255,
                        width: Sizes.s175,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Transform.translate(
            offset: Offset(Sizes.s0, -Sizes.s20),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.s3,
                vertical: Sizes.s2,
              ),
              margin: EdgeInsets.symmetric(horizontal: Sizes.s160),
              decoration: BoxDecoration(
                color: appTheme.elementBg,
                borderRadius: BorderRadius.all(Radius.circular(AppRadius.r20)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(originalImages.length, (index) {
                  bool isActive = currentIndex == index + 1;
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    child: isActive
                        ? Container(
                            width: Sizes.s24,
                            height: Sizes.s6,
                            decoration: BoxDecoration(
                              color: appTheme.ecommercePrimaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          )
                        : Container(
                            width: Sizes.s8,
                            height: Sizes.s8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: appTheme.black,
                                width: 1.5,
                              ),
                              color: appTheme.white,
                            ),
                          ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
