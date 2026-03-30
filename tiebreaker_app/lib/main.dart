import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/decision_service.dart';
import 'screens/home_screen.dart';

void main() => runApp(const TiebreakerApp());

class TiebreakerApp extends StatelessWidget {
  const TiebreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Red-themed Palette (Dark Mode)
    const Color redBase = Color(0xFF1E0E0E);      // Deep dark red-black
    const Color redMantle = Color(0xFF180808);    // Slightly darker
    const Color redCrust = Color(0xFF110505);     // Darkest
    const Color redText = Color(0xFFF2E9E9);      // Off-white with red tint
    const Color redSubtext = Color(0xFFE0C1C1);   // Muted rose
    const Color redPrimary = Color(0xFFF38BA8);   // Vibrant Red
    const Color redSecondary = Color(0xFFE64553); // Crimson
    const Color redAccent = Color(0xFFF5E0DC);    // Rosewater
    const Color redSurface = Color(0xFF311D1D);   // Dark reddish-grey for cards/inputs

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DecisionService()),
      ],
      child: MaterialApp(
        title: 'Tiebreaker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          colorScheme: const ColorScheme.dark(
            primary: redPrimary,
            secondary: redSecondary,
            surface: redSurface,
            background: redBase,
            onPrimary: redCrust,
            onSecondary: redCrust,
            onSurface: redText,
            onBackground: redText,
          ),
          scaffoldBackgroundColor: redBase,
          appBarTheme: const AppBarTheme(
            backgroundColor: redMantle,
            foregroundColor: redText,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: redAccent,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: redPrimary,
              foregroundColor: redCrust,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: redSurface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: redPrimary, width: 2),
            ),
            labelStyle: const TextStyle(color: redSubtext),
            hintStyle: TextStyle(color: redSubtext.withOpacity(0.5)),
          ),
          textTheme: const TextTheme(
            headlineMedium: TextStyle(
              color: redText,
              fontWeight: FontWeight.bold,
            ),
            bodyLarge: TextStyle(color: redSubtext),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}