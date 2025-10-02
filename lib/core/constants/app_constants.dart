/// Constantes globales de la aplicación
class AppConstants {
  AppConstants._(); // Constructor privado

  // ===========================================================================
  // INFORMACIÓN DE LA APP
  // ===========================================================================
  static const String appName = 'Sahcaba';
  static const String appTitle = 'Flutter Practice Hub';
  static const String appDescription = 'Hub de prácticas de Flutter para aprendizaje';

  // ===========================================================================
  // DIMENSIONES Y ESPACIADO
  // ===========================================================================
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;

  static const double defaultBorderRadius = 8.0;
  static const double cardBorderRadius = 12.0;
  static const double buttonBorderRadius = 8.0;
  static const double fabBorderRadius = 16.0;

  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 48.0;

  // ===========================================================================
  // TIPOGRAFÍA
  // ===========================================================================
  static const double appBarTitleSize = 20.0;
  static const double headlineLargeSize = 32.0;
  static const double headlineMediumSize = 28.0;
  static const double headlineSmallSize = 24.0;
  static const double titleLargeSize = 22.0;
  static const double titleMediumSize = 16.0;
  static const double titleSmallSize = 14.0;
  static const double bodyLargeSize = 16.0;
  static const double bodyMediumSize = 14.0;
  static const double bodySmallSize = 12.0;
  static const double labelLargeSize = 14.0;
  static const double labelMediumSize = 12.0;
  static const double labelSmallSize = 11.0;

  // ===========================================================================
  // ANIMACIONES
  // ===========================================================================
  static const Duration shortAnimation = Duration(milliseconds: 150);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // ===========================================================================
  // BREAKPOINTS RESPONSIVE
  // ===========================================================================
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;

  // ===========================================================================
  // GRID CONFIGURATION
  // ===========================================================================
  static const double gridCrossAxisSpacing = 16.0;
  static const double gridMainAxisSpacing = 16.0;
  static const double gridChildAspectRatio = 1.2;

  // ===========================================================================
  // ELEVACIONES
  // ===========================================================================
  static const double cardElevation = 4.0;
  static const double cardElevationHovered = 6.0;
  static const double buttonElevation = 2.0;
  static const double buttonElevationDark = 3.0;
  static const double fabElevation = 6.0;
  static const double fabElevationDark = 8.0;
  static const double fabHighlightElevation = 12.0;
  static const double fabHighlightElevationDark = 16.0;
  static const double appBarElevation = 0.0;
  static const double appBarScrolledElevation = 4.0;

  // ===========================================================================
  // PADDING Y ESPACIADO DE BOTONES
  // ===========================================================================
  static const double buttonHorizontalPadding = 24.0;
  static const double buttonVerticalPadding = 12.0;

  // ===========================================================================
  // LINE HEIGHTS TIPOGRÁFICOS
  // ===========================================================================
  static const double headlineLineHeight = 1.2;
  static const double titleLineHeight = 1.3;
  static const double titleSecondaryLineHeight = 1.4;
  static const double bodyLineHeight = 1.5;
  static const double labelLineHeight = 1.4;

  // ===========================================================================
  // STRINGS DE UI
  // ===========================================================================
  static const String welcomeMessage = '¡Bienvenido!';
  static const String selectAppMessage = 'Selecciona una app para practicar:';
  static const String noFavoritesMessage = 'No favorites yet.';
  static const String backButtonLabel = 'Volver';

  // ===========================================================================
  // RUTAS
  // ===========================================================================
  static const String hubRoute = '/';
  static const String namerAppRoute = '/namer-app';
  static const String shrineStoreRoute = '/shrine-store';
  static const String shrineLoginRoute = '/shrine-store/login';

  // Rutas futuras (ejemplo)
  // static const String todoAppRoute = '/todo-app';
  // static const String calculatorAppRoute = '/calculator-app';
  // static const String weatherAppRoute = '/weather-app';
}

/// Configuración de grids responsive
class GridConfig {
  GridConfig._();

  /// Obtiene el número de columnas basado en el ancho de pantalla
  static int getCrossAxisCount(double width) {
    if (width > AppConstants.desktopBreakpoint) return 4;
    if (width > AppConstants.tabletBreakpoint) return 3;
    if (width > AppConstants.mobileBreakpoint) return 2;
    return 1;
  }

  /// Obtiene el padding basado en el ancho de pantalla
  static double getScreenPadding(double width) {
    if (width > AppConstants.desktopBreakpoint) {
      return AppConstants.extraLargePadding;
    }
    if (width > AppConstants.tabletBreakpoint) return AppConstants.largePadding;
    return AppConstants.defaultPadding;
  }
}
