import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ThemeState extends Equatable {
  final bool isDarkMode;

  const ThemeState({required this.isDarkMode});

  @override
  List<Object?> get props => [isDarkMode];

  ThemeData get themeData {
    if (isDarkMode) {
      return ThemeData.dark().copyWith(
        primaryColor: const Color(0xFF00B5CC),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00B5CC),
          secondary: Color(0xFFBFDE42),
          surface: Color(0xFF1E1E1E),
        ),
        cardTheme: const CardThemeData(elevation: 4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          elevation: 0,
        ),
      );
    } else {
      return ThemeData.light().copyWith(
        primaryColor: const Color(0xFF00B5CC),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF00B5CC),
          secondary: Color(0xFFBFDE42),
          surface: Colors.white,
        ),
        cardTheme: const CardThemeData(elevation: 2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00B5CC),
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    }
  }

  ThemeState copyWith({bool? isDarkMode}) {
    return ThemeState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}
