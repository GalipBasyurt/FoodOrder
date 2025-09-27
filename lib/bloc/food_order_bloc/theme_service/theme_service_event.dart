part of 'theme_service_bloc.dart';

abstract class ThemeServiceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ToggleThemeEvent extends ThemeServiceEvent {}

class SetThemeModeEvent extends ThemeServiceEvent {
  late final ThemeMode themeMode;
  SetThemeModeEvent(this.themeMode);
  @override
  List<Object?> get props => [themeMode];
}
