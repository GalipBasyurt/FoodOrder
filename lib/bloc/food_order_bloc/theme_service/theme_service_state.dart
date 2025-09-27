part of 'theme_service_bloc.dart';

class ThemeServiceState extends Equatable {
  final bool isDarkMode;
  final ThemeMode themeMode;
  final AppTheme appTheme;

  const ThemeServiceState({
    required this.isDarkMode,
    required this.themeMode,
    required this.appTheme,
  });

  factory ThemeServiceState.initial(SharedPreferences sharedPreferences) {
    final isDarkMode = sharedPreferences.getBool(session.isDarkMode) ?? false;
    return ThemeServiceState(
      isDarkMode: isDarkMode,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      appTheme: isDarkMode
          ? AppTheme.fromType(ThemeType.dark)
          : AppTheme.fromType(ThemeType.light),
    );
  }

  // Define which properties determine state equality
  @override
  List<Object> get props => [isDarkMode, themeMode, appTheme];

  // Optional: Add a copyWith method for convenience
  ThemeServiceState copyWith({
    bool? isDarkMode,
    ThemeMode? themeMode,
    AppTheme? appTheme,
  }) {
    return ThemeServiceState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      themeMode: themeMode ?? this.themeMode,
      appTheme: appTheme ?? this.appTheme,
    );
  }
}
