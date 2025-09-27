part of 'language_change_bloc.dart';

abstract class LanguageChangeEvent extends Equatable {
  const LanguageChangeEvent();
}

class ChangeLocaleEvent extends LanguageChangeEvent {
  final String newLocale;
  const ChangeLocaleEvent({required this.newLocale});

  @override
  // TODO: implement props
  List<Object?> get props => [newLocale];
}

class SwitchRTLEvent extends LanguageChangeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

/*class CurrencyChangeEvent extends LanguageChangeEvent {
  final String? newCurrency;
  const CurrencyChangeEvent({required this.newCurrency});

  @override
  // TODO: implement props
  List<Object?> get props => [newCurrency];
}*/
