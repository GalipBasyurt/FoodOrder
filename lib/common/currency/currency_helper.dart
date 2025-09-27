class CurrencyHelper{
  convertLangNameToLocale(String langNameToConvert) {
    String convertedLocale;

    switch (langNameToConvert) {
      case "dollar":
        convertedLocale = 'USD';
        break;
      case 'inr':
        convertedLocale = 'INR';
        break;
      case "pound":
        convertedLocale = 'GBP';
        break;
      case 'euro':
        convertedLocale = 'EUR';
        break;
      default:
        convertedLocale = 'USD';
    }

    return convertedLocale;
  }
}