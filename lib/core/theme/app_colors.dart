import 'package:flutter/material.dart';

/// Clase que centraliza todos los colores de la aplicación
/// Basada en Material Design 3 Color System
class AppColors {
  AppColors._(); // Constructor privado para evitar instanciación

  // ===========================================================================
  // COLORES SEMILLA (SEED COLORS)
  // ===========================================================================

  /// Color principal de la marca/app
  static const Color primarySeed = Color(0xFF1976D2); // Azul Material

  /// Color secundario (opcional)
  static const Color secondarySeed = Color(0xFF03DAC6); // Teal

  /// Color terciario (opcional)
  static const Color tertiarySeed = Color(0xFFFF9800); // Orange

  /// Color de error personalizado (opcional)
  static const Color errorSeed = Color(0xFFB00020); // Rojo Material

  // ===========================================================================
  // COLORES PARA FEATURES ESPECÍFICAS
  // ===========================================================================

  /// Colores para las tarjetas de apps en el Hub
  static const List<Color> appCardColors = [
    Color(0xFF1976D2), // Azul
    Color(0xFF388E3C), // Verde
    Color(0xFFE64A19), // Naranja
    Color(0xFF7B1FA2), // Púrpura
    Color(0xFFD32F2F), // Rojo
    Color(0xFF1976D2), // Índigo
    Color(0xFF00796B), // Teal
    Color(0xFFF57C00), // Ámbar
  ];

  // ===========================================================================
  // COLORES PERSONALIZADOS ADICIONALES
  // ===========================================================================

  /// Colores neutros personalizados
  static const Color neutralGrey = Color(0xFF6C757D);
  static const Color lightGrey = Color(0xFFF8F9FA);
  static const Color darkGrey = Color(0xFF343A40);

  /// Colores de estado
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF17A2B8);

  /// Gradientes predefinidos
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
  );

  // ===========================================================================
  // MÉTODOS HELPER
  // ===========================================================================

  /// Obtiene un color de tarjeta basado en el índice
  static Color getAppCardColor(int index) {
    return appCardColors[index % appCardColors.length];
  }

  /// Genera variaciones de un color
  static Color lighten(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness + amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  static Color darken(Color color, [double amount = 0.1]) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0);
    return hsl.withLightness(lightness).toColor();
  }

  /// Obtiene el color de contraste apropiado (blanco o negro)
  static Color getContrastColor(Color backgroundColor) {
    // Calcula la luminancia del color de fondo
    final luminance = backgroundColor.computeLuminance();
    // Si es oscuro, retorna blanco; si es claro, retorna negro
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}
