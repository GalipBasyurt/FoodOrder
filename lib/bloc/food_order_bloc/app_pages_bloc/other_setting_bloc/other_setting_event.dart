part of 'other_setting_bloc.dart';

abstract class OtherSettingEvent extends Equatable {
  const OtherSettingEvent();
}

class ToggleSwitchEvent extends OtherSettingEvent {
  final int index;
  final bool value;

  const ToggleSwitchEvent({required this.index, required this.value});

  @override
  // TODO: implement props
  List<Object?> get props => [index, value];
}

// Select currency event
class SelectCurrencyEvent extends OtherSettingEvent {
  final String selectedCurrency;

  const SelectCurrencyEvent(this.selectedCurrency);

  @override
  List<Object?> get props => [selectedCurrency];
}

// Toggle dropdown visibility
class ToggleDropdownEvent extends OtherSettingEvent {
  const ToggleDropdownEvent();

  @override
  List<Object?> get props => [];
}

class LoadSwitchStatesEvent extends OtherSettingEvent {
  const LoadSwitchStatesEvent();

  @override
  List<Object?> get props => [];
}
