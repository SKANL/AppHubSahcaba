# 🎨 Sistema de Colores Material 3 - Guía Práctica

## ✅ **Respuesta a tu pregunta**: ¡SÍ, es posible y MUY recomendado!

He implementado un sistema completo de gestión de colores centralizado y basado en Material 3. Aquí te explico cómo funciona:

## 📁 Archivos del Sistema de Colores

### 1. **`core/theme/app_colors.dart`** - Centro de Control de Colores
```dart
class AppColors {
  AppColors._(); // Constructor privado
  
  // 🎨 COLOR PRINCIPAL (SEED COLOR) - Controla toda la app
  static const Color primarySeed = Color(0xFF1976D2); // Azul Material
  
  // Colores secundarios del sistema Material 3
  static const Color secondarySeed = Color(0xFF03DAC6); // Teal
  static const Color tertiarySeed = Color(0xFF9C27B0);  // Púrpura
  static const Color errorSeed = Color(0xFFB00020);     // Rojo
  
  // 🎭 Paleta rotativa para apps del hub (8 colores)
  static const List<Color> appCardColors = [
    Color(0xFF1976D2), // Azul - índice 0
    Color(0xFF388E3C), // Verde - índice 1  
    Color(0xFFE64A19), // Naranja - índice 2
    Color(0xFF7B1FA2), // Púrpura - índice 3
    Color(0xFFD32F2F), // Rojo - índice 4
    Color(0xFF00796B), // Teal - índice 5
    Color(0xFFF57C00), // Ámbar - índice 6
    Color(0xFF5D4037), // Marrón - índice 7
  ];
  
  // 🤖 Métodos inteligentes
  static Color getAppCardColor(int index) {
    return appCardColors[index % appCardColors.length];
  }
  
  static Color getContrastColor(Color backgroundColor) {
    return backgroundColor.computeLuminance() > 0.5 
        ? Colors.black87 
        : Colors.white;
  }
}
```

### 2. **`core/theme/app_theme.dart`** - Configuración Material 3
```dart
class AppTheme {
  AppTheme._(); // Constructor privado

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primarySeed,     // 🌱 Genera toda la paleta
      brightness: Brightness.light,
      secondary: AppColors.secondarySeed,
      tertiary: AppColors.tertiarySeed,
      error: AppColors.errorSeed,
    );

    return ThemeData(
      useMaterial3: true,                    // ✅ Material 3 habilitado
      colorScheme: colorScheme,
      extensions: const [CustomColors.light, GradientColors.light],
      
      // Configuración usando AppConstants (100% centralizado)
      appBarTheme: AppBarTheme(
        elevation: AppConstants.appBarElevation,
        backgroundColor: colorScheme.inversePrimary,
        titleTextStyle: TextStyle(
          fontSize: AppConstants.appBarTitleSize,
          fontWeight: FontWeight.w600,
        ),
      ),
      // ... más configuración
    );
  }

  static ThemeData get darkTheme {
    // Versión oscura con los mismos seed colors
  }
}
```

### 3. **`core/theme/theme_extensions.dart`** - Colores Personalizados
```dart
// Extensiones para acceso rápido a colores
extension ThemeExtensions on BuildContext {
  CustomColors get customColors => Theme.of(this).extension<CustomColors>()!;
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
  GradientColors get gradients => Theme.of(this).extension<GradientColors>()!;
  
  // Utilidades adicionales
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}

// Colores personalizados (success, warning, info, etc.)
class CustomColors extends ThemeExtension<CustomColors> {
  final Color success;
  final Color warning;
  final Color info;
  final Color neutral;
  // ... implementación completa
}

// Gradientes predefinidos
class GradientColors extends ThemeExtension<GradientColors> {
  final LinearGradient primary;
  final LinearGradient secondary;
  final LinearGradient success;
  // ... implementación completa
}
```

## 🚀 Cómo Usar el Sistema

### **Método 1: Cambiar el Color Principal de toda la App**
```dart
// En app_colors.dart - SOLO cambias UNA línea
static const Color primarySeed = Color(0xFFE91E63); // Rosa
// Y automáticamente toda la app se adapta!
```

