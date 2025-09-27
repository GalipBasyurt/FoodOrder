import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../../config.dart';

class MyAddressScreen extends StatelessWidget {
  const MyAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          bottomNavigationBar: CommanButton(text: appFonts.addNewAddress)
              .inkWell(
                onTap: () =>
                    route.pushNamed(context, routeName.addNewAddressScreen),
              )
              .paddingOnly(
                left: Sizes.s15,
                right: Sizes.s15,
                bottom: Sizes.s45,
              ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                CommanWidget()
                    .appBarRightIcon(
                      context,
                      appFonts.myAddress,
                      eSvgAssets.searchIcon,
                      () {},
                    )
                    .padding(right: Sizes.s5),
                AddNewAddressWidget().addressList(
                  context,
                  appArray.myAddressList(context),
                  backColor: appColor(context).isDarkMode == false
                      ? appTheme.white
                      : appTheme.darkText,
                ),
              ],
            ).paddingSymmetric(horizontal: Sizes.s15),
          ),
        ),
      ),
    );
  }
}
