import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_bloc.dart';
import 'package:food_order/bloc/food_order_bloc/app_pages_bloc/apprearance/appearance_state.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/appkart_main_app_pages_screen/appkart_widget_accordion/appkart_accordion_widget/appkart_accordion_widget.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/commonRadioBtn.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartWidgetRadioCheck extends StatelessWidget {
  const AppkartWidgetRadioCheck({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget5,
            subTitle: appkartMainFont.widget5Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppkartAccordionWidget().checkRadioBtnUi(
                    context,
                    title: appkartMainFont.radioButton,
                  ),
                  ListView.builder(
                    itemCount: appkartMainArray.radioLists.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              BlocBuilder<AppearanceBloc, AppearanceState>(
                                builder: (context, state) {
                                  return CommonRadioBtn(
                                    onTap: () =>
                                        context.read<AppearanceBloc>().add(
                                          SelectTheme(
                                            index,
                                            isMultiSelect: false,
                                          ),
                                        ),
                                    isSelected: state.selectedIndex == index,
                                    isSelectedColor:
                                        appTheme.appkartBottomColor,
                                    unSelectedColor: appTheme.lightText,
                                    colors: Colors.white,
                                  );
                                },
                              ),
                              TextWidgetsCommon(
                                text: appkartMainArray
                                    .radioLists[index]["radioName"],
                                style: AppCss.poppinsMedium14.textHeight(1.5),
                              ).paddingOnly(left: Sizes.s15),
                            ],
                          ).paddingOnly(bottom: Sizes.s20),
                        ],
                      );
                    },
                  ).paddingSymmetric(horizontal: Sizes.s10),
                  AppkartAccordionWidget().checkRadioBtnUi(
                    context,
                    title: appkartMainFont.checkbox,
                  ),
                  AppkartAccordionWidget().checkBoxListUi().paddingSymmetric(
                    horizontal: Sizes.s10,
                  ),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
