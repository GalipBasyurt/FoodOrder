import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/common/languages/language_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../common/currency/currency_helper.dart';
import '../../../config.dart';

part 'language_change_event.dart';
part 'language_change_state.dart';

class LanguageChangeBloc
    extends Bloc<LanguageChangeEvent, LanguageChangeState> {
  final SharedPreferences sharedPreferences;
  final LanguageHelper languageHelper;

  LanguageChangeBloc({
    required this.sharedPreferences,
    required this.languageHelper,
  }) : super(
         LanguageChangeState(
           locale: Locale('en', 'EN'),
           currentLanguage: appFonts.english,
           isRTL: false,
           textDirection: TextDirection.ltr,
         ),
       ) {
    // Initialize state from SharedPreferences
    _initialize();
    // Register event handlers
    on<ChangeLocaleEvent>(_onChangeLocale);

    on<SwitchRTLEvent>(_onSwitchRTL);
  }

  void _initialize() {
    final selectedLocale = sharedPreferences.getString('selectedLocale');
    log('Initial selectedLocale: $selectedLocale');
    bool isRTL = sharedPreferences.getBool('isUserRTL') ?? false;
    String language;
    Locale locale;
    if (selectedLocale != null) {
      locale = Locale(selectedLocale);
      language = _mapLocaleToLanguage(selectedLocale);
    } else {
      locale = const Locale('en', 'EN');
      language = 'english';
      sharedPreferences.setString('Local', 'en');
    }

    emit(
      LanguageChangeState(
        locale: locale,
        currentLanguage: language,
        isRTL: isRTL,
        textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
      ),
    );
  }

  String _mapLocaleToLanguage(String localeCode) {
    switch (localeCode) {
      case 'en':
        return 'english';
      case 'es':
        return 'spanish';
      case 'hi':
        return 'hindi';
      case 'ar':
        return 'arabic';
      default:
        return 'english';
    }
  }

  Future<void> _onChangeLocale(
    ChangeLocaleEvent event,
    Emitter<LanguageChangeState> emit,
  ) async {
    log('Language Selected Check Which: ${event.newLocale}');
    final convertedLocale = languageHelper.convertLangNameToLocale(
      event.newLocale,
    );
    print('Language data of Converts:===    $convertedLocale');

    await sharedPreferences.setString(
      'selectedLocale',
      convertedLocale.languageCode,
    );
    await sharedPreferences.setString(session.currentLanguage, event.newLocale);
    //await sharedPreferences.setString('selectedLocale', event.newLocale);
    emit(
      state.copyWith(
        locale: convertedLocale,
        currentLanguage: event.newLocale,
        isRTL: event.newLocale == 'arabic' ? true : false,
        textDirection: event.newLocale == 'arabic'
            ? TextDirection.rtl
            : TextDirection.ltr,
      ),
    );
  }

  Future<void> _onSwitchRTL(
    SwitchRTLEvent event,
    Emitter<LanguageChangeState> emit,
  ) async {
    final newRTL = !state.isRTL;
    await sharedPreferences.setBool('isUserRTL', newRTL);

    emit(
      state.copyWith(
        isRTL: newRTL,
        textDirection: newRTL ? TextDirection.rtl : TextDirection.ltr,
      ),
    );
  }

  /* String defineCurrentLanguage(BuildContext context) {
    if (state.currentLanguage.isNotEmpty) {
      return state.currentLanguage;
    } else {
      return languageHelper
          .convertLocaleToLangName(Localizations.localeOf(context).toString());
    }
  }*/

  String? getLocal() {
    return sharedPreferences.getString('selectedLocale');
  }

  /*  Future<void> _onCurrencyChange(
      CurrencyChangeEvent event, Emitter<LanguageChangeState> emit) async {
    if (event.newCurrency != null) {
      final currencyCode =
          currencyHelper.convertLangNameToLocale(event.newCurrency!);
      // Save the currency code to SharedPreferences
      await sharedPreferences.setString('selectedCurrency', currencyCode);
      // Emit the new state with updated currencyCode
      emit(state.copyWith(currencyCode: currencyCode));
      log("✅ Currency changed to: $currencyCode");
      */
  /*   log("Currency changing to Data jiya: ${event.newCurrency}");
      await sharedPreferences.setString('selectedCurrency', event.newCurrency!);
      emit(state.copyWith(currencyCode: event.newCurrency));*/ /*
    }
  }*/
}
