import 'package:flutter/material.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/app_colors.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';

/// Clase que define los temas de la aplicación
/// Utiliza Material 3 Design System
class AppTheme {
  AppTheme._(); // Constructor privado

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primarySeed,
      brightness: Brightness.light,
      secondary: AppColors.secondarySeed,
      tertiary: AppColors.tertiarySeed,
      error: AppColors.errorSeed,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      extensions: const [CustomColors.light, GradientColors.light],
      
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: AppConstants.appBarElevation,
        scrolledUnderElevation: AppConstants.appBarScrolledElevation,
        backgroundColor: colorScheme.inversePrimary,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: TextStyle(
          fontSize: AppConstants.appBarTitleSize,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: AppConstants.buttonElevation,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.buttonHorizontalPadding,
            vertical: AppConstants.buttonVerticalPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
          ),
        ),
      ),
      
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.buttonHorizontalPadding,
            vertical: AppConstants.buttonVerticalPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
          ),
        ),
      ),
      
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: AppConstants.fabElevation,
        highlightElevation: AppConstants.fabHighlightElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.fabBorderRadius),
        ),
      ),
      
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colorScheme.surface,
        selectedIconTheme: IconThemeData(color: colorScheme.primary),
        unselectedIconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
      ),
      
      textTheme: _buildTextTheme(colorScheme),
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primarySeed,
      brightness: Brightness.dark,
      secondary: AppColors.secondarySeed,
      tertiary: AppColors.tertiarySeed,
      error: AppColors.errorSeed,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      extensions: const [CustomColors.dark, GradientColors.dark],
      
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: AppConstants.appBarElevation,
        scrolledUnderElevation: AppConstants.appBarScrolledElevation,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: TextStyle(
          fontSize: AppConstants.appBarTitleSize,
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: AppConstants.buttonElevationDark,
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.buttonHorizontalPadding,
            vertical: AppConstants.buttonVerticalPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
          ),
        ),
      ),
      
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.buttonHorizontalPadding,
            vertical: AppConstants.buttonVerticalPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.buttonBorderRadius),
          ),
        ),
      ),
      
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: AppConstants.fabElevationDark,
        highlightElevation: AppConstants.fabHighlightElevationDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.fabBorderRadius),
        ),
      ),
      
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: colorScheme.surface,
        selectedIconTheme: IconThemeData(color: colorScheme.primary),
        unselectedIconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
      ),
      
      textTheme: _buildTextTheme(colorScheme),
    );
  }

  static TextTheme _buildTextTheme(ColorScheme colorScheme) {
    return TextTheme(
      headlineLarge: TextStyle(
        fontSize: AppConstants.headlineLargeSize,
        fontWeight: FontWeight.bold,
        color: colorScheme.onSurface,
        height: AppConstants.headlineLineHeight,
      ),
      headlineMedium: TextStyle(
        fontSize: AppConstants.headlineMediumSize,
        fontWeight: FontWeight.bold,
        color: colorScheme.onSurface,
        height: AppConstants.titleLineHeight,
      ),
      headlineSmall: TextStyle(
        fontSize: AppConstants.headlineSmallSize,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
        height: AppConstants.titleLineHeight,
      ),
      titleLarge: TextStyle(
        fontSize: AppConstants.titleLargeSize,
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
        height: AppConstants.titleSecondaryLineHeight,
      ),
      titleMedium: TextStyle(
        fontSize: AppConstants.titleMediumSize,
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurface,
        height: AppConstants.titleSecondaryLineHeight,
      ),
      titleSmall: TextStyle(
        fontSize: AppConstants.titleSmallSize,
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurfaceVariant,
        height: AppConstants.titleSecondaryLineHeight,
      ),
      bodyLarge: TextStyle(
        fontSize: AppConstants.bodyLargeSize,
        fontWeight: FontWeight.normal,
        color: colorScheme.onSurface,
        height: AppConstants.bodyLineHeight,
      ),
      bodyMedium: TextStyle(
        fontSize: AppConstants.bodyMediumSize,
        fontWeight: FontWeight.normal,
        color: colorScheme.onSurface,
        height: AppConstants.bodyLineHeight,
      ),
      bodySmall: TextStyle(
        fontSize: AppConstants.bodySmallSize,
        fontWeight: FontWeight.normal,
        color: colorScheme.onSurfaceVariant,
        height: AppConstants.labelLineHeight,
      ),
      labelLarge: TextStyle(
        fontSize: AppConstants.labelLargeSize,
        fontWeight: FontWeight.w500,
        color: colorScheme.primary,
        height: AppConstants.labelLineHeight,
      ),
      labelMedium: TextStyle(
        fontSize: AppConstants.labelMediumSize,
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurfaceVariant,
        height: AppConstants.labelLineHeight,
      ),
      labelSmall: TextStyle(
        fontSize: AppConstants.labelSmallSize,
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurfaceVariant,
        height: AppConstants.labelLineHeight,
      ),
    );
  }
}