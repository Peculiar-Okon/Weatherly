import 'core.dart';

class AppTheme {
  // Light Theme
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.cyan, // cyan for accent/hero
    colorScheme: ColorScheme.light(
      primary: Colors.cyan,
      secondary: Colors.cyanAccent,
      surface: Colors.white,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: Colors.cyan, // hero text in cyan
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: Colors.black87, // normal/subtitle text
        fontSize: 16,
      ),
    ),
  );

  // Dark Theme
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Color(0xFF0A1A2F), // navy blue
    primaryColor: Colors.cyan, // consistent accent
    colorScheme: ColorScheme.dark(
      primary: Colors.cyan,
      secondary: Colors.cyanAccent,
      surface: Color(0xFF0A1A2F),
      onPrimary: Colors.black,
      onSecondary: Colors.white,
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: Colors.cyan, // hero in cyan (cleaner than cream)
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: Colors.white70, // body/subtitle in white/grey
        fontSize: 16,
      ),
    ),
  );
}




