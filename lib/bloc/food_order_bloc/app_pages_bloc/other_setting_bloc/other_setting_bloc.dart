import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config.dart';

part 'other_setting_event.dart';
part 'other_setting_state.dart';

class OtherSettingBloc extends Bloc<OtherSettingEvent, OtherSettingState> {
  OtherSettingBloc()
    : super(
        const OtherSettingState(
          switchStates: {}, // Initially empty map
          selectedCurrency: "USD", // Default currency
          isDropdownOpen: false,
        ),
      ) {
    // Handle switch toggle
    on<ToggleSwitchEvent>((event, emit) async {
      final updatedSwitchStates = Map<int, bool>.from(state.switchStates);
      updatedSwitchStates[event.index] = event.value;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('switch_${event.index}', event.value);
      emit(state.copyWith(switchStates: updatedSwitchStates));
    });

    // Handle currency selection
    on<SelectCurrencyEvent>((event, emit) {
      emit(
        state.copyWith(
          selectedCurrency: event.selectedCurrency,
          isDropdownOpen: false,
        ),
      );
    });

    // Handle dropdown toggle
    on<ToggleDropdownEvent>((event, emit) {
      emit(state.copyWith(isDropdownOpen: !state.isDropdownOpen));
    });
  }
}
