import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/add_new_address_bloc/add_new_address_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});
  @override
  Widget build(BuildContext context) {
    late TabController tabController;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: SafeArea(
        child: Scaffold(
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Transform.translate(
                offset: Offset(-8, 0),
                child: CommanWidget().appBarRightIcon(
                  context,
                  leftHeight: Sizes.s22,
                  leftWidth: Sizes.s22,
                  svgWidth: Sizes.s22,
                  svgHeight: Sizes.s22,
                  appFonts.addNewAddressData,
                  eSvgAssets.closeCircle,
                  () {
                    route.pushNamed(context, routeName.myAddressScreen);
                  },
                ),
              ),
              VSpace(Insets.i10),
              TextWidgetsCommon(
                text: appFonts.saveAs,
                style: AppCss.metrophobicSemiBold16.letterSpace(0.5),
              ),
              Expanded(
                child: DefaultTabController(
                  length: 4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BlocBuilder<AddNewAddressBloc, AddNewAddressState>(
                        builder: (context, state) {
                          return TabBar(
                            onTap: (value) => context
                                .read<AddNewAddressBloc>()
                                .add(TabSelectedIndex(value)),
                            indicator: const UnderlineTabIndicator(
                              borderSide: BorderSide.none,
                            ),
                            labelColor: Colors.white,
                            labelPadding: EdgeInsets.only(right: Sizes.s16),
                            labelStyle: AppCss.metrophobicRegular14,
                            unselectedLabelStyle: AppCss.metrophobicRegular14,
                            indicatorPadding: EdgeInsets.zero,
                            tabs: [
                              AddNewAddressWidget().buildTab(
                                context,
                                eImageAssets.fillHomeIcon,
                                appFonts.homeTxt,
                                0,
                                state.selectedIndexData!,
                              ),
                              AddNewAddressWidget().buildTab(
                                context,
                                eImageAssets.workIcons,
                                appFonts.work,
                                1,
                                state.selectedIndexData!,
                              ),
                              AddNewAddressWidget().buildTab(
                                context,
                                eImageAssets.hotel,
                                appFonts.hotel,
                                2,
                                state.selectedIndexData!,
                              ),
                              AddNewAddressWidget().buildTab(
                                context,
                                eImageAssets.location,
                                appFonts.other,
                                3,
                                state.selectedIndexData!,
                              ),
                            ],
                          );
                        },
                      ).paddingOnly(top: Sizes.s12),
                      Expanded(
                        child: TabBarView(
                          physics: NeverScrollableScrollPhysics(),
                          children: [
                            AddNewAddressWidget().buildTabBarView(context),
                            AddNewAddressWidget().buildTabBarView(context),
                            AddNewAddressWidget().buildTabBarView(context),
                            AddNewAddressWidget().buildTabBarView(context),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ).paddingSymmetric(horizontal: Sizes.s15),
        ),
      ),
    );
  }
}
