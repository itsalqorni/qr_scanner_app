import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/landing_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const ScaroApp(),
    ),
  );
}

class ScaroApp extends StatelessWidget {
  const ScaroApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return MaterialApp(
      title: 'Scaro',
      debugShowCheckedModeBanner: false,
      theme: themeProvider.currentTheme,
      home: const LandingPage(),
    );
  }
}

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  ThemeData get currentTheme => _isDarkMode ? _darkTheme : _lightTheme;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // --- Rich & Elegant Green (Light) ---
  static final ThemeData _lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFFAFAFA), // Clean Off-White
    primaryColor: const Color(0xFF1B5E20), // deep Forest Green
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF1B5E20), // Deep Forest Green
      secondary: Color(0xFF2E7D32), // Similar tone for solid/monochromatic look
      onSurface: Color(0xFF212121), // Near Black
      surface: Color(0xFFFAFAFA),
      error: Color(0xFFFF5252),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFAFAFA),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(color: Color(0xFF1B5E20), fontSize: 20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: Color(0xFF1B5E20)),
    ),
    cardTheme: CardThemeData(
      elevation: 4, // Subtle elevation
      shadowColor: Colors.black.withValues(alpha: 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      color: Colors.white,
    ),
    textTheme: GoogleFonts.outfitTextTheme().apply(
      bodyColor: const Color(0xFF212121),
      displayColor: const Color(0xFF212121),
    ),
    iconTheme: const IconThemeData(color: Color(0xFF1B5E20)),
  );

  // --- Rich & Elegant Green (Dark) ---
  static final ThemeData _darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF121212), // Luxury Black
    primaryColor: const Color(0xFF66BB6A), // Elegant Medium Green
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF66BB6A),
      secondary: Color(0xFF81C784), // Soft Green
      onSurface: Colors.white,
      surface: Color(0xFF121212),
      error: Color(0xFFFF5252),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF121212),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: Color(0xFF333333), width: 1),
      ),
      color: const Color(0xFF1E1E1E),
    ),
    textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
    ),
    iconTheme: const IconThemeData(color: Color(0xFF66BB6A)),
  );
}
