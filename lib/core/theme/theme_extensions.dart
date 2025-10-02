import 'package:flutter/material.dart';
import 'package:sahcaba/core/theme/app_colors.dart';

/// Extensiones personalizadas para el tema
/// Permite agregar colores y estilos específicos que no están en Material 3

// ===========================================================================
// COLORES PERSONALIZADOS PARA EL TEMA
// ===========================================================================

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.success,
    required this.warning,
    required this.info,
    required this.neutral,
    required this.onSuccess,
    required this.onWarning,
    required this.onInfo,
    required this.onNeutral,
    required this.successContainer,
    required this.warningContainer,
    required this.infoContainer,
    required this.neutralContainer,
  });

  final Color success;
  final Color warning;
  final Color info;
  final Color neutral;
  final Color onSuccess;
  final Color onWarning;
  final Color onInfo;
  final Color onNeutral;
  final Color successContainer;
  final Color warningContainer;
  final Color infoContainer;
  final Color neutralContainer;

  @override
  CustomColors copyWith({
    Color? success,
    Color? warning,
    Color? info,
    Color? neutral,
    Color? onSuccess,
    Color? onWarning,
    Color? onInfo,
    Color? onNeutral,
    Color? successContainer,
    Color? warningContainer,
    Color? infoContainer,
    Color? neutralContainer,
  }) {
    return CustomColors(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      neutral: neutral ?? this.neutral,
      onSuccess: onSuccess ?? this.onSuccess,
      onWarning: onWarning ?? this.onWarning,
      onInfo: onInfo ?? this.onInfo,
      onNeutral: onNeutral ?? this.onNeutral,
      successContainer: successContainer ?? this.successContainer,
      warningContainer: warningContainer ?? this.warningContainer,
      infoContainer: infoContainer ?? this.infoContainer,
      neutralContainer: neutralContainer ?? this.neutralContainer,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) {
      return this;
    }
    return CustomColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      onNeutral: Color.lerp(onNeutral, other.onNeutral, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      neutralContainer: Color.lerp(
        neutralContainer,
        other.neutralContainer,
        t,
      )!,
    );
  }

  // Factory constructors para tema claro y oscuro
  static const CustomColors light = CustomColors(
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    neutral: AppColors.neutralGrey,
    onSuccess: Colors.white,
    onWarning: Colors.black,
    onInfo: Colors.white,
    onNeutral: Colors.white,
    successContainer: Color(0xFFE8F5E8),
    warningContainer: Color(0xFFFFF8E1),
    infoContainer: Color(0xFFE3F2FD),
    neutralContainer: Color(0xFFF5F5F5),
  );

  static const CustomColors dark = CustomColors(
    success: AppColors.success,
    warning: AppColors.warning,
    info: AppColors.info,
    neutral: AppColors.neutralGrey,
    onSuccess: Colors.black,
    onWarning: Colors.black,
    onInfo: Colors.black,
    onNeutral: Colors.black,
    successContainer: Color(0xFF1B5E20),
    warningContainer: Color(0xFFE65100),
    infoContainer: Color(0xFF0D47A1),
    neutralContainer: Color(0xFF424242),
  );
}

// ===========================================================================
// GRADIENTES PERSONALIZADOS
// ===========================================================================

@immutable
class GradientColors extends ThemeExtension<GradientColors> {
  const GradientColors({
    required this.primary,
    required this.secondary,
    required this.success,
    required this.warning,
    required this.error,
  });

  final LinearGradient primary;
  final LinearGradient secondary;
  final LinearGradient success;
  final LinearGradient warning;
  final LinearGradient error;

  @override
  GradientColors copyWith({
    LinearGradient? primary,
    LinearGradient? secondary,
    LinearGradient? success,
    LinearGradient? warning,
    LinearGradient? error,
  }) {
    return GradientColors(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
    );
  }

  @override
  GradientColors lerp(ThemeExtension<GradientColors>? other, double t) {
    if (other is! GradientColors) {
      return this;
    }
    return GradientColors(
      primary: LinearGradient.lerp(primary, other.primary, t)!,
      secondary: LinearGradient.lerp(secondary, other.secondary, t)!,
      success: LinearGradient.lerp(success, other.success, t)!,
      warning: LinearGradient.lerp(warning, other.warning, t)!,
      error: LinearGradient.lerp(error, other.error, t)!,
    );
  }

  static const GradientColors light = GradientColors(
    primary: AppColors.primaryGradient,
    secondary: LinearGradient(colors: [Color(0xFF03DAC6), Color(0xFF00BCD4)]),
    success: AppColors.successGradient,
    warning: LinearGradient(colors: [Color(0xFFFFC107), Color(0xFFFFD54F)]),
    error: LinearGradient(colors: [Color(0xFFB00020), Color(0xFFE57373)]),
  );

  static const GradientColors dark = GradientColors(
    primary: LinearGradient(colors: [Color(0xFF1976D2), Color(0xFF1565C0)]),
    secondary: LinearGradient(colors: [Color(0xFF00695C), Color(0xFF004D40)]),
    success: LinearGradient(colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)]),
    warning: LinearGradient(colors: [Color(0xFFE65100), Color(0xFFBF360C)]),
    error: LinearGradient(colors: [Color(0xFFB00020), Color(0xFF8E0000)]),
  );
}

// ===========================================================================
// EXTENSIONES DE BuildContext
// ===========================================================================

extension ThemeExtensions on BuildContext {
  /// Acceso rápido a CustomColors
  CustomColors get customColors => Theme.of(this).extension<CustomColors>()!;

  /// Acceso rápido a GradientColors
  GradientColors get gradients => Theme.of(this).extension<GradientColors>()!;

  /// Acceso rápido al ColorScheme
  ColorScheme get colors => Theme.of(this).colorScheme;

  /// Acceso rápido al TextTheme
  TextTheme get textStyles => Theme.of(this).textTheme;

  /// Verificar si es tema oscuro
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
