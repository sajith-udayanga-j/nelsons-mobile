// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';

// class AppTheme {
//   // ===== COLOR PALETTE =====

//   // Palette derived from the Nelsons logo: deep navy + signal red.
//   // Navy = brand/primary, red = accent (the two logo colours), semantic
//   // green/amber for status, and navy-tinted neutrals so everything harmonises.

//   // Primary Colors (Logo Navy)
//   static const Color primaryBlue = Color(0xFF1B2A6B);
//   static const Color primaryBlueDark = Color(0xFF111B4D);
//   static const Color primaryBlueLight = Color(0xFF2E418F);

//   // Secondary / Accent Colors (Logo Red)
//   static const Color accentOrange = Color(0xFFD9262C);
//   static const Color accentOrangeDark = Color(0xFFB11E23);
//   static const Color accentOrangeLight = Color(0xFFEF5A5F);

//   // Success Colors (Emerald)
//   static const Color successGreen = Color(0xFF16A34A);
//   static const Color successGreenDark = Color(0xFF15803D);
//   static const Color successGreenLight = Color(0xFF4ADE80);

//   // Warning Colors (Amber)
//   static const Color warningAmber = Color(0xFFD97706);
//   static const Color warningAmberDark = Color(0xFFB45309);
//   static const Color warningAmberLight = Color(0xFFFCD34D);

//   // Error Colors
//   static const Color errorRed = Color(0xFFDC2626);
//   static const Color errorRedDark = Color(0xFFB91C1C);
//   static const Color errorRedLight = Color(0xFFF87171);

//   // Light Theme Neutral Colors (cool slate)
//   static const Color backgroundWhite = Color(0xFFF8FAFC);
//   static const Color cardWhite = Color(0xFFFFFFFF);
//   static const Color surfaceGray = Color(0xFFF1F5F9);
//   static const Color borderGray = Color(0xFFE2E8F0);

//   // Dark Theme Neutral Colors (deep navy slate)
//   static const Color backgroundDark = Color(0xFF0B1220);
//   static const Color cardDark = Color(0xFF111827);
//   static const Color surfaceDark = Color(0xFF1F2937);
//   static const Color borderDark = Color(0xFF334155);

//   // Light Theme Text Colors
//   static const Color textPrimary = Color(0xFF0F172A);
//   static const Color textSecondary = Color(0xFF334155);
//   static const Color textTertiary = Color(0xFF64748B);
//   static const Color textDisabled = Color(0xFF94A3B8);

//   // Dark Theme Text Colors
//   static const Color textPrimaryDark = Color(0xFFF1F5F9);
//   static const Color textSecondaryDark = Color(0xFFCBD5E1);
//   static const Color textTertiaryDark = Color(0xFF94A3B8);
//   static const Color textDisabledDark = Color(0xFF64748B);

//   // ===== GRADIENT DEFINITIONS =====

//   static const LinearGradient primaryGradient = LinearGradient(
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//     colors: [primaryBlue, primaryBlueLight, primaryBlueDark],
//   );

//   static const LinearGradient accentGradient = LinearGradient(
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//     colors: [accentOrange, accentOrangeLight],
//   );

//   static const LinearGradient successGradient = LinearGradient(
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//     colors: [successGreen, successGreenLight],
//   );

//   // Dark theme gradients
//   static const LinearGradient primaryGradientDark = LinearGradient(
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//     colors: [primaryBlueDark, primaryBlue, primaryBlueLight],
//   );

//   // ===== LIGHT THEME =====

//   static ThemeData get lightTheme {
//     return ThemeData(
//       useMaterial3: true,
//       scaffoldBackgroundColor: backgroundWhite,
//       brightness: Brightness.light,

