import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/auth_bloc/allow_location/allow_location_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../config.dart';

class AllowLocationScreen extends StatefulWidget {
  const AllowLocationScreen({super.key});

  @override
  State<AllowLocationScreen> createState() => _AllowLocationScreenState();
}

class _AllowLocationScreenState extends State<AllowLocationScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   context.read<AllowLocationBloc>().startJumping(this);
  // }
  //
  // @override
  // void dispose() {
  //   context.read<AllowLocationBloc>().stopJumping();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(
              context,
              onPressed: () {
                route.pushNamed(context, routeName.sendOtpScreen);
              },
              language(context, appFonts.allowLocationAccess),
            )
            .paddingOnly(top: Sizes.s10),
      ),
      body: PopScope(
        canPop: true,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (!didPop) route.pop(context);

          // Navigator.pop(context);
          if (!didPop) {
            Navigator.popUntil(
              context,
              ModalRoute.withName(routeName.sendOtpScreen),
            );
          }
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextWidgetsCommon(
                textAlign: TextAlign.center,
                text: language(context, appFonts.pleaseAllowLocationAccess),
                style: AppCss.metrophobicMedium14
                    .letterSpace(0.5)
                    .textColor(appColor(context).appTheme.lightText)
                    .textHeight(1.5),
              ).paddingOnly(bottom: Sizes.s72),
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    eImageAssets.locationTracker,
                    fit: BoxFit.fill,
                  ).paddingOnly(bottom: Sizes.s65),
                  BlocBuilder<AllowLocationBloc, AllowLocationState>(
                    builder: (context, state) {
                      return AnimatedContainer(
                        duration: Duration(milliseconds: 900),
                        transform: Matrix4.translationValues(
                          0,
                          state.jumpHeight,
                          0,
                        ),
                        child: Image.asset(
                          eImageAssets.locationWithPerson,
                          width: Sizes.s56,
                          height: Sizes.s75,
                        ).paddingOnly(bottom: Sizes.s70, left: Sizes.s10),
                      );
                    },
                  ),
                ],
              ),
              BlocBuilder<AllowLocationBloc, AllowLocationState>(
                builder: (context, state) {
                  return CommanButton(
                    text: language(context, appFonts.allowLocationAccessBtn),
                    onTap: () {
                      //do not remove this fetch the location but not display
                      /*  final Completer<void> completer =
                          Completer<void>(); // Create Completer
                      context
                          .read<AllowLocationBloc>()
                          .add(GetLocationAddress(completer));
                      await completer.future; // Wait until location is fetched*/

                      openAppSettings();
                    },
                  );
                },
              ),
              CommanButton(
                color: appColor(context).isDarkMode == false
                    ? appColor(context).appTheme.elementBg
                    : appColor(context).appTheme.foodBottomColor,
                text: language(context, appFonts.enterLocationManually),
                style: AppCss.robotoRegular18
                    .letterSpace(0.5)
                    .textColor(
                      appColor(context).isDarkMode == false
                          ? appTheme.darkText
                          : appTheme.white,
                    ),
                onTap: () => Navigator.pushNamed(
                  context,
                  routeName.foodOrderDashboardScreen,
                ),
              ).paddingOnly(top: Sizes.s20),
            ],
          ).marginSymmetric(horizontal: Sizes.s20),
        ),
      ),
    );
  }
}
