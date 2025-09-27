import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_order/common/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../config.dart';

part 'theme_service_event.dart';
part 'theme_service_state.dart';

class ThemeServiceBloc extends Bloc<ThemeServiceEvent, ThemeServiceState> {
  final SharedPreferences sharedPreferences;

  ThemeServiceBloc(this.sharedPreferences)
    : super(ThemeServiceState.initial(sharedPreferences)) {
    on<ToggleThemeEvent>(_onToggleTheme);
    /*on<SetThemeModeEvent>((event, emit) {
      emit(state.copyWith(
        themeMode: event.themeMode,
        isDarkMode: event.themeMode == ThemeMode.dark
            ? true
            : event.themeMode == ThemeMode.light
                ? false
                : WidgetsBinding
                        .instance.platformDispatcher.platformBrightness ==
                    Brightness.dark,
      ));
    });*/
    on<SetThemeModeEvent>((event, emit) {
      final platformBrightness =
          WidgetsBinding.instance.platformDispatcher.platformBrightness;

      final isDarkMode = event.themeMode == ThemeMode.dark
          ? true
          : event.themeMode == ThemeMode.light
          ? false
          : platformBrightness == Brightness.dark;

      final themeType = isDarkMode ? ThemeType.dark : ThemeType.light;

      sharedPreferences.setBool(session.isDarkMode, isDarkMode);

      emit(
        state.copyWith(
          themeMode: event.themeMode,
          isDarkMode: isDarkMode,
          appTheme: AppTheme.fromType(themeType),
        ),
      );
    });
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeServiceState> emit) {
    final newDarkMode = !state.isDarkMode;
    sharedPreferences.setBool(session.isDarkMode, newDarkMode);

    emit(
      state.copyWith(
        isDarkMode: newDarkMode,
        themeMode: newDarkMode ? ThemeMode.dark : ThemeMode.light,
        appTheme: newDarkMode
            ? AppTheme.fromType(ThemeType.dark)
            : AppTheme.fromType(ThemeType.light),
      ),
    );
  }
}
