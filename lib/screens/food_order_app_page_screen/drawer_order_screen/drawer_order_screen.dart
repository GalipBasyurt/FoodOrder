import 'package:food_order/routes/screen_list.dart';

import '../../../../../config.dart';

class DrawerOrderScreen extends StatelessWidget {
  const DrawerOrderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return CommonOrderLayout(
      btnTitle: appFonts.trackOrder,
      appTitle: appFonts.order,
      isAddToCart: false,
    );
  }
}