//       // Color Scheme
//       colorScheme: ColorScheme.fromSeed(
//         seedColor: primaryBlue,
//         brightness: Brightness.light,
//         primary: primaryBlue,
//         onPrimary: Colors.white,
//         secondary: accentOrange,
//         onSecondary: Colors.white,
//         surface: cardWhite,
//         onSurface: textPrimary,
//         error: errorRed,
//         onError: Colors.white,
//       ),

//       // App Bar Theme
//       appBarTheme: const AppBarTheme(
//         elevation: 0,
//         backgroundColor: primaryBlue,
//         foregroundColor: Colors.white,
//         systemOverlayStyle: SystemUiOverlayStyle.light,
//         titleTextStyle: TextStyle(
//           color: Colors.white,
//           fontSize: 20,
//           fontWeight: FontWeight.w600,
//         ),
//         iconTheme: IconThemeData(color: Colors.white),
//       ),

//       // Elevated Button Theme
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: primaryBlue,
//           foregroundColor: Colors.white,
//           elevation: 6,
//           shadowColor: primaryBlue.withValues(alpha: 0.3),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
//           textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//       ),

//       // Outlined Button Theme
//       outlinedButtonTheme: OutlinedButtonThemeData(
//         style: OutlinedButton.styleFrom(
//           foregroundColor: primaryBlue,
//           side: const BorderSide(color: primaryBlue, width: 2),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
//           textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//       ),

//       // Text Button Theme
//       textButtonTheme: TextButtonThemeData(
//         style: TextButton.styleFrom(
//           foregroundColor: primaryBlue,
//           textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//       ),

//       // Input Decoration Theme
//       inputDecorationTheme: InputDecorationTheme(
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: borderGray),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: primaryBlue, width: 2),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: errorRed),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: errorRed, width: 2),
//         ),
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 16,
//         ),
//         labelStyle: const TextStyle(color: textSecondary),
//         hintStyle: const TextStyle(color: textTertiary),
//       ),

//       // Card Theme
//       cardTheme: CardThemeData(
//         color: cardWhite,
//         elevation: 4,
//         shadowColor: Colors.black.withValues(alpha: 0.1),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         margin: const EdgeInsets.all(8),
//       ),

//       // List Tile Theme
//       listTileTheme: const ListTileThemeData(
//         contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(12)),
//         ),
//       ),

//       // Bottom Navigation Bar Theme
//       bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//         backgroundColor: cardWhite,
//         selectedItemColor: primaryBlue,
//         unselectedItemColor: textTertiary,
//         type: BottomNavigationBarType.fixed,
//         elevation: 8,
//       ),

//       // Floating Action Button Theme
//       floatingActionButtonTheme: const FloatingActionButtonThemeData(
//         backgroundColor: accentOrange,
//         foregroundColor: Colors.white,
//         elevation: 6,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(16)),
//         ),
//       ),

//       // Checkbox Theme
//       checkboxTheme: CheckboxThemeData(
//         fillColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlue;
//           }
//           return Colors.transparent;
//         }),
//         checkColor: WidgetStateProperty.all(Colors.white),
//       ),

//       // Radio Theme
//       radioTheme: RadioThemeData(
//         fillColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlue;
//           }
//           return textTertiary;
//         }),
//       ),

//       // Switch Theme
//       switchTheme: SwitchThemeData(
//         thumbColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlue;
//           }
//           return Colors.grey;
//         }),
//         trackColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlue.withValues(alpha: 0.5);
//           }
//           return Colors.grey.withValues(alpha: 0.3);
//         }),
//       ),

//       // Divider Theme
//       dividerTheme: const DividerThemeData(
//         color: borderGray,
//         thickness: 1,
//         space: 1,
//       ),

//       // Text Theme
//       textTheme: _buildTextTheme(false),
//     );
//   }

//   // ===== DARK THEME =====

//   static ThemeData get darkTheme {
//     return ThemeData(
//       useMaterial3: true,
//       scaffoldBackgroundColor: backgroundDark,
//       brightness: Brightness.dark,

