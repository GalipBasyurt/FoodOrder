import 'package:flutter/material.dart';

import '../../config.dart';

class LanguageHelper {
  convertLangNameToLocale(String langNameToConvert) {
    Locale convertedLocale;
    switch (langNameToConvert) {
      case "english":
        convertedLocale = const Locale('en', 'EN');
        break;
      case 'spanish':
        convertedLocale = const Locale('es', 'ES');
        break;
      case 'hindi':
        convertedLocale = const Locale('hi', 'IN');
        break;
      case 'arabic':
        convertedLocale = const Locale('ar', 'AE');
        break;
      default:
        convertedLocale = const Locale('en', 'EN');
    }
    return convertedLocale;
  }

  convertLocaleToLangName(String localeToConvert) {
    String langName;

    switch (localeToConvert) {
      case 'en':
        langName = "English";
        break;
      case 'es':
        langName = "Español";
        break;
      case 'hi':
        langName = "हिंदी";
        break;
      case 'ar':
        langName = "العربية";
        break;
      default:
        langName = "English";
    }

    return langName;
  }

  Locale getLocaleFromCode(String code) {
    switch (code.toLowerCase()) {
      case "english":
        return const Locale('en', 'US');
      case "spanish":
        return const Locale('es', 'ES');
      case "hindi":
        return const Locale('hi', 'IN');
      case "arabic":
        return const Locale('ar', 'AR');
      default:
        return const Locale('en', 'US');
    }
  }
}
