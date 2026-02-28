import 'package:flutter/material.dart';

final Color primarySeedColor = Colors.deepPurple;

final ThemeData enterpriseLightTheme = _buildEnterpriseTheme(Brightness.light);
final ThemeData enterpriseDarkTheme = _buildEnterpriseTheme(Brightness.dark);

ThemeData _buildEnterpriseTheme(Brightness brightness) {
  final bool isDark = (brightness == Brightness.dark);

  final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: primarySeedColor,
    brightness: brightness,
  );

  final TextTheme baseText = isDark
      ? Typography.whiteMountainView
      : Typography.blackMountainView;

  final TextTheme textTheme = baseText.copyWith(
    displayLarge: baseText.displayLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w600),
    displayMedium: baseText.displayMedium?.copyWith(fontSize: 22, fontWeight: FontWeight.w600),
    headlineSmall: baseText.headlineSmall?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
    titleLarge: baseText.titleLarge?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
    bodyLarge: baseText.bodyLarge?.copyWith(fontSize: 14),
    bodyMedium: baseText.bodyMedium?.copyWith(fontSize: 13),
    labelLarge: baseText.labelLarge?.copyWith(fontSize: 12, fontWeight: FontWeight.w600),
    labelSmall: baseText.labelSmall?.copyWith(fontSize: 11),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: textTheme,
    scaffoldBackgroundColor: colorScheme.background,
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 1,
      titleTextStyle: textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: textTheme.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: textTheme.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        textStyle: textTheme.labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.surfaceVariant,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: colorScheme.primary),
      ),
      hintStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
      labelStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: colorScheme.surface,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant,
    ),
    listTileTheme: ListTileThemeData(
      iconColor: colorScheme.onSurface,
      textColor: colorScheme.onSurface,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: colorScheme.surface,
      contentTextStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
      behavior: SnackBarBehavior.floating,
    ),
  );
}