//       // Color Scheme
//       colorScheme: ColorScheme.fromSeed(
//         seedColor: primaryBlue,
//         brightness: Brightness.dark,
//         primary: primaryBlueLight,
//         onPrimary: Colors.white,
//         secondary: accentOrangeLight,
//         onSecondary: Colors.black,
//         surface: cardDark,
//         onSurface: textPrimaryDark,
//         error: errorRedLight,
//         onError: Colors.black,
//       ),

//       // App Bar Theme
//       appBarTheme: const AppBarTheme(
//         elevation: 0,
//         backgroundColor: cardDark,
//         foregroundColor: textPrimaryDark,
//         systemOverlayStyle: SystemUiOverlayStyle.light,
//         titleTextStyle: TextStyle(
//           color: textPrimaryDark,
//           fontSize: 20,
//           fontWeight: FontWeight.w600,
//         ),
//         iconTheme: IconThemeData(color: textPrimaryDark),
//       ),

//       // Elevated Button Theme
//       elevatedButtonTheme: ElevatedButtonThemeData(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: primaryBlueLight,
//           foregroundColor: Colors.white,
//           elevation: 6,
//           shadowColor: primaryBlueLight.withValues(alpha: 0.3),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
//           textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//       ),

//       // Outlined Button Theme
//       outlinedButtonTheme: OutlinedButtonThemeData(
//         style: OutlinedButton.styleFrom(
//           foregroundColor: primaryBlueLight,
//           side: const BorderSide(color: primaryBlueLight, width: 2),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
//           textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//       ),

//       // Text Button Theme
//       textButtonTheme: TextButtonThemeData(
//         style: TextButton.styleFrom(
//           foregroundColor: primaryBlueLight,
//           textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//       ),

//       // Input Decoration Theme
//       inputDecorationTheme: InputDecorationTheme(
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: borderDark),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: primaryBlueLight, width: 2),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: errorRedLight),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: errorRedLight, width: 2),
//         ),
//         contentPadding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 16,
//         ),
//         labelStyle: const TextStyle(color: textSecondaryDark),
//         hintStyle: const TextStyle(color: textTertiaryDark),
//         filled: true,
//         fillColor: surfaceDark,
//       ),

//       // Card Theme
//       cardTheme: CardThemeData(
//         color: cardDark,
//         elevation: 4,
//         shadowColor: Colors.black.withValues(alpha: 0.3),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         margin: const EdgeInsets.all(8),
//       ),

//       // List Tile Theme
//       listTileTheme: const ListTileThemeData(
//         contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(12)),
//         ),
//       ),

//       // Bottom Navigation Bar Theme
//       bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//         backgroundColor: cardDark,
//         selectedItemColor: primaryBlueLight,
//         unselectedItemColor: textTertiaryDark,
//         type: BottomNavigationBarType.fixed,
//         elevation: 8,
//       ),

//       // Floating Action Button Theme
//       floatingActionButtonTheme: const FloatingActionButtonThemeData(
//         backgroundColor: accentOrangeLight,
//         foregroundColor: Colors.black,
//         elevation: 6,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.all(Radius.circular(16)),
//         ),
//       ),

//       // Checkbox Theme
//       checkboxTheme: CheckboxThemeData(
//         fillColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlueLight;
//           }
//           return Colors.transparent;
//         }),
//         checkColor: WidgetStateProperty.all(Colors.white),
//       ),

//       // Radio Theme
//       radioTheme: RadioThemeData(
//         fillColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlueLight;
//           }
//           return textTertiaryDark;
//         }),
//       ),

//       // Switch Theme
//       switchTheme: SwitchThemeData(
//         thumbColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlueLight;
//           }
//           return Colors.grey;
//         }),
//         trackColor: WidgetStateProperty.resolveWith((states) {
//           if (states.contains(WidgetState.selected)) {
//             return primaryBlueLight.withValues(alpha: 0.5);
//           }
//           return Colors.grey.withValues(alpha: 0.3);
//         }),
//       ),

