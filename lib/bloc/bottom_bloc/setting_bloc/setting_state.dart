part of 'setting_bloc.dart';

class SettingState extends Equatable {
  final bool selected; // Now it will never be null

  const SettingState({this.selected = false}); // Default is TRUE

  @override
  List<Object?> get props => [selected];
}
