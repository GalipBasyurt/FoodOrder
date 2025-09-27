import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/exspontile_custom_bloc/accordion_bloc.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/appkart_main_app_pages_screen/appkart_widget_accordion/appkart_accordion_widget/appkart_accordion_widget.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';

import '../../../../../config.dart';

class AppkartWidgetAccordion extends StatelessWidget {
  const AppkartWidgetAccordion({super.key});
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
            title: appkartMainFont.widget1,
            subTitle: appkartMainFont.widget1Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  VSpace(Sizes.s15),
                  BlocBuilder<AccordionBloc, AccordionState>(
                    builder: (context, state) {
                      final expandedIndex = state.expandedIndex;
                      return ListView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: appkartMainArray.accordionItems.length,
                        itemBuilder: (context, index) {
                          final item = appkartMainArray.accordionItems[index];
                          final isExpanded = index == expandedIndex;
                          return Column(
                            children: [
                              AppkartAccordionWidget().titleDescription(
                                context,
                                index,
                                item,
                                isExpanded,
                                height: Sizes.s50,
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  Divider(
                    color: appTheme.dividerClr,
                    thickness: 1,
                  ).paddingOnly(bottom: Sizes.s10),
                  AppkartAccordionWidget().secondAccordion(context),
                ],
              ).padding(horizontal: Sizes.s15, bottom: Sizes.s20),
            ),
          ),
        ],
      ),
    );
  }
}