### **Método 2: Usar Colores en Widgets**
```dart
// Antes (❌ MAL)
Container(color: Colors.blue)

// Ahora (✅ BIEN)
Container(color: context.colors.primary)          // Color del tema
Container(color: AppColors.primarySeed)           // Color específico
Container(color: context.customColors.success)    // Color personalizado
```

### **Método 3: Agregar Nuevos Colores**
```dart
// En app_colors.dart
static const Color myNewColor = Color(0xFF123456);

// En theme_extensions.dart
class CustomColors extends ThemeExtension<CustomColors> {
  final Color myNewColor;
  // ... resto del código
}
```

## 🎯 Ejemplos Prácticos Detallados

### **🎨 Cambiar el Color de toda la App (1 línea)**
```dart
// En lib/core/theme/app_colors.dart - Línea 6
static const Color primarySeed = Color(0xFFE91E63); // Rosa vibrante

// ¡Y automáticamente toda la app cambia!
// - AppBar se vuelve rosa
// - Botones usan tonos de rosa
// - FABs, checks, switches, todo se adapta
// - El tema oscuro también se ajusta automáticamente
```

### **🎭 Agregar una Nueva App al Hub**
```dart
// En features/hub/presentation/views/hub_view.dart
static final List<AppItem> availableApps = [
  AppItem(
    id: 'namer-app',
    title: 'Namer App',
    description: 'Generador de palabras aleatorias',
    icon: Icons.text_fields,
    color: AppColors.getAppCardColor(0), // 🔵 Azul automático
    route: '/namer-app',
  ),
  AppItem(
    id: 'todo-app',
    title: 'Todo App',
    description: 'Gestiona tus tareas pendientes',
    icon: Icons.checklist,
    color: AppColors.getAppCardColor(1), // 🟫 Verde automático
    route: '/todo-app',
  ),
  AppItem(
    id: 'calculator-app',
    title: 'Calculator',
    description: 'Calculadora con historial',
    icon: Icons.calculate,
    color: AppColors.getAppCardColor(2), // 🟠 Naranja automático
    route: '/calculator-app',
  ),
  // Más apps usarán automáticamente los siguientes colores
];
```

### **🏠 Usar Colores en Widgets**
```dart
// ❌ ANTES (Malo - hardcodeado)
Container(
  color: Colors.blue,
  child: Text(
    'Mi texto',
    style: TextStyle(color: Colors.white),
  ),
)

// ✅ AHORA (Bueno - sistema centralizado)
Container(
  color: context.colors.primary,              // Color del tema
  child: Text(
    'Mi texto',
    style: context.textStyles.titleMedium?.copyWith(
      color: context.colors.onPrimary,         // Contraste automático
    ),
  ),
)

// ✨ Aún mejor - usando colores personalizados
Container(
  decoration: BoxDecoration(
    gradient: context.gradients.primary,      // Gradiente predefinido
    borderRadius: BorderRadius.circular(
      AppConstants.cardBorderRadius,          // Constante centralizada
    ),
  ),
  padding: const EdgeInsets.all(
    AppConstants.defaultPadding,              // Espaciado centralizado
  ),
  child: Text(
    'Mi texto con gradiente',
    style: context.textStyles.titleLarge?.copyWith(
      color: context.customColors.onPrimary,  // Color personalizado
    ),
  ),
)
```

### **📱 Estados de UI con Colores Semánticos**
```dart
// Botón de éxito
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: context.customColors.success,
    foregroundColor: context.customColors.onSuccess,
    elevation: AppConstants.buttonElevation,
  ),
  onPressed: () => _saveData(),
  child: const Text('Guardar'),
)

// Alerta de advertencia
Card(
  elevation: AppConstants.cardElevation,
  color: context.customColors.warningContainer,
  child: Padding(
    padding: const EdgeInsets.all(AppConstants.defaultPadding),
    child: Row(
      children: [
        Icon(
          Icons.warning,
          color: context.customColors.warning,
          size: AppConstants.iconSizeMedium,
        ),
        const SizedBox(width: AppConstants.smallPadding),
        Expanded(
          child: Text(
            'Esta acción no se puede deshacer',
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.customColors.onWarningContainer,
            ),
          ),
        ),
      ],
    ),
  ),
)

// Botón de error
FilledButton.icon(
  style: FilledButton.styleFrom(
    backgroundColor: context.colors.error,
    foregroundColor: context.colors.onError,
  ),
  onPressed: () => _deleteItem(),
  icon: const Icon(Icons.delete),
  label: const Text('Eliminar'),
)
```

