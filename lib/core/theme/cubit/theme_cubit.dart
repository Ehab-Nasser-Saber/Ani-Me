import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  static const _prefsKey = 'isDarkThemeOn';

  ThemeCubit() : super(ThemeState(isDarkThemeOn: false)) {
    _loadSavedTheme();
  }

  // FIX: the chosen theme was lost on every app restart. It's now persisted
  // with SharedPreferences and restored on launch.
  Future<void> _loadSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getBool(_prefsKey);
    if (saved != null) emit(ThemeState(isDarkThemeOn: saved));
  }

  Future<void> updateTheme(bool value) async {
    emit(ThemeState(isDarkThemeOn: value));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefsKey, value);
  }
}
