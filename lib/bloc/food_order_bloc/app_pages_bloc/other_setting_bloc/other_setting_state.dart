part of 'other_setting_bloc.dart';

class OtherSettingState extends Equatable {
  final Map<int, bool> switchStates;
  final String selectedCurrency;
  final bool isDropdownOpen;

  const OtherSettingState({
    required this.switchStates,
    required this.selectedCurrency,
    required this.isDropdownOpen,
  });

  // Copy function to update state
  OtherSettingState copyWith({
    Map<int, bool>? switchStates,
    String? selectedCurrency,
    bool? isDropdownOpen,
  }) {
    return OtherSettingState(
      switchStates: switchStates ?? this.switchStates,
      selectedCurrency: selectedCurrency ?? this.selectedCurrency,
      isDropdownOpen: isDropdownOpen ?? this.isDropdownOpen,
    );
  }

  @override
  List<Object?> get props => [switchStates, selectedCurrency, isDropdownOpen];
}
