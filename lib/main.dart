import 'package:flutter/material.dart';
import 'pages/home_page.dart';

class CoffeeColors {
  static const night = Color(0xFF121212);
  static const charcoal = Color(0xFF1A1A1A);

  static const gold = Color(0xFFC9A66B);
  static const goldLight = Color(0xFFE3D3AC);
  static const goldFaint = Color(0x14C9A66B);

  static const ivory = Color(0xFF1E1E1E);
  static const ivoryMuted = Color(0xFF242322);

  static const textDark = Color(0xFFEDE7DC);
  static const textMuted = Color(0xFF8C8478);
  static const textOnDark = Color(0xFFEDE7DC);
  static const textOnDarkMuted = Color(0xFF8C8478);

  static const espresso = night;
  static const mocha = charcoal;
  static const latte = goldLight;
  static const cardBg = ivory;
}

const _kRadius = 4.0;
const _kFont = 'Georgia';

void main() {
  runApp(const ICTCafeApp());
}

class ICTCafeApp extends StatelessWidget {
  const ICTCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ICT-Cafe',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(),
      home: const HomePage(),
    );
  }

  ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: CoffeeColors.night,
      splashFactory: InkSparkle.splashFactory,
      splashColor: CoffeeColors.goldFaint,
      highlightColor: Colors.transparent,
      colorScheme: ColorScheme.fromSeed(
        seedColor: CoffeeColors.gold,
        brightness: Brightness.dark,
        primary: CoffeeColors.gold,
        secondary: CoffeeColors.goldLight,
        surface: CoffeeColors.ivory,
      ),
      fontFamily: _kFont,
      appBarTheme: _appBarTheme(),
      tabBarTheme: _tabBarTheme(),
      cardTheme: _cardTheme(),
      chipTheme: _chipTheme(),
      listTileTheme: _listTileTheme(),
      elevatedButtonTheme: _elevatedButtonTheme(),
      outlinedButtonTheme: _outlinedButtonTheme(),
      textButtonTheme: _textButtonTheme(),
      inputDecorationTheme: _inputDecorationTheme(),
      snackBarTheme: _snackBarTheme(),
      iconTheme: const IconThemeData(color: CoffeeColors.gold),
      dividerTheme: DividerThemeData(
        color: CoffeeColors.gold.withValues(alpha: 0.18),
        thickness: 0.6,
        space: 32,
      ),
      textTheme: _textTheme(),
    );
  }

  AppBarTheme _appBarTheme() {
    return const AppBarTheme(
      backgroundColor: CoffeeColors.charcoal,
      foregroundColor: CoffeeColors.gold,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      shadowColor: CoffeeColors.gold,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: CoffeeColors.gold,
        fontSize: 22,
        fontWeight: FontWeight.w500,
        fontFamily: _kFont,
        letterSpacing: 4.0,
      ),
    );
  }

  TabBarThemeData _tabBarTheme() {
    return TabBarThemeData(
      labelColor: CoffeeColors.gold,
      unselectedLabelColor: CoffeeColors.textOnDarkMuted,
      labelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 12,
        fontFamily: _kFont,
        letterSpacing: 1.2,
      ),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 12,
        fontFamily: _kFont,
        letterSpacing: 1.2,
      ),
      indicatorColor: CoffeeColors.gold,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.transparent,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
    );
  }

  CardThemeData _cardTheme() {
    return CardThemeData(
      color: CoffeeColors.ivory,
      elevation: 1,
      shadowColor: CoffeeColors.gold.withValues(alpha: 0.12),
      surfaceTintColor: Colors.transparent,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_kRadius),
        side: BorderSide(
          color: CoffeeColors.gold.withValues(alpha: 0.28),
          width: 0.7,
        ),
      ),
    );
  }

  ChipThemeData _chipTheme() {
    return ChipThemeData(
      backgroundColor: CoffeeColors.ivoryMuted,
      labelStyle: const TextStyle(
        color: CoffeeColors.gold,
        fontWeight: FontWeight.w600,
        fontSize: 13.5,
        fontFamily: _kFont,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_kRadius),
        side: BorderSide(
          color: CoffeeColors.gold.withValues(alpha: 0.45),
          width: 0.6,
        ),
      ),
      side: BorderSide.none,
    );
  }

  ListTileThemeData _listTileTheme() {
    return ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      iconColor: CoffeeColors.gold,
      textColor: CoffeeColors.textDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_kRadius),
      ),
    );
  }

  ElevatedButtonThemeData _elevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        foregroundColor: CoffeeColors.gold,
        elevation: 0,
        side: BorderSide(
          color: CoffeeColors.gold.withValues(alpha: 0.6),
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_kRadius),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 28),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.5,
          fontFamily: _kFont,
        ),
      ),
    );
  }

  OutlinedButtonThemeData _outlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CoffeeColors.goldLight,
        side: BorderSide(
          color: CoffeeColors.gold.withValues(alpha: 0.35),
          width: 0.8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_kRadius),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.2,
          fontFamily: _kFont,
        ),
      ),
    );
  }

  TextButtonThemeData _textButtonTheme() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: CoffeeColors.gold,
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.0,
          fontFamily: _kFont,
        ),
      ),
    );
  }

  InputDecorationTheme _inputDecorationTheme() {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(_kRadius),
      borderSide: BorderSide(color: CoffeeColors.gold.withValues(alpha: 0.25)),
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: CoffeeColors.ivory,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: CoffeeColors.gold, width: 1.1),
      ),
      hintStyle: TextStyle(color: CoffeeColors.textMuted, fontFamily: _kFont),
    );
  }

  SnackBarThemeData _snackBarTheme() {
    return SnackBarThemeData(
      backgroundColor: CoffeeColors.ivoryMuted,
      contentTextStyle: const TextStyle(
        color: CoffeeColors.textDark,
        fontFamily: _kFont,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_kRadius),
        side: BorderSide(color: CoffeeColors.gold.withValues(alpha: 0.3)),
      ),
      behavior: SnackBarBehavior.floating,
    );
  }

  TextTheme _textTheme() {
    return const TextTheme(
      headlineSmall: TextStyle(
        color: CoffeeColors.gold,
        fontWeight: FontWeight.w500,
        fontFamily: _kFont,
        letterSpacing: 1.5,
      ),
      titleLarge: TextStyle(
        color: CoffeeColors.textDark,
        fontWeight: FontWeight.w600,
        fontFamily: _kFont,
      ),
      titleMedium: TextStyle(
        color: CoffeeColors.textDark,
        fontWeight: FontWeight.w500,
        fontFamily: _kFont,
        height: 1.4,
        letterSpacing: 0.3,
      ),
      bodyLarge: TextStyle(color: CoffeeColors.textDark, fontFamily: _kFont),
      bodyMedium: TextStyle(color: CoffeeColors.textDark, fontFamily: _kFont),
      bodySmall: TextStyle(color: CoffeeColors.textMuted, fontFamily: _kFont),
    );
  }
}