//       // Divider Theme
//       dividerTheme: const DividerThemeData(
//         color: borderDark,
//         thickness: 1,
//         space: 1,
//       ),

//       // Text Theme
//       textTheme: _buildTextTheme(true),
//     );
//   }

//   // ===== TEXT THEME =====

//   static TextTheme _buildTextTheme(bool isDark) {
//     final Color primaryTextColor = isDark ? textPrimaryDark : textPrimary;
//     final Color secondaryTextColor = isDark ? textSecondaryDark : textSecondary;
//     final Color tertiaryTextColor = isDark ? textTertiaryDark : textTertiary;

//     return TextTheme(
//       // Headlines
//       headlineLarge: TextStyle(
//         fontSize: 32,
//         fontWeight: FontWeight.bold,
//         color: primaryTextColor,
//         letterSpacing: -0.5,
//       ),
//       headlineMedium: TextStyle(
//         fontSize: 28,
//         fontWeight: FontWeight.bold,
//         color: primaryTextColor,
//         letterSpacing: -0.25,
//       ),
//       headlineSmall: TextStyle(
//         fontSize: 24,
//         fontWeight: FontWeight.w600,
//         color: primaryTextColor,
//       ),

//       // Titles
//       titleLarge: TextStyle(
//         fontSize: 22,
//         fontWeight: FontWeight.w600,
//         color: primaryTextColor,
//       ),
//       titleMedium: TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.w600,
//         color: primaryTextColor,
//       ),
//       titleSmall: TextStyle(
//         fontSize: 16,
//         fontWeight: FontWeight.w600,
//         color: primaryTextColor,
//       ),

//       // Body Text
//       bodyLarge: TextStyle(
//         fontSize: 16,
//         fontWeight: FontWeight.normal,
//         color: primaryTextColor,
//       ),
//       bodyMedium: TextStyle(
//         fontSize: 14,
//         fontWeight: FontWeight.normal,
//         color: secondaryTextColor,
//       ),
//       bodySmall: TextStyle(
//         fontSize: 12,
//         fontWeight: FontWeight.normal,
//         color: tertiaryTextColor,
//       ),

//       // Labels
//       labelLarge: TextStyle(
//         fontSize: 14,
//         fontWeight: FontWeight.w600,
//         color: primaryTextColor,
//       ),
//       labelMedium: TextStyle(
//         fontSize: 12,
//         fontWeight: FontWeight.w600,
//         color: secondaryTextColor,
//       ),
//       labelSmall: TextStyle(
//         fontSize: 10,
//         fontWeight: FontWeight.w600,
//         color: tertiaryTextColor,
//       ),
//     );
//   }

//   // ===== CUSTOM STYLES FOR BUSINESS FEATURES =====

//   // Stock Status Colors
//   static Color getStockStatusColor(String status, {bool isDark = false}) {
//     switch (status.toLowerCase()) {
//       case 'in_stock':
//       case 'available':
//         return isDark ? successGreenLight : successGreen;
//       case 'low_stock':
//       case 'limited':
//         return isDark ? warningAmberLight : warningAmber;
//       case 'out_of_stock':
//       case 'unavailable':
//         return isDark ? errorRedLight : errorRed;
//       default:
//         return isDark ? textTertiaryDark : textTertiary;
//     }
//   }

//   // Price Text Style (theme-aware)
//   static TextStyle priceTextStyle(bool isDark) => TextStyle(
//     fontSize: 18,
//     fontWeight: FontWeight.bold,
//     color: isDark ? primaryBlueLight : primaryBlue,
//   );

//   // Receipt Text Style (theme-aware)
//   static TextStyle receiptTextStyle(bool isDark) => TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.normal,
//     color: isDark ? textPrimaryDark : textPrimary,
//     fontFamily: 'monospace',
//   );