### **🌌 Responsive con Colores**
```dart
class ResponsiveCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  
  const ResponsiveCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > AppConstants.desktopBreakpoint;
    
    return Card(
      elevation: isDesktop 
          ? AppConstants.cardElevationHovered 
          : AppConstants.cardElevation,
      color: isDesktop
          ? context.colors.surfaceVariant      // Color diferente en desktop
          : context.colors.surface,            // Color normal en móvil
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        child: Padding(
          padding: EdgeInsets.all(
            GridConfig.getScreenPadding(screenWidth), // Padding responsive
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: isDesktop
                    ? context.textStyles.titleLarge     // Texto más grande en desktop
                    : context.textStyles.titleMedium,   // Texto normal en móvil
              ),
              SizedBox(height: AppConstants.smallPadding),
              Text(
                subtitle,
                style: context.textStyles.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### **🎭 Temas Estacionales/Temáticos**
```dart
// 🎄 Tema de Navidad
static const Color primarySeed = Color(0xFFD32F2F); // Rojo navideño

// ☀️ Tema de Verano  
static const Color primarySeed = Color(0xFF00BCD4); // Azul tropical

// 🎃 Tema de Halloween
static const Color primarySeed = Color(0xFFFF9800); // Naranja calabaza

// 🌸 Tema de Primavera
static const Color primarySeed = Color(0xFF9C27B0); // Rosa floral

// 🌙 Tema Nocturno
static const Color primarySeed = Color(0xFF3F51B5); // Azul medianoche
```

### **🕰️ Animaciones con Colores**
```dart
class AnimatedColorButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  
  const AnimatedColorButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  State<AnimatedColorButton> createState() => _AnimatedColorButtonState();
}

class _AnimatedColorButtonState extends State<AnimatedColorButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.mediumAnimation, // Duración centralizada
      vsync: this,
    );
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _colorAnimation = ColorTween(
      begin: context.colors.primary,
      end: context.customColors.success,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: _colorAnimation.value,
            foregroundColor: context.colors.onPrimary,
            elevation: AppConstants.buttonElevation,
          ),
          onPressed: () {
            _controller.forward().then((_) {
              _controller.reverse();
            });
            widget.onPressed();
          },
          child: Text(widget.text),
        );
      },
    );
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

## 🔥 Ventajas del Sistema

### ✅ **Centralizado**
- Un solo archivo para cambiar colores globales
- Consistencia automática en toda la app

### ✅ **Material 3 Nativo**
- Usa el sistema de colores oficial de Google
- Soporte automático para tema claro/oscuro
- Accesibilidad garantizada

### ✅ **Extensible**
- Fácil agregar nuevos colores
- Sistema de gradientes incluido
- Colores de estado (success, warning, error)

### ✅ **Inteligente**
- Cálculo automático de colores de contraste
- Variaciones de luminosidad automáticas
- Rotación de colores para tarjetas

## � Uso Avanzado del Sistema

### **🎨 Crear Paletas Personalizadas por Feature**
```dart
// En features/mi_app/theme/mi_app_colors.dart
class MiAppColors {
  static final ColorScheme lightScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF6200EE), // Púrpura personalizado
    brightness: Brightness.light,
  );
  
  static final ColorScheme darkScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF6200EE),
    brightness: Brightness.dark,
  );
  
  // Colores específicos de esta feature
  static const Color accentColor = Color(0xFF03DAC6);
  static const Color warningColor = Color(0xFFFFB74D);
}

// Usar en widgets de la feature
Container(
  color: MiAppColors.lightScheme.primary,
  child: Text(
    'Texto con color específico',
    style: TextStyle(color: MiAppColors.lightScheme.onPrimary),
  ),
)
```

