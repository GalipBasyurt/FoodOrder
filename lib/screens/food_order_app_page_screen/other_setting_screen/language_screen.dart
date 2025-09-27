import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/bloc/comman_bloc/language_bloc/language_change_bloc.dart';
import 'package:food_order/routes/screen_list.dart';
import 'package:food_order/widgets/comman_widget.dart';

import '../../../../../config.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final Color radioColor = arguments?["radioColor"] ?? null;
    final Color backGroundColor = arguments?["darkModeBackgroundColor"] ?? null;
    final Color? fillCardColors = arguments?["fillCardColor"];
    return Scaffold(
      backgroundColor: appColor(context).isDarkMode == false
          ? null
          : backGroundColor,
      appBar: CommanWidget().appBar(
        context,
        appFonts.language,
        backgroundColor: appColor(context).isDarkMode == false
            ? null
            : backGroundColor,
      ),
      body: SingleChildScrollView(
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            splashFactory: NoSplash.splashFactory,
          ),
          child: BlocBuilder<LanguageChangeBloc, LanguageChangeState>(
            builder: (context, state) {
              return CommanExpansionTileWidget<Map<String, String>>(
                image: eImageAssets.languageIcon,
                title: language(context, appFonts.selectLanguages),
                arrayList: appArray.languageLists(context),
                displayText: (val) => val['title'] ?? '',
                value: (val) => val['code'] ?? '',
                selectedValue: state.currentLanguage,
                unSelectedColorRadioBtn: appTheme.lightText,
                selectedColorRadioBtn: radioColor,
                fillCardColor: appColor(context).isDarkMode == false
                    ? appTheme.white
                    : fillCardColors,
                onTapItem: (selectedItem) {
                  final selectedLanguageCode = selectedItem['code'] ?? '';
                  context.read<LanguageChangeBloc>().add(
                    ChangeLocaleEvent(newLocale: selectedLanguageCode),
                  );
                },
              );
            },
          ).padding(horizontal: Sizes.s20),
        ),
      ),
    );
  }
}
