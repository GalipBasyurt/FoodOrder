part of 'appearance_bloc.dart';

abstract class AppearanceEvent extends Equatable {
  const AppearanceEvent();
}

class SelectTheme extends AppearanceEvent {
  final int index;
  final bool isMultiSelect; // optional behavior switch

  const SelectTheme(this.index, {this.isMultiSelect = false});

  @override
  List<Object?> get props => [index, isMultiSelect];
}

class ClearIndex extends AppearanceEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ToggleThemeSelection extends AppearanceEvent {
  final int index;

  const ToggleThemeSelection(this.index);

  @override
  List<Object?> get props => [index];
}