### **🌌 Sistema de Colores Condicionales**
```dart
class ConditionalColors {
  static Color getStatusColor(BuildContext context, String status) {
    switch (status.toLowerCase()) {
      case 'success':
      case 'completed':
      case 'active':
        return context.customColors.success;
      case 'warning':
      case 'pending':
      case 'paused':
        return context.customColors.warning;
      case 'error':
      case 'failed':
      case 'inactive':
        return context.colors.error;
      case 'info':
      case 'processing':
        return context.customColors.info;
      default:
        return context.colors.outline;
    }
  }
  
  static Color getPriorityColor(BuildContext context, int priority) {
    if (priority >= 8) return context.colors.error;        // Crítica
    if (priority >= 6) return context.customColors.warning; // Alta
    if (priority >= 4) return context.customColors.info;    // Media
    return context.colors.outline;                          // Baja
  }
}

// Uso en widgets
class StatusChip extends StatelessWidget {
  final String status;
  final String label;
  
  const StatusChip({super.key, required this.status, required this.label});

  @override
  Widget build(BuildContext context) {
    final statusColor = ConditionalColors.getStatusColor(context, status);
    
    return Chip(
      backgroundColor: statusColor.withValues(alpha: 0.1),
      side: BorderSide(color: statusColor),
      label: Text(
        label,
        style: context.textStyles.labelSmall?.copyWith(
          color: statusColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
```

### **🎭 Generador Automático de Variaciones de Color**
```dart
class ColorVariations {
  /// Genera variaciones de un color base
  static Map<String, Color> generateVariations(Color baseColor) {
    final hsl = HSLColor.fromColor(baseColor);
    
    return {
      'lightest': hsl.withLightness((hsl.lightness + 0.3).clamp(0.0, 1.0)).toColor(),
      'lighter': hsl.withLightness((hsl.lightness + 0.15).clamp(0.0, 1.0)).toColor(),
      'base': baseColor,
      'darker': hsl.withLightness((hsl.lightness - 0.15).clamp(0.0, 1.0)).toColor(),
      'darkest': hsl.withLightness((hsl.lightness - 0.3).clamp(0.0, 1.0)).toColor(),
      'muted': hsl.withSaturation((hsl.saturation - 0.3).clamp(0.0, 1.0)).toColor(),
      'vibrant': hsl.withSaturation((hsl.saturation + 0.2).clamp(0.0, 1.0)).toColor(),
    };
  }
  
  /// Obtiene el color de contraste perfecto
  static Color getOptimalContrast(Color backgroundColor) {
    final luminance = backgroundColor.computeLuminance();
    
    // Si es muy claro, usar negro con transparencia
    if (luminance > 0.7) {
      return Colors.black87;
    }
    // Si es muy oscuro, usar blanco
    else if (luminance < 0.2) {
      return Colors.white;
    }
    // En tonos medios, calcular el contraste óptimo
    else {
      return luminance > 0.5 ? Colors.black54 : Colors.white70;
    }
  }
}

// Uso práctico
class GradientCard extends StatelessWidget {
  final String title;
  final Color baseColor;
  
  const GradientCard({super.key, required this.title, required this.baseColor});

  @override
  Widget build(BuildContext context) {
    final variations = ColorVariations.generateVariations(baseColor);
    
    return Card(
      elevation: AppConstants.cardElevation,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              variations['lighter']!,
              variations['base']!,
              variations['darker']!,
            ],
          ),
          borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        ),
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Text(
          title,
          style: context.textStyles.titleLarge?.copyWith(
            color: ColorVariations.getOptimalContrast(baseColor),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
```

