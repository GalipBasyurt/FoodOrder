import 'package:food_order/routes/screen_list.dart';

import '../../../../../config.dart';

class DrawerOrderHistoryScreen extends StatelessWidget {
  const DrawerOrderHistoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return CommonOrderLayout(
      isAddToCart: false,
      btnTitle: appFonts.reorder,
      appTitle: appFonts.orderHistorys,
    );
  }
}