//   // Status Badge Decoration
//   static BoxDecoration statusBadgeDecoration(Color color) {
//     return BoxDecoration(
//       color: color.withValues(alpha: 0.1),
//       borderRadius: BorderRadius.circular(20),
//       border: Border.all(color: color, width: 1),
//     );
//   }

//   // Business Card Decoration (theme-aware)
//   static BoxDecoration businessCardDecoration(bool isDark) => BoxDecoration(
//     color: isDark ? cardDark : cardWhite,
//     borderRadius: BorderRadius.circular(16),
//     boxShadow: [
//       BoxShadow(
//         color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
//         blurRadius: 10,
//         offset: const Offset(0, 4),
//       ),
//     ],
//   );

//   // Action Button Decoration (theme-aware)
//   static BoxDecoration actionButtonDecoration(bool isDark) => BoxDecoration(
//     gradient:
//         isDark
//             ? const LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [accentOrangeDark, accentOrange],
//             )
//             : accentGradient,
//     borderRadius: BorderRadius.circular(12),
//     boxShadow: [
//       BoxShadow(
//         color: (isDark ? accentOrangeLight : accentOrange).withValues(
//           alpha: 0.3,
//         ),
//         blurRadius: 8,
//         offset: const Offset(0, 4),
//       ),
//     ],
//   );

//   // ===== THEME-AWARE GETTERS =====

//   // These getters provide theme-aware colors based on current brightness
//   static Color getBackgroundColor(BuildContext context) {
//     return Theme.of(context).brightness == Brightness.dark
//         ? backgroundDark
//         : backgroundWhite;
//   }

//   static Color getCardColor(BuildContext context) {
//     return Theme.of(context).brightness == Brightness.dark
//         ? cardDark
//         : cardWhite;
//   }

//   static Color getSurfaceColor(BuildContext context) {
//     return Theme.of(context).brightness == Brightness.dark
//         ? surfaceDark
//         : surfaceGray;
//   }

//   static Color getBorderColor(BuildContext context) {
//     return Theme.of(context).brightness == Brightness.dark
//         ? borderDark
//         : borderGray;
//   }

//   static Color getPrimaryTextColor(BuildContext context) {
//     return Theme.of(context).brightness == Brightness.dark
//         ? textPrimaryDark
//         : textPrimary;
//   }

//   static Color getSecondaryTextColor(BuildContext context) {
//     return Theme.of(context).brightness == Brightness.dark
//         ? textSecondaryDark
//         : textSecondary;
//   }

//   static Color getTertiaryTextColor(BuildContext context) {
//     return Theme.of(context).brightness == Brightness.dark
//         ? textTertiaryDark
//         : textTertiary;
//   }

//   static BoxDecoration getBusinessCardDecoration(BuildContext context) {
//     return businessCardDecoration(
//       Theme.of(context).brightness == Brightness.dark,
//     );
//   }
// }

// // ===== EXTENSION FOR EASY ACCESS =====

