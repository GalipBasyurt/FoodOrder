part of 'language_change_bloc.dart';

class LanguageChangeState extends Equatable {
  final Locale locale;
  final String currentLanguage;
  final bool isRTL;
  final TextDirection textDirection;
  //final String currencyCode;

  const LanguageChangeState({
    required this.locale,
    required this.currentLanguage,
    required this.isRTL,
    required this.textDirection,
    // required this.currencyCode,
  });

  LanguageChangeState copyWith({
    Locale? locale,
    String? currentLanguage,
    bool? isRTL,
    TextDirection? textDirection,
    //String? currencyCode,
  }) {
    return LanguageChangeState(
      locale: locale ?? this.locale,
      currentLanguage: currentLanguage ?? appFonts.english,
      isRTL: isRTL ?? this.isRTL,
      textDirection: textDirection ?? this.textDirection,
      //currencyCode: currencyCode ?? this.currencyCode,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [locale, currentLanguage, isRTL, textDirection];
}
