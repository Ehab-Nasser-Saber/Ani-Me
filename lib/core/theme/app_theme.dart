import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../color/colors.dart';

class AppTheme {
  static ThemeData themeData(bool isDarkTheme, BuildContext context) {
    // FIX: this was inverted (`isDarkTheme ? lightTheme : darkTheme`), so the
    // app launched in dark mode with the switch OFF, and turning the "dark
    // theme" switch ON gave you the light theme.
    return isDarkTheme ? ThemeColors.darkTheme : ThemeColors.lightTheme;
  }
}

class ThemeColors {
  const ThemeColors._();

  static const _darkScaffold = Color(0xFF00040F);

  // FIX: explicit ColorSchemes seeded from the app's teal identity.
  // The old `ColorScheme.fromSwatch()` used the default *blue* swatch (so
  // buttons/indicators didn't match the app's teal) and relied on the
  // deprecated `background` property. It also clashed with Material 3, which
  // is the default in current Flutter and was re-tinting everything purple.
  static final ColorScheme _lightScheme = ColorScheme.fromSeed(
    seedColor: primaryColor,
    brightness: Brightness.light,
  ).copyWith(
    primary: primaryColor,
    secondary: secondaryColor,
    onPrimary: whiteColor,
    onSecondary: blackColor,
    surface: lightBackgroundColor,
  );

  static final ColorScheme _darkScheme = ColorScheme.fromSeed(
    seedColor: primaryColor,
    brightness: Brightness.dark,
  ).copyWith(
    primary: primaryColor,
    secondary: secondaryColor,
    onPrimary: blackColor,
    onSecondary: whiteColor,
    surface: _darkScaffold,
  );

  static final lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: _lightScheme,
    iconTheme: IconThemeData(color: lightIconColor),
    fontFamily: 'Poppins',
    primaryColor: primaryColor,
    scaffoldBackgroundColor: lightBackgroundColor,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    appBarTheme: AppBarTheme(
      titleTextStyle: TextStyle(color: lightTextColor, fontSize: 22),
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      backgroundColor: lightBackgroundColor,
      surfaceTintColor: Colors.transparent, // FIX: no M3 tint on scroll
      elevation: 0,
    ),
    textTheme: TextTheme(
      labelLarge: TextStyle(color: lightTextColor),
      displayLarge: TextStyle(color: lightTextColor),
      bodyLarge: TextStyle(color: lightTextColor),
      titleLarge: TextStyle(color: lightTextColor),
    ),
    // FIX: remove the M3 TabBar divider line + keep teal indicator.
    tabBarTheme: const TabBarThemeData(
      dividerColor: Colors.transparent,
      indicatorColor: primaryColor,
      labelColor: primaryColor,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightBackgroundColor,
      selectedItemColor: primaryColor,
      unselectedItemColor: lightTextColor,
      type: BottomNavigationBarType.fixed,
    ),
    progressIndicatorTheme:
        const ProgressIndicatorThemeData(color: primaryColor),
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: _darkScheme,
    iconTheme: IconThemeData(color: darkIconColor),
    fontFamily: 'Poppins',
    primaryColor: primaryColor,
    scaffoldBackgroundColor: _darkScaffold,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textTheme: TextTheme(
      labelLarge: TextStyle(color: darkTextColor),
    ),
    appBarTheme: AppBarTheme(
      titleTextStyle: TextStyle(color: darkTextColor, fontSize: 22),
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      // FIX: app bar used a lighter gray (0xFF2B2B2B) that clashed with the
      // near-black scaffold (0xFF00040F). They now match.
      backgroundColor: _darkScaffold,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    tabBarTheme: const TabBarThemeData(
      dividerColor: Colors.transparent,
      indicatorColor: primaryColor,
      labelColor: primaryColor,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      // FIX: match scaffold instead of the mismatched gray.
      backgroundColor: _darkScaffold,
      selectedItemColor: primaryColor,
      unselectedItemColor: darkTextColor,
      type: BottomNavigationBarType.fixed,
    ),
    progressIndicatorTheme:
        const ProgressIndicatorThemeData(color: primaryColor),
  );

  static Brightness get currentSystemBrightness =>
      SchedulerBinding.instance.platformDispatcher.platformBrightness;
}

extension ThemeExtras on ThemeData {
  Color get navBarColor => brightness == Brightness.light
      ? const Color.fromARGB(255, 177, 174, 174)
      : const Color(0xFF00040F);

  Color get textColor => brightness == Brightness.light
      ? const Color(0xFF403930)
      : const Color(0xFFFFF8F2);

  Color get secondaryColor => const Color.fromARGB(255, 151, 83, 254);

  Gradient get serviceCard =>
      brightness == Brightness.light ? grayWhite : grayBack;

  Gradient get contactCard =>
      brightness == Brightness.light ? grayWhite : contactGradi;
}