### **🌈 Gradientes Dinámicos Avanzados**
```dart
class DynamicGradients {
  /// Crea gradientes basados en el tiempo del día
  static LinearGradient getTimeBasedGradient(BuildContext context) {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 12) {
      // Mañana - tonos cálidos
      return LinearGradient(
        colors: [
          context.colors.primary.withValues(alpha: 0.8),
          const Color(0xFFFFE082), // Amarillo suave
          const Color(0xFFFFAB91), // Naranja suave
        ],
      );
    } else if (hour >= 12 && hour < 18) {
      // Tarde - tonos vibrantes
      return LinearGradient(
        colors: [
          context.colors.primary,
          context.colors.secondary,
          context.colors.tertiary,
        ],
      );
    } else {
      // Noche - tonos fríos
      return LinearGradient(
        colors: [
          context.colors.primary.withValues(alpha: 0.7),
          const Color(0xFF5C6BC0), // Azul frío
          const Color(0xFF7986CB), // Violeta suave
        ],
      );
    }
  }
  
  /// Gradiente basado en el progreso
  static LinearGradient getProgressGradient(double progress, BuildContext context) {
    final startColor = progress < 0.3 
        ? context.colors.error 
        : progress < 0.7 
            ? context.customColors.warning 
            : context.customColors.success;
            
    final endColor = startColor.withValues(alpha: 0.3);
    
    return LinearGradient(
      stops: [0.0, progress, 1.0],
      colors: [
        startColor,
        startColor.withValues(alpha: 0.8),
        endColor,
      ],
    );
  }
}
```

## �🛠️ Casos de Uso Comunes

### **Cambiar tema estacional**
```dart
// Navidad
static const Color primarySeed = Color(0xFFD32F2F); // Rojo

// Verano  
static const Color primarySeed = Color(0xFF00BCD4); // Cian

// Halloween
static const Color primarySeed = Color(0xFFFF9800); // Naranja
```

### **Colores por categoría de app**
```dart
// Juegos
static const Color gamesSeed = Color(0xFF4CAF50);    // Verde

// Productividad
static const Color productivitySeed = Color(0xFF2196F3); // Azul

// Creatividad
static const Color creativeSeed = Color(0xFF9C27B0);     // Púrpura
```

### **Estados de UI**
```dart
// Botón de éxito
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: context.customColors.success,
    foregroundColor: context.customColors.onSuccess,
  ),
  child: Text('Guardar'),
)

// Alerta de warning
Container(
  color: context.customColors.warningContainer,
  child: Text(
    'Advertencia',
    style: TextStyle(color: context.customColors.onWarning),
  ),
)
```

## 🎨 Paleta de Colores Incluida

| Color | Hex | Uso |
|-------|-----|-----|
| Azul | `#1976D2` | Principal (default) |
| Verde | `#388E3C` | Éxito, natural |
| Naranja | `#E64A19` | Advertencia, energía |
| Púrpura | `#7B1FA2` | Creatividad, premium |
| Rojo | `#D32F2F` | Error, urgencia |
| Teal | `#00796B` | Calma, profesional |
| Ámbar | `#F57C00` | Atención, calidez |

## 📱 Testing del Sistema

Para probar los colores:

1. **Ejecuta la app**: `flutter run`
2. **Cambia el primarySeed** en `app_colors.dart`
3. **Hot reload** (`r` en terminal)
4. **Ve los cambios instantáneos** 🎉

## 🔧 Integración con Nuevas Apps de Práctica

### **Paso 1: Usar el Sistema de Colores**
```dart
// En tu nueva app, SIEMPRE usa el sistema centralizado
AppItem(
  id: 'mi-nueva-app',
  title: 'Mi Nueva App',
  description: 'Descripción increíble',
  icon: Icons.star,
  color: AppColors.getAppCardColor(2), // Color automático (naranja)
  route: '/mi-nueva-app',
),
```

### **Paso 2: Aplicar en Widgets**
```dart
// En tus widgets de la nueva app
Container(
  decoration: BoxDecoration(
    color: context.colors.surface,
    borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
    boxShadow: [
      BoxShadow(
        color: context.colors.shadow.withValues(alpha: 0.1),
        blurRadius: AppConstants.cardElevation,
        offset: const Offset(0, 2),
      ),
    ],
  ),
  padding: const EdgeInsets.all(AppConstants.defaultPadding),
  child: Text(
    'Mi contenido',
    style: context.textStyles.bodyMedium?.copyWith(
      color: context.colors.onSurface,
    ),
  ),
)
```

