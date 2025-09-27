part of 'setting_bloc.dart';

abstract class SettingEvent extends Equatable {
  const SettingEvent();
}

class RadioButtonSelect extends SettingEvent{
  final bool? value;

  RadioButtonSelect(this.value);
  @override
  // TODO: implement props
  List<Object?> get props => [value];

}
