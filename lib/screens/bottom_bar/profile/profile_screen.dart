import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/bottom_bloc/dashboard/dashboard_bloc.dart';
import 'package:food_order/widgets/comman_profile_menu_widget.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = appColor(context).appTheme;
    return Scaffold(
      backgroundColor: color.foodWhiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(Sizes.s70),
        child: CommanWidget()
            .appBar(
              context,
              language(context, appFonts.profileTxt),
              backgroundColor: appColor(context).isDarkMode == false
                  ? null
                  : appTheme.darkText,
              showBackButton: false,
            )
            .paddingOnly(top: Sizes.s10),
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, Object? result) async {
          if (didPop) return;
          BlocProvider.of<DashboardBloc>(context).add(TabSelectedEvent(0));
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none, // Allows image to overflow
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: double.infinity,
                        height: Sizes.s90,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(eImageAssets.myWalletBg),
                          ),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                      ),
                      const Positioned(
                        bottom: -40, // Moves the image down to overlap
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white, // White border effect
                          child: CircleAvatar(
                            radius: 43,
                            backgroundImage: NetworkImage(
                              'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?q=80&w=1976&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ).paddingOnly(bottom: Sizes.s45),
                  TextWidgetsCommon(
                    text: "Lina John",
                    style: AppCss.metrophobicSemiBold14.textColor(
                      appColor(context).appTheme.darkText,
                    ),
                  ).paddingOnly(bottom: Sizes.s4),
                  TextWidgetsCommon(
                    text: "lina1563@gmail.com",
                    style: AppCss.metrophobicRegular12.textColor(
                      appColor(context).appTheme.lightText,
                    ),
                  ),
                ],
              ).paddingOnly(bottom: Sizes.s20),
              CommanProfileMenuWidget(
                containerData: false,
                arrayListName: appArray.menuLists(context),
                isCircelImage: true,
                dividerColor: appColor(context).isDarkMode == false
                    ? null
                    : appColor(
                        context,
                      ).appTheme.dividerClr.withValues(alpha: 0.4),
                imageBackColor: appColor(context).isDarkMode == false
                    ? appTheme.elementBg
                    : appColor(context).appTheme.foodElementBgColor,
                imgColors: appColor(context).isDarkMode == false
                    ? appTheme.black
                    : appTheme.white,
              ).paddingOnly(bottom: Sizes.s20),
            ],
          ),
        ).paddingSymmetric(horizontal: Sizes.s15),
      ),
    );
  }

  /*@override
    Widget build(BuildContext context) {
      return BlocBuilder<ThemeServiceBloc, ThemeServiceState>(
        builder: (context, state) {
          return FlutterSwitch(
            width: 60.0,
            height: 30.0,
            valueFontSize: 12.0,
            toggleSize: 20.0,
            value: state.themeMode == ThemeMode.dark, // Get value from Bloc
            borderRadius: 30.0,
            padding: 1.0,
            activeColor: state.appTheme.darkText,
            inactiveColor: state.appTheme.lightText,
            switchBorder: Border.all(
              color: state.appTheme.red,
              width: 2.0,
            ),
            onToggle: (val) {
              context.read<ThemeServiceBloc>().add(ToggleThemeEvent());
            },
            activeIcon: Text(
              "YES",
              style: TextStyle(
                color: state.appTheme.white,
              ),
            ),
            activeToggleColor: state.appTheme.primary,
            inactiveToggleColor: state.appTheme.lightText,
            inactiveIcon: Text(
              "NO",
              style: TextStyle(
                color: state.appTheme.white,
              ),
            ),
          );
        },
      );
    }*/
}
