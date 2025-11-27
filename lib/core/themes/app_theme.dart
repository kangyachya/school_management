import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Light Color Scheme
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF2563EB),      // Biru profesional
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFDBEAFE),
    onPrimaryContainer: Color(0xFF1E40AF),
    secondary: Color(0xFF7C3AED),    // Ungu aksen
    onSecondary: Colors.white,
    secondaryContainer: Color(0xFFEDE9FE),
    onSecondaryContainer: Color(0xFF5B21B6),
    tertiary: Color(0xFF059669),     // Hijau success
    onTertiary: Colors.white,
    error: Color(0xFFDC2626),        // Merah error
    onError: Colors.white,
    background: Color(0xFFF8FAFC),   // Background utama
    onBackground: Color(0xFF0F172A), // Text utama
    surface: Colors.white,           // Card, dialog background
    onSurface: Color(0xFF0F172A),    // Text di surface
    surfaceVariant: Color(0xFFF1F5F9), // Background alternatif
    onSurfaceVariant: Color(0xFF64748B), // Text secondary
    outline: Color(0xFFE2E8F0),      // Border
    shadow: Color(0xFF1E293B),       // Shadow
  );

  // Dark Color Scheme
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF60A5FA),
    onPrimary: Color(0xFF0F172A),
    primaryContainer: Color(0xFF1E3A8A),
    onPrimaryContainer: Color(0xFFDBEAFE),
    secondary: Color(0xFFA78BFA),
    onSecondary: Color(0xFF0F172A),
    secondaryContainer: Color(0xFF4C1D95),
    onSecondaryContainer: Color(0xFFEDE9FE),
    tertiary: Color(0xFF34D399),
    onTertiary: Color(0xFF0F172A),
    error: Color(0xFFF87171),
    onError: Color(0xFF0F172A),
    background: Color(0xFF0F172A),   // Dark background
    onBackground: Color(0xFFF1F5F9), // Text light di dark background
    surface: Color(0xFF1E293B),      // Card, dialog di dark mode
    onSurface: Color(0xFFF1F5F9),
    surfaceVariant: Color(0xFF334155),
    onSurfaceVariant: Color(0xFFCBD5E1),
    outline: Color(0xFF475569),
    shadow: Color(0xFF000000),
  );

  // Text Themes
  static TextTheme _buildTextTheme(TextTheme base, ColorScheme colorScheme) {
    return base.copyWith(
      displayLarge: GoogleFonts.inter(
        fontSize: 57,
        fontWeight: FontWeight.w400,
        color: colorScheme.onBackground,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 45,
        fontWeight: FontWeight.w400,
        color: colorScheme.onBackground,
      ),
      displaySmall: GoogleFonts.inter(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: colorScheme.onBackground,
      ),
      headlineLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: colorScheme.onBackground,
      ),
      headlineMedium: GoogleFonts.inter(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: colorScheme.onBackground,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: colorScheme.onBackground,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: colorScheme.onBackground,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        color: colorScheme.onBackground,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: colorScheme.onSurfaceVariant,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
        color: colorScheme.onBackground,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
        color: colorScheme.onBackground,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        color: colorScheme.onSurfaceVariant,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: colorScheme.onPrimary,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: colorScheme.onSurfaceVariant,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }

  // AppBar Theme
  static AppBarTheme _buildAppBarTheme(ColorScheme colorScheme) {
    return AppBarTheme(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      iconTheme: IconThemeData(
        color: colorScheme.onSurface,
        size: 24,
      ),
      surfaceTintColor: Colors.transparent,
    );
  }

  // Card Theme
  static CardTheme _buildCardTheme(ColorScheme colorScheme) {
    return CardTheme(
      color: colorScheme.surface,
      elevation: 1,
      shadowColor: colorScheme.shadow.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,
    );
  }

  // Input Decoration Theme
  static InputDecorationTheme _buildInputDecorationTheme(ColorScheme colorScheme) {
    return InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: colorScheme.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: colorScheme.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: colorScheme.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: colorScheme.error, width: 2),
      ),
      labelStyle: GoogleFonts.inter(
        color: colorScheme.onSurfaceVariant,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      hintStyle: GoogleFonts.inter(
        color: colorScheme.onSurfaceVariant,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      errorStyle: GoogleFonts.inter(
        color: colorScheme.error,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // Button Themes
  static ElevatedButtonThemeData _buildElevatedButtonTheme(ColorScheme colorScheme) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        disabledBackgroundColor: colorScheme.onSurface.withOpacity(0.12),
        disabledForegroundColor: colorScheme.onSurface.withOpacity(0.38),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  static OutlinedButtonThemeData _buildOutlinedButtonTheme(ColorScheme colorScheme) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        side: BorderSide(color: colorScheme.primary),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  static TextButtonThemeData _buildTextButtonTheme(ColorScheme colorScheme) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Bottom Navigation Bar Theme
  static BottomNavigationBarThemeData _buildBottomNavTheme(ColorScheme colorScheme) {
    return BottomNavigationBarThemeData(
      backgroundColor: colorScheme.surface,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      elevation: 2,
      type: BottomNavigationBarType.fixed,
    );
  }

  // Navigation Bar Theme (for desktop/navigation rail)
  static NavigationBarThemeData _buildNavigationBarTheme(ColorScheme colorScheme) {
    return NavigationBarThemeData(
      backgroundColor: colorScheme.surface,
      indicatorColor: colorScheme.primaryContainer,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: colorScheme.onPrimaryContainer,
          );
        }
        return GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: colorScheme.onSurfaceVariant,
        );
      }),
    );
  }

  // Tab Bar Theme
  static TabBarTheme _buildTabBarTheme(ColorScheme colorScheme) {
    return TabBarTheme(
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: colorScheme.primary,
      ),
      indicatorSize: TabBarIndicatorSize.tab,
      labelColor: colorScheme.onPrimary,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
      labelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // Dialog Theme
  static DialogTheme _buildDialogTheme(ColorScheme colorScheme) {
    return DialogTheme(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      titleTextStyle: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
      contentTextStyle: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurfaceVariant,
      ),
    );
  }

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: lightColorScheme,
      textTheme: _buildTextTheme(ThemeData.light().textTheme, lightColorScheme),
      appBarTheme: _buildAppBarTheme(lightColorScheme),
      // cardTheme: _buildCardTheme(lightColorScheme),
      inputDecorationTheme: _buildInputDecorationTheme(lightColorScheme),
      elevatedButtonTheme: _buildElevatedButtonTheme(lightColorScheme),
      outlinedButtonTheme: _buildOutlinedButtonTheme(lightColorScheme),
      textButtonTheme: _buildTextButtonTheme(lightColorScheme),
      bottomNavigationBarTheme: _buildBottomNavTheme(lightColorScheme),
      navigationBarTheme: _buildNavigationBarTheme(lightColorScheme),
      // tabBarTheme: _buildTabBarTheme(lightColorScheme),
      // dialogTheme: _buildDialogTheme(lightColorScheme),
      
      // Additional Theme Properties
      scaffoldBackgroundColor: lightColorScheme.background,
      dividerColor: lightColorScheme.outline,
      disabledColor: lightColorScheme.onSurface.withOpacity(0.38),
      highlightColor: lightColorScheme.primary.withOpacity(0.1),
      splashColor: lightColorScheme.primary.withOpacity(0.2),
      
      // Visual Density
      visualDensity: VisualDensity.standard,
      
      // Platform specific
      platform: TargetPlatform.android,
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: darkColorScheme,
      textTheme: _buildTextTheme(ThemeData.dark().textTheme, darkColorScheme),
      appBarTheme: _buildAppBarTheme(darkColorScheme),
      // cardTheme: _buildCardTheme(darkColorScheme),
      inputDecorationTheme: _buildInputDecorationTheme(darkColorScheme),
      elevatedButtonTheme: _buildElevatedButtonTheme(darkColorScheme),
      outlinedButtonTheme: _buildOutlinedButtonTheme(darkColorScheme),
      textButtonTheme: _buildTextButtonTheme(darkColorScheme),
      bottomNavigationBarTheme: _buildBottomNavTheme(darkColorScheme),
      navigationBarTheme: _buildNavigationBarTheme(darkColorScheme),
      // tabBarTheme: _buildTabBarTheme(darkColorScheme),
      // dialogTheme: _buildDialogTheme(darkColorScheme),
      
      // Additional Theme Properties
      scaffoldBackgroundColor: darkColorScheme.background,
      dividerColor: darkColorScheme.outline,
      disabledColor: darkColorScheme.onSurface.withOpacity(0.38),
      highlightColor: darkColorScheme.primary.withOpacity(0.1),
      splashColor: darkColorScheme.primary.withOpacity(0.2),
      
      // Visual Density
      visualDensity: VisualDensity.standard,
      
      // Platform specific
      platform: TargetPlatform.android,
    );
  }

  // Custom Text Styles untuk aplikasi sekolah
  static TextStyle get pageTitle {
    return GoogleFonts.inter(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: lightColorScheme.onBackground,
    );
  }

  static TextStyle get sectionTitle {
    return GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: lightColorScheme.onBackground,
    );
  }

  static TextStyle get cardTitle {
    return GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: lightColorScheme.onBackground,
    );
  }

  static TextStyle get bodyText {
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: lightColorScheme.onBackground,
    );
  }

  static TextStyle get captionText {
    return GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: lightColorScheme.onSurfaceVariant,
    );
  }

  // Role-based colors
  static Color get adminColor => const Color(0xFFDC2626);    // Red
  static Color get teacherColor => const Color(0xFF2563EB);  // Blue
  static Color get studentColor => const Color(0xFF059669);  // Green
  static Color get parentColor => const Color(0xFF7C3AED);   // Purple

  // Status colors
  static Color get presentColor => const Color(0xFF059669);  // Green
  static Color get absentColor => const Color(0xFFDC2626);   // Red
  static Color get lateColor => const Color(0xFFD97706);     // Amber
  static Color get permitColor => const Color(0xFF7C3AED);   // Purple

  // Grade colors
  static Color get excellentGrade => const Color(0xFF059669); // A
  static Color get goodGrade => const Color(0xFF65A30D);      // B
  static Color get averageGrade => const Color(0xFFCA8A04);   // C
  static Color get poorGrade => const Color(0xFFEA580C);      // D
  static Color get failGrade => const Color(0xFFDC2626);      // E
}

// Extension untuk memudahkan akses theme
extension ThemeExtensions on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  
  // Custom colors
  Color get adminColor => AppTheme.adminColor;
  Color get teacherColor => AppTheme.teacherColor;
  Color get studentColor => AppTheme.studentColor;
  Color get parentColor => AppTheme.parentColor;
  
  // Status colors
  Color get presentColor => AppTheme.presentColor;
  Color get absentColor => AppTheme.absentColor;
  Color get lateColor => AppTheme.lateColor;
  Color get permitColor => AppTheme.permitColor;
  
  // Custom text styles
  TextStyle get pageTitleStyle => AppTheme.pageTitle;
  TextStyle get sectionTitleStyle => AppTheme.sectionTitle;
  TextStyle get cardTitleStyle => AppTheme.cardTitle;
  TextStyle get bodyTextStyle => AppTheme.bodyText;
  TextStyle get captionTextStyle => AppTheme.captionText;
}