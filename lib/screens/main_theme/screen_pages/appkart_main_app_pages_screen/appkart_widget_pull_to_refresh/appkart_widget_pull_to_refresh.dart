import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/pull_to_refresh_bloc/pull_to_refresh_bloc.dart';
import 'package:food_order/screens/main_theme/index.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_dashboard/layout/appkart_main_drawer_layout.dart';
import 'package:food_order/screens/main_theme/screen_pages/bottom_screen/appkart_main_home/layout/appkart_main_home_widget.dart';
import 'package:food_order/widgets/text_widgets_common.dart';

import '../../../../../config.dart';

class AppkartWidgetPullToRefresh extends StatelessWidget {
  const AppkartWidgetPullToRefresh({super.key});
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final bloc = context.read<PullToRefreshBloc>();
      if (bloc.state is! PullToRefreshLoaded &&
          bloc.state is! PullToRefreshLoading) {
        bloc.add(LoadPersons());
      }
    });
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : appTheme.groceryDarkColor,
      endDrawer: AppkartMainDrawerLayout().drawerUi(context),
      body: Column(
        children: [
          AppkartMainHomeWidget().appkartMainAppBar(
            context,
            title: appkartMainFont.widget12,
            subTitle: appkartMainFont.widget12Subtitle,
          ),
          VSpace(Sizes.s20),
          Expanded(
            child: BlocBuilder<PullToRefreshBloc, PullToRefreshState>(
              builder: (context, state) {
                List<String> persons = [];
                if (state is PullToRefreshLoaded) persons = state.items;
                if (state is PullToRefreshLoading)
                  persons = state.previousItems;
                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<PullToRefreshBloc>().add(RefreshPersons());
                  },
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (scroll) {
                      if (scroll.metrics.pixels >=
                          scroll.metrics.maxScrollExtent - 50) {
                        context.read<PullToRefreshBloc>().add(LoadPersons());
                      }
                      return false;
                    },
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: Sizes.s15),
                      itemCount: persons.length,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemBuilder: (context, index) => ListTile(
                        title: TextWidgetsCommon(
                          text: persons[index],
                          style: AppCss.interMedium16.textColor(
                            appColor(context).appTheme.appkartHomeTitleColor,
                          ),
                        ),
                        leading: Image.asset(
                          eImageAssets.peopleImage,
                          height: Sizes.s40,
                          width: Sizes.s40,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
