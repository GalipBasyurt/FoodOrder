import 'package:equatable/equatable.dart';

import '../../../../config.dart';

abstract class AppearanceState extends Equatable {
  final int selectedIndex;
  final List<int> selectedIndexes;
  const AppearanceState(this.selectedIndex, this.selectedIndexes);

  @override
  List<Object?> get props => [selectedIndex, selectedIndexes];
}

class AppearanceInitial extends AppearanceState {
  const AppearanceInitial(int selectedIndex, List<int> selectedIndexes)
    : super(selectedIndex, selectedIndexes);
}

class AppearanceThemeSelected extends AppearanceState {
  const AppearanceThemeSelected(int selectedIndex, List<int> selectedIndexes)
    : super(selectedIndex, selectedIndexes);
}