// extension ThemeExtension on BuildContext {
//   ThemeData get theme => Theme.of(this);
//   ColorScheme get colorScheme => Theme.of(this).colorScheme;
//   TextTheme get textTheme => Theme.of(this).textTheme;
//   bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class AppTheme {
  // ===== DESIGN TOKENS (RADII & SPACING) =====

  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusCard = 16;
  static const double radiusDialog = 24;
  static const double radiusSheet = 28;

  // ===== COLOR PALETTE (NELSONS BRAND) =====
  // Derived from the Nelsons logo: Deep Navy + Signal Red.
  // Navy = brand/primary, Red = brand accent, Emerald/Amber/Crimson = semantic states,
  // paired with cool navy-tinted slate neutrals for clean light & dark surfaces.

  // Primary Colors (Logo Navy)
  static const Color primaryBlue = Color(0xFF1B2A6B);
  static const Color primaryBlueDark = Color(0xFF111B4D);
  static const Color primaryBlueLight = Color(0xFF2E418F);

  // Dark-mode accessible brand tones (high contrast on #0B1220 / #111827 surfaces)
  static const Color primaryActionDark = Color(0xFF3A52B8);
  static const Color primaryTextDark = Color(0xFF8199F8);

  // Secondary / Accent Colors (Logo Red)
  static const Color accentOrange = Color(0xFFD9262C);
  static const Color accentOrangeDark = Color(0xFFB11E23);
  static const Color accentOrangeLight = Color(0xFFEF5A5F);

  // Success Colors (Emerald)
  static const Color successGreen = Color(0xFF16A34A);
  static const Color successGreenDark = Color(0xFF15803D);
  static const Color successGreenLight = Color(0xFF4ADE80);

  // Warning Colors (Amber)
  static const Color warningAmber = Color(0xFFD97706);
  static const Color warningAmberDark = Color(0xFFB45309);
  static const Color warningAmberLight = Color(0xFFFBBF24);

  // Error Colors
  static const Color errorRed = Color(0xFFDC2626);
  static const Color errorRedDark = Color(0xFFB91C1C);
  static const Color errorRedLight = Color(0xFFF87171);

  // Light Theme Neutral Colors (cool slate)
  static const Color backgroundWhite = Color(0xFFF8FAFC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color surfaceGray = Color(0xFFF1F5F9);
  static const Color borderGray = Color(0xFFE2E8F0);

  // Dark Theme Neutral Colors (deep navy slate)
  static const Color backgroundDark = Color(0xFF0B1220);
  static const Color cardDark = Color(0xFF111827);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color borderDark = Color(0xFF293548);

  // Light Theme Text Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textTertiary = Color(0xFF64748B);
  static const Color textDisabled = Color(0xFF94A3B8);

  // Dark Theme Text Colors
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);
  static const Color textTertiaryDark = Color(0xFF94A3B8);
  static const Color textDisabledDark = Color(0xFF64748B);

  // ===== GRADIENT DEFINITIONS (Preserved for compatibility) =====

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, primaryBlueLight, primaryBlueDark],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentOrange, accentOrangeLight],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [successGreen, successGreenLight],
  );

  static const LinearGradient primaryGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlueDark, primaryBlue, primaryBlueLight],
  );

  // ===== LIGHT THEME =====

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundWhite,
      brightness: Brightness.light,

      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: Brightness.light,
        primary: primaryBlue,
        onPrimary: Colors.white,
        secondary: accentOrange,
        onSecondary: Colors.white,
        surface: cardWhite,
        onSurface: textPrimary,
        error: errorRed,
        onError: Colors.white,
        outline: borderGray,
      ),

      // Surface-adaptive modern AppBar (no heavy solid banner)
      appBarTheme: const AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: cardWhite,
        foregroundColor: textPrimary,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        iconTheme: IconThemeData(color: textPrimary),
      ),

      // Flat, clean primary buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          minimumSize: const Size(0, 48),
          side: const BorderSide(color: borderGray, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),

      // Soft filled modern inputs
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceGray,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: borderGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: borderGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: primaryBlue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: errorRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: errorRed, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        labelStyle: const TextStyle(color: textSecondary, fontSize: 14),
        hintStyle: const TextStyle(color: textTertiary, fontSize: 14),
      ),

      // Flat hairline cards (no heavy blurry drop shadows)
      cardTheme: CardThemeData(
        color: cardWhite,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: const BorderSide(color: borderGray),
        ),
        margin: EdgeInsets.zero,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: cardWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusDialog),
        ),
      ),

      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: cardWhite,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusSheet),
          ),
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
      ),

      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: cardWhite,
        selectedItemColor: primaryBlue,
        unselectedItemColor: textTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: accentOrange,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primaryBlue;
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),

      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primaryBlue;
          return textTertiary;
        }),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return textTertiary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primaryBlue;
          return borderGray;
        }),
      ),

      dividerTheme: const DividerThemeData(
        color: borderGray,
        thickness: 1,
        space: 1,
      ),

      textTheme: _buildTextTheme(false),
    );
  }

  // ===== DARK THEME =====

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundDark,
      brightness: Brightness.dark,

      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: Brightness.dark,
        primary: primaryTextDark,
        onPrimary: Colors.white,
        secondary: accentOrangeLight,
        onSecondary: Colors.white,
        surface: cardDark,
        onSurface: textPrimaryDark,
        error: errorRedLight,
        onError: Colors.black,
        outline: borderDark,
      ),

      appBarTheme: const AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0.5,
        backgroundColor: cardDark,
        foregroundColor: textPrimaryDark,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: TextStyle(
          color: textPrimaryDark,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        iconTheme: IconThemeData(color: textPrimaryDark),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryActionDark,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimaryDark,
          minimumSize: const Size(0, 48),
          side: const BorderSide(color: borderDark, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryTextDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: borderDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: borderDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: primaryTextDark, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: errorRedLight),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: const BorderSide(color: errorRedLight, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        labelStyle: const TextStyle(color: textSecondaryDark, fontSize: 14),
        hintStyle: const TextStyle(color: textTertiaryDark, fontSize: 14),
      ),

      cardTheme: CardThemeData(
        color: cardDark,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: const BorderSide(color: borderDark),
        ),
        margin: EdgeInsets.zero,
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: cardDark,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusDialog),
        ),
      ),

      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: cardDark,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusSheet),
          ),
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
      ),

      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: cardDark,
        selectedItemColor: primaryTextDark,
        unselectedItemColor: textTertiaryDark,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: accentOrange,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primaryActionDark;
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),

      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primaryTextDark;
          return textTertiaryDark;
        }),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return textTertiaryDark;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primaryActionDark;
          return borderDark;
        }),
      ),

      dividerTheme: const DividerThemeData(
        color: borderDark,
        thickness: 1,
        space: 1,
      ),

      textTheme: _buildTextTheme(true),
    );
  }

  // ===== TEXT THEME =====

  static TextTheme _buildTextTheme(bool isDark) {
    final Color primaryTextColor = isDark ? textPrimaryDark : textPrimary;
    final Color secondaryTextColor = isDark ? textSecondaryDark : textSecondary;
    final Color tertiaryTextColor = isDark ? textTertiaryDark : textTertiary;

    return TextTheme(
      headlineLarge: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        color: primaryTextColor,
        letterSpacing: -0.6,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: primaryTextColor,
        letterSpacing: -0.4,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
        letterSpacing: -0.3,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
        letterSpacing: -0.2,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: primaryTextColor,
      ),
      titleSmall: TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: primaryTextColor,
        height: 1.45,
      ),
      bodyMedium: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: secondaryTextColor,
        height: 1.4,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: tertiaryTextColor,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: secondaryTextColor,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: tertiaryTextColor,
      ),
    );
  }

  // ===== CUSTOM STYLES FOR BUSINESS FEATURES =====

  static Color getStockStatusColor(String status, {bool isDark = false}) {
    switch (status.toLowerCase()) {
      case 'in_stock':
      case 'available':
        return isDark ? successGreenLight : successGreen;
      case 'low_stock':
      case 'limited':
        return isDark ? warningAmberLight : warningAmber;
      case 'out_of_stock':
      case 'unavailable':
        return isDark ? errorRedLight : errorRed;
      default:
        return isDark ? textTertiaryDark : textTertiary;
    }
  }

  static TextStyle priceTextStyle(bool isDark) => TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.2,
    color: isDark ? primaryTextDark : primaryBlue,
  );

  static TextStyle receiptTextStyle(bool isDark) => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: isDark ? textPrimaryDark : textPrimary,
    fontFamily: 'monospace',
  );

  static BoxDecoration statusBadgeDecoration(Color color) {
    return BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(radiusSm),
    );
  }

  static BoxDecoration businessCardDecoration(bool isDark) => BoxDecoration(
    color: isDark ? cardDark : cardWhite,
    borderRadius: BorderRadius.circular(radiusCard),
    border: Border.all(color: isDark ? borderDark : borderGray),
  );

  static BoxDecoration actionButtonDecoration(bool isDark) => BoxDecoration(
    color: isDark ? accentOrange : accentOrange,
    borderRadius: BorderRadius.circular(radiusMd),
  );

  // ===== CENTRALIZED THEME-AWARE GETTERS =====
  // Always prefer these inside screens & widgets so light/dark colors stay in sync.

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  /// Brand color for text, icons, links, and active outlines (WCAG-safe in dark mode)
  static Color getPrimaryColor(BuildContext context) =>
      _isDark(context) ? primaryTextDark : primaryBlue;

  /// Brand fill color for primary buttons & badges with white foreground text
  static Color getPrimaryActionColor(BuildContext context) =>
      _isDark(context) ? primaryActionDark : primaryBlue;

  /// Brand accent color (Nelsons Signal Red)
  static Color getAccentColor(BuildContext context) =>
      _isDark(context) ? accentOrangeLight : accentOrange;

  static Color getSuccessColor(BuildContext context) =>
      _isDark(context) ? successGreenLight : successGreen;

  static Color getWarningColor(BuildContext context) =>
      _isDark(context) ? warningAmberLight : warningAmber;

  static Color getErrorColor(BuildContext context) =>
      _isDark(context) ? errorRedLight : errorRed;

  static Color getBackgroundColor(BuildContext context) =>
      _isDark(context) ? backgroundDark : backgroundWhite;

  static Color getCardColor(BuildContext context) =>
      _isDark(context) ? cardDark : cardWhite;

  static Color getSurfaceColor(BuildContext context) =>
      _isDark(context) ? surfaceDark : surfaceGray;

  static Color getBorderColor(BuildContext context) =>
      _isDark(context) ? borderDark : borderGray;

  static Color getPrimaryTextColor(BuildContext context) =>
      _isDark(context) ? textPrimaryDark : textPrimary;

  static Color getSecondaryTextColor(BuildContext context) =>
      _isDark(context) ? textSecondaryDark : textSecondary;

  static Color getTertiaryTextColor(BuildContext context) =>
      _isDark(context) ? textTertiaryDark : textTertiary;

  static Color getDisabledTextColor(BuildContext context) =>
      _isDark(context) ? textDisabledDark : textDisabled;

  /// Clean modern flat card with optional active/error hairline highlight
  static BoxDecoration getCardDecoration(
    BuildContext context, {
    bool isSelected = false,
    bool isError = false,
  }) {
    final borderColor = isError
        ? getErrorColor(context)
        : isSelected
        ? getPrimaryColor(context).withValues(alpha: 0.45)
        : getBorderColor(context);

    return BoxDecoration(
      color: getCardColor(context),
      borderRadius: BorderRadius.circular(radiusCard),
      border: Border.all(
        color: borderColor,
        width: (isSelected || isError) ? 1.4 : 1,
      ),
    );
  }

  /// Soft tonal icon container used across headers, lists, and dialogs
  static BoxDecoration getTonalIconDecoration(
    BuildContext context,
    Color color, {
    double radius = 12,
  }) {
    return BoxDecoration(
      color: color.withValues(alpha: _isDark(context) ? 0.16 : 0.1),
      borderRadius: BorderRadius.circular(radius),
    );
  }

  static BoxDecoration getBusinessCardDecoration(BuildContext context) =>
      businessCardDecoration(_isDark(context));
}

// ===== EXTENSION FOR EASY ACCESS =====

extension ThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
