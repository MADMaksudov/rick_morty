import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

class ThemeProvider with ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    _isDarkMode = _storageService.getDarkMode();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _storageService.setDarkMode(_isDarkMode);
    notifyListeners();
  }

  ThemeData get themeData {
    if (_isDarkMode) {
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
}
