import 'package:flutter/material.dart';

final appTheme = ThemeData(
  textTheme: _textTheme,
  primarySwatch: myPrimarySwatch,
  colorScheme: ColorScheme.light(
    primary: myPrimarySwatch,
    secondary: myPrimarySwatch.withAlpha(60),
    surface: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(backgroundColor: myPrimarySwatch),
  navigationRailTheme: NavigationRailThemeData(
    backgroundColor: Colors.white,
    selectedLabelTextStyle: TextStyle(fontSize: 16),
    unselectedLabelTextStyle: TextStyle(fontSize: 14),
  ),
  inputDecorationTheme: InputDecorationTheme(border: OutlineInputBorder()),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: myPrimarySwatch,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      minimumSize: const Size(double.infinity, 48),
    ),
  ),
  cardTheme: CardTheme(
    //elevation: 2,
    shape: RoundedRectangleBorder(side: BorderSide(color: myPrimarySwatch) ,borderRadius: BorderRadius.circular(16)),
    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    //shadowColor: myPrimarySwatch[200],
    //surfaceTintColor: Colors.transparent,
    
  ),
);

const MaterialColor myPrimarySwatch = MaterialColor(
  0xFF2557A4, // Основной цвет (500)
  {
    50: Color(0xFFE5EDF8),
    100: Color(0xFFBED2EC),
    200: Color(0xFF93B5E0),
    300: Color(0xFF6798D4),
    400: Color(0xFF4682CA),
    500: Color(0xFF2557A4), // основной цвет
    600: Color(0xFF214F9C),
    700: Color(0xFF1B4692),
    800: Color(0xFF163C89),
    900: Color(0xFF0D2C78),
  },
);

const _textTheme = TextTheme(
  // Заголовки
  displayLarge: TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    height: 1.2,
  ),
  displayMedium: TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    height: 1.2,
  ),
  displaySmall: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 1.2,
  ),

  // Заголовки
  headlineLarge: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.3,
  ),
  headlineMedium: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.3,
  ),
  headlineSmall: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
  ),

  // Заголовки
  titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, height: 1.4),
  titleMedium: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    height: 1.4,
  ),
  titleSmall: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4),

  // Тело текста
  bodyLarge: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.normal,
    height: 1.5,
  ),
  bodyMedium: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    height: 1.5,
  ),
  bodySmall: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.5,
  ),

  // Лейблы
  labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.4),
  labelMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.4,
  ),
  labelSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, height: 1.4),
);