### **Paso 3: Estados Específicos**
```dart
// Para estados específicos de tu app
class MiAppWidget extends StatelessWidget {
  final bool isActive;
  final String status;
  
  @override
  Widget build(BuildContext context) {
    final color = isActive 
        ? context.customColors.success 
        : context.colors.outline;
        
    return Card(
      elevation: AppConstants.cardElevation,
      color: context.colors.surface,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(
            isActive ? Icons.check : Icons.pause,
            color: context.colors.surface,
          ),
        ),
        title: Text(
          'Estado: $status',
          style: context.textStyles.titleMedium?.copyWith(
            color: context.colors.onSurface,
          ),
        ),
        trailing: StatusChip(status: status, label: status.toUpperCase()),
      ),
    );
  }
}
```

## 💡 Tips y Mejores Prácticas

### ✅ **DOs (Haz esto)**
```dart
// ✅ Usa el sistema de colores
color: context.colors.primary

// ✅ Usa constantes para dimensiones
padding: EdgeInsets.all(AppConstants.defaultPadding)

// ✅ Aprovecha las extensiones
style: context.textStyles.titleMedium

// ✅ Usa colores semánticos
backgroundColor: context.customColors.success
```

### ❌ **DON'Ts (No hagas esto)**
```dart
// ❌ No hardcodees colores
color: Colors.blue

// ❌ No hardcodees dimensiones
padding: EdgeInsets.all(16.0)

// ❌ No uses valores mágicos
fontSize: 18.0

// ❌ No ignores el contraste
color: Colors.yellow // en fondo blanco
```

### 🎯 **Patrón Recomendado para Nuevas Apps**
```dart
// 1. Define el modelo (si necesitas)
class MiModel {
  final String id;
  final String name;
  final bool isActive;
  // ...
}

// 2. Crea el Provider con estado
class MiProvider extends ChangeNotifier {
  // Estado usando el sistema de colores
  Color get currentAccentColor => AppColors.getAppCardColor(_selectedIndex);
  // ...
}

// 3. Implementa widgets usando el sistema
class MiWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppConstants.cardElevation,
      color: context.colors.surface,
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          children: [
            Text(
              'Título',
              style: context.textStyles.titleLarge?.copyWith(
                color: context.colors.primary,
              ),
            ),
            const SizedBox(height: AppConstants.smallPadding),
            Text(
              'Contenido',
              style: context.textStyles.bodyMedium?.copyWith(
                color: context.colors.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 4. Agrega al router y hub
// (Ver ARCHITECTURE.md para pasos detallados)
```

## 🌓 Soporte Tema Oscuro

El sistema automáticamente genera variaciones para tema oscuro:
- Colores más sutiles
- Mejor contraste
- Adaptación a preferencias del sistema

**¡Todo es automático!** Solo usa `context.colors.primary` y el sistema se encarga del resto.

## 🎊 Resultado Final

¡Tu app ahora tiene un sistema de colores profesional, escalable y fácil de mantener! 

### ✨ **Beneficios Conseguidos:**
- 🎨 **Coherencia visual** en toda la app
- 🚀 **Cambios globales** con una sola línea
- 🌙 **Soporte automático** para tema oscuro
- ♿ **Accesibilidad garantizada** con Material 3
- 🧩 **Escalabilidad infinita** para nuevas apps
- 🎯 **Desarrollo más rápido** con sistema centralizado

### 🔄 **Flujo de Trabajo Optimizado:**
1. Crear nueva app → Usar `AppColors.getAppCardColor(index)`
2. Necesitar nuevo color → Agregarlo al sistema una vez
3. Cambiar tema → Modificar `primarySeed` y listo
4. Modo oscuro → Funciona automáticamente
5. Accesibilidad → Material 3 lo garantiza

¡Ahora puedes crear apps de práctica increíbles con un sistema de colores profesional! 🚀