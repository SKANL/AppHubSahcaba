# Arquitectura del Proyecto Sahcaba

## 📁 Estructura de Carpetas

```
lib/
├── main.dart                          # Punto de entrada de la aplicación
├── app/                               # Configuración global de la app
│   ├── app.dart                       # Widget principal con MultiProvider
│   └── router/
│       └── app_router.dart            # Configuración de rutas con go_router
├── core/                              # Funcionalidades core transversales
│   ├── constants/                     # Sistema de constantes centralizadas
│   │   └── app_constants.dart         # 📐 Dimensiones, tipografía, strings, rutas
│   ├── theme/                         # Sistema de temas Material 3
│   │   ├── app_colors.dart            # 🎨 Centro de control de colores
│   │   ├── app_theme.dart             # Configuración completa Material 3
│   │   └── theme_extensions.dart      # Colores personalizados y extensiones
│   └── utils/                         # Utilidades compartidas (futuro)
├── shared/                            # Componentes compartidos entre features
│   └── widgets/                       # Widgets reutilizables
└── features/                          # Módulos de funcionalidades (Feature-First)
    ├── hub/                           # 🏠 Hub central (pantalla principal)
    │   ├── models/
    │   │   └── app_item.dart          # Modelo para items del hub
    │   └── presentation/
    │       ├── views/
    │       │   └── hub_view.dart      # Vista principal del hub
    │       └── widgets/
    │           └── app_card_widget.dart # Tarjeta para cada app
    └── namer_app/                     # 📝 Ejemplo: App generadora de nombres
        └── presentation/
            ├── providers/
            │   └── namer_provider.dart # Estado con Provider pattern
            ├── views/
            │   ├── namer_home_view.dart # Vista principal con navegación
            │   ├── generator_view.dart  # Vista del generador
            │   └── favorites_view.dart  # Vista de favoritos
            └── widgets/
                └── big_card_widget.dart # Widget de tarjeta grande
```

## 🎯 Principios Aplicados

### 1. **Separación por Features (Feature-First)**
Cada app de práctica vive en su propio módulo dentro de `features/`, lo que permite:
- ✅ Desarrollar apps independientemente
- ✅ Facilitar testing unitario
- ✅ Evitar acoplamiento entre features
- ✅ Escalar sin afectar otras partes

### 2. **Principios SOLID**

#### Single Responsibility Principle (SRP)
- Cada carpeta tiene una responsabilidad única
- Providers solo manejan estado
- Widgets solo se encargan de la UI
- Models solo definen estructura de datos

#### Open/Closed Principle (OCP)
- Fácil agregar nuevas apps sin modificar las existentes
- Router centralizado para extensión

#### Liskov Substitution Principle (LSP)
- Widgets intercambiables
- Providers consistentes

#### Interface Segregation Principle (ISP)
- Widgets pequeños y específicos
- No dependencias innecesarias

#### Dependency Inversion Principle (DIP)
- Dependencia de abstracciones (Provider)
- No dependencias directas entre features

### 3. **Clean Architecture (Simplificada)**
Para un principiante, usamos una versión simplificada:
- **Presentation Layer**: Views, Widgets, Providers
- **Models**: Entidades de datos (cuando sea necesario)
- **Core/Shared**: Utilidades transversales

## 🚀 Cómo Agregar una Nueva App de Práctica

### 📋 Resumen de Pasos
1. **Planificar** la app y su funcionalidad
2. **Crear** la estructura de carpetas
3. **Implementar** el Provider para estado
4. **Desarrollar** las vistas y widgets
5. **Configurar** la navegación
6. **Registrar** en el hub principal
7. **Probar** la integración

---

### 🎯 Paso 1: Planificación y Estructura

**Antes de codificar, define:**
- ¿Qué problema resuelve tu app?
- ¿Qué estado necesitará?
- ¿Cuántas pantallas tendrá?
- ¿Qué widgets reutilizará?

**Ejemplo:** Vamos a crear una "Todo App" paso a paso.

```
features/
└── todo_app/                    # 📝 Nueva app de tareas
    ├── models/                  # 📊 Modelos de datos (opcional)
    │   ├── todo_item.dart       # Modelo de tarea individual
    │   └── todo_category.dart   # Modelo de categoría (opcional)
    └── presentation/            # 🎨 Capa de presentación
        ├── providers/           # 🔄 Gestión de estado
        │   └── todo_provider.dart
        ├── views/               # 📱 Pantallas principales
        │   ├── todo_home_view.dart     # Vista principal con navegación
        │   ├── todo_list_view.dart     # Lista de tareas
        │   ├── todo_add_view.dart      # Agregar nueva tarea
        │   └── todo_settings_view.dart # Configuraciones (opcional)
        └── widgets/             # 🧩 Componentes específicos
            ├── todo_item_widget.dart   # Widget para cada tarea
            ├── todo_fab_widget.dart    # FAB personalizado
            └── empty_state_widget.dart # Estado vacío
```

---

### 🏗️ Paso 2: Crear los Modelos (Si necesitas datos estructurados)

```dart
// features/todo_app/models/todo_item.dart
class TodoItem {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? completedAt;
  
  const TodoItem({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.createdAt,
    this.completedAt,
  });
  
  // Método para crear una copia con cambios
  TodoItem copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return TodoItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
```

---

### 🔄 Paso 3: Implementar el Provider

```dart
// features/todo_app/presentation/providers/todo_provider.dart
import 'package:flutter/foundation.dart';
import 'package:sahcaba/features/todo_app/models/todo_item.dart';

class TodoProvider extends ChangeNotifier {
  // Estado privado
  final List<TodoItem> _todos = [];
  int _currentIndex = 0;
  
  // Getters públicos
  List<TodoItem> get todos => List.unmodifiable(_todos);
  List<TodoItem> get completedTodos => _todos.where((todo) => todo.isCompleted).toList();
  List<TodoItem> get pendingTodos => _todos.where((todo) => !todo.isCompleted).toList();
  int get currentIndex => _currentIndex;
  int get totalTodos => _todos.length;
  int get completedCount => completedTodos.length;
  
  // Métodos de negocio
  void addTodo(String title, {String description = ''}) {
    final newTodo = TodoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );
    
    _todos.add(newTodo);
    notifyListeners(); // ¡Importante! Notifica a los widgets
  }
  
  void toggleTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      final todo = _todos[index];
      _todos[index] = todo.copyWith(
        isCompleted: !todo.isCompleted,
        completedAt: !todo.isCompleted ? DateTime.now() : null,
      );
      notifyListeners();
    }
  }
  
  void deleteTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
  
  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
  
  // Métodos de utilidad
  void clearCompleted() {
    _todos.removeWhere((todo) => todo.isCompleted);
    notifyListeners();
  }
}
```

---

### 📱 Paso 4: Crear la Vista Principal

```dart
// features/todo_app/presentation/views/todo_home_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:sahcaba/features/todo_app/presentation/providers/todo_provider.dart';
import 'package:sahcaba/features/todo_app/presentation/views/todo_list_view.dart';
import 'package:sahcaba/features/todo_app/presentation/views/todo_add_view.dart';

class TodoHomeView extends StatelessWidget {
  const TodoHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TodoProvider>(
      builder: (context, todoProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Todo App'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go(AppConstants.hubRoute),
            ),
            actions: [
              // Badge con contador
              Badge(
                label: Text('${todoProvider.pendingTodos.length}'),
                child: IconButton(
                  icon: const Icon(Icons.list),
                  onPressed: () {}, // Acción futura
                ),
              ),
            ],
          ),
          
          body: IndexedStack(
            index: todoProvider.currentIndex,
            children: const [
              TodoListView(), // Vista de lista
              TodoAddView(),  // Vista de agregar
            ],
          ),
          
          bottomNavigationBar: NavigationBar(
            currentIndex: todoProvider.currentIndex,
            onDestinationSelected: todoProvider.setCurrentIndex,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.list),
                label: 'Lista',
              ),
              NavigationDestination(
                icon: Icon(Icons.add),
                label: 'Agregar',
              ),
            ],
          ),
          
          floatingActionButton: todoProvider.currentIndex == 0
              ? FloatingActionButton(
                  onPressed: () => todoProvider.setCurrentIndex(1),
                  child: const Icon(Icons.add),
                )
              : null,
        );
      },
    );
  }
}
```

---

### 🎨 Paso 5: Crear Widgets Específicos

```dart
// features/todo_app/presentation/widgets/todo_item_widget.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:sahcaba/features/todo_app/models/todo_item.dart';
import 'package:sahcaba/features/todo_app/presentation/providers/todo_provider.dart';

class TodoItemWidget extends StatelessWidget {
  final TodoItem todo;
  
  const TodoItemWidget({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.read<TodoProvider>();
    
    return Card(
      elevation: AppConstants.cardElevation,
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: AppConstants.smallPadding,
      ),
      child: ListTile(
        leading: Checkbox(
          value: todo.isCompleted,
          onChanged: (_) => todoProvider.toggleTodo(todo.id),
        ),
        title: Text(
          todo.title,
          style: context.textStyles.titleMedium?.copyWith(
            decoration: todo.isCompleted 
                ? TextDecoration.lineThrough 
                : TextDecoration.none,
            color: todo.isCompleted 
                ? context.colors.onSurfaceVariant 
                : context.colors.onSurface,
          ),
        ),
        subtitle: todo.description.isNotEmpty
            ? Text(
                todo.description,
                style: context.textStyles.bodySmall,
              )
            : null,
        trailing: IconButton(
          icon: Icon(
            Icons.delete,
            color: context.colors.error,
          ),
          onPressed: () => _showDeleteDialog(context, todoProvider),
        ),
      ),
    );
  }
  
  void _showDeleteDialog(BuildContext context, TodoProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar tarea'),
        content: Text('¿Estás seguro de eliminar "${todo.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              provider.deleteTodo(todo.id);
              Navigator.of(context).pop();
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
```

---

### 🔗 Paso 6: Configurar la Navegación

```dart
// app/router/app_router.dart
import 'package:go_router/go_router.dart';
import 'package:sahcaba/features/hub/presentation/views/hub_view.dart';
import 'package:sahcaba/features/namer_app/presentation/views/namer_home_view.dart';
import 'package:sahcaba/features/todo_app/presentation/views/todo_home_view.dart'; // ✅ Nueva importación

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'hub',
      builder: (context, state) => const HubView(),
    ),
    GoRoute(
      path: '/namer-app',
      name: 'namer-app',
      builder: (context, state) => NamerHomeView(),
    ),
    // ✅ Nueva ruta para Todo App
    GoRoute(
      path: '/todo-app',
      name: 'todo-app',
      builder: (context, state) => const TodoHomeView(),
    ),
  ],
);
```

---

### 🔧 Paso 7: Registrar el Provider

```dart
// app/app.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahcaba/app/router/app_router.dart';
import 'package:sahcaba/core/theme/app_theme.dart';
import 'package:sahcaba/features/namer_app/presentation/providers/namer_provider.dart';
import 'package:sahcaba/features/todo_app/presentation/providers/todo_provider.dart'; // ✅ Nueva importación

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NamerProvider()),
        ChangeNotifierProvider(create: (_) => TodoProvider()), // ✅ Nuevo provider
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Sahcaba - Flutter Practice Hub',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: appRouter,
      ),
    );
  }
}
```

---

### 🏠 Paso 8: Agregar al Hub Principal

```dart
// features/hub/presentation/views/hub_view.dart
import 'package:sahcaba/core/theme/app_colors.dart';

class HubView extends StatelessWidget {
  const HubView({super.key});

  static final List<AppItem> availableApps = [
    AppItem(
      id: 'namer-app',
      title: 'Namer App',
      description: 'Generador de palabras aleatorias con favoritos',
      icon: Icons.text_fields,
      color: AppColors.getAppCardColor(0), // Azul
      route: '/namer-app',
    ),
    // ✅ Nueva app agregada al hub
    AppItem(
      id: 'todo-app',
      title: 'Todo App',
      description: 'Gestiona tus tareas pendientes de forma eficiente',
      icon: Icons.checklist,
      color: AppColors.getAppCardColor(1), // Verde automático
      route: '/todo-app',
    ),
    // Próximas apps usarán getAppCardColor(2), getAppCardColor(3), etc.
  ];
  // ... resto del código
}
```

---

### 📍 Paso 9: Agregar Constantes (Opcional)

```dart
// core/constants/app_constants.dart
class AppConstants {
  // ... constantes existentes
  
  // RUTAS
  static const String hubRoute = '/';
  static const String namerAppRoute = '/namer-app';
  static const String todoAppRoute = '/todo-app';     // ✅ Nueva ruta
  
  // Futuras rutas
  // static const String calculatorAppRoute = '/calculator-app';
  // static const String weatherAppRoute = '/weather-app';
}
```

---

### 🧪 Paso 10: Probar la Integración

1. **Ejecuta la app**: `flutter run`
2. **Verifica el hub**: Debe aparecer la nueva tarjeta "Todo App"
3. **Prueba la navegación**: Toca la tarjeta y verifica que navega correctamente
4. **Testa la funcionalidad**: Agrega, completa y elimina tareas
5. **Prueba la navegación de vuelta**: El botón de retroceso debe volver al hub
6. **Verifica el estado**: Los cambios deben persistir mientras la app esté ejecutándose

---

### 🎯 Checklist de Verificación

- [ ] ✅ Estructura de carpetas creada correctamente
- [ ] ✅ Modelos definidos (si es necesario)
- [ ] ✅ Provider implementado con estado completo
- [ ] ✅ Vistas principales creadas
- [ ] ✅ Widgets específicos implementados
- [ ] ✅ Ruta agregada al router
- [ ] ✅ Provider registrado en app.dart
- [ ] ✅ AppItem agregado al hub
- [ ] ✅ Constantes agregadas (si es necesario)
- [ ] ✅ Navegación funcionando correctamente
- [ ] ✅ Estado gestionado correctamente
- [ ] ✅ UI usando el sistema de colores y constantes

---

### 💡 Consejos Adicionales

#### 🎨 **Usa el Sistema de Colores**
```dart
// ❌ No hagas esto
Container(color: Colors.blue)

// ✅ Haz esto
Container(color: context.colors.primary)
Container(color: AppColors.getAppCardColor(index))
```

#### 📐 **Usa las Constantes**
```dart
// ❌ No hagas esto
padding: EdgeInsets.all(16.0)

// ✅ Haz esto  
padding: EdgeInsets.all(AppConstants.defaultPadding)
```

#### 🔄 **Gestión de Estado Eficiente**
```dart
// Para escuchar cambios (rebuild automático)
final provider = context.watch<TodoProvider>();

// Para ejecutar acciones (sin rebuild)
final provider = context.read<TodoProvider>();

// En el provider, siempre notificar cambios
notifyListeners();
```

#### 🚀 **Navegación Moderna**
```dart
// Navegar a una ruta
context.go('/todo-app');

// Navegar con push (mantiene stack)
context.push('/todo-app');

// Volver atrás
context.pop();
```

¡Con estos pasos tendrás una nueva app de práctica completamente integrada en el hub! 🎉

## 📚 Patrones de Uso Comunes

### Navegación con go_router
```dart
// Navegar a una ruta
context.go('/namer-app');

// Navegar con push (stack)
context.push('/namer-app');

// Volver atrás
context.pop();

// Reemplazar ruta actual
context.replace('/hub');
```

### Estado con Provider
```dart
// Escuchar cambios (rebuild automático)
final provider = context.watch<MiProvider>();

// Leer sin escuchar (no rebuild)
final provider = context.read<MiProvider>();

// Dentro del provider, notificar cambios
notifyListeners();
```

### Widgets Reutilizables
Coloca en `shared/widgets/` los componentes que uses en múltiples features:
```dart
// shared/widgets/custom_button.dart
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });
  
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
```

## 🎨 Sistema de Colores Material 3

El proyecto incluye un sistema completo de gestión de colores:

### **Centro de Control (`core/theme/app_colors.dart`)**
```dart
// Cambiar el color de toda la app
static const Color primarySeed = Color(0xFF1976D2);

// Obtener colores para tarjetas
AppColors.getAppCardColor(index)

// Calcular contraste automático
AppColors.getContrastColor(backgroundColor)
```

### **Uso en Widgets**
```dart
// Acceso rápido a colores del tema
context.colors.primary
context.colors.surface
context.textStyles.headlineMedium

// Colores personalizados
context.customColors.success
context.gradients.primary
```

### **Ventajas**
- ✅ **Un archivo** controla todos los colores
- ✅ **Material 3** con tema claro/oscuro automático  
- ✅ **Accesibilidad** garantizada
- ✅ **Extensible** para nuevos colores

Ver `COLOR_SYSTEM_GUIDE.md` para ejemplos detallados.

## 📝 Sistema de Constantes Centralizadas

El proyecto usa un sistema completo de constantes en `core/constants/app_constants.dart`:

```dart
// core/constants/app_constants.dart
class AppConstants {
  // INFORMACIÓN DE LA APP
  static const String appName = 'Sahcaba';
  static const String appTitle = 'Flutter Practice Hub';
  
  // DIMENSIONES Y ESPACIADO
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;
  
  // TIPOGRAFÍA COMPLETA
  static const double appBarTitleSize = 20.0;
  static const double headlineLargeSize = 32.0;
  static const double bodyMediumSize = 14.0;
  // ... más de 20 constantes tipográficas
  
  // LINE HEIGHTS TIPOGRÁFICOS
  static const double headlineLineHeight = 1.2;
  static const double bodyLineHeight = 1.5;
  
  // ELEVACIONES MATERIAL 3
  static const double cardElevation = 4.0;
  static const double buttonElevation = 2.0;
  static const double fabElevation = 6.0;
  
  // ANIMACIONES
  static const Duration shortAnimation = Duration(milliseconds: 150);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  
  // BREAKPOINTS RESPONSIVE
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;
  
  // RUTAS
  static const String hubRoute = '/';
  static const String namerAppRoute = '/namer-app';
}

// CONFIGURACIÓN RESPONSIVE
class GridConfig {
  static int getCrossAxisCount(double width) {
    if (width > AppConstants.desktopBreakpoint) return 4;
    if (width > AppConstants.tabletBreakpoint) return 3;
    return 2;
  }
}
```

### ✅ **100% Sistema Centralizado**
- **Cero valores hardcodeados** en widgets
- **Material 3 compliant** con todas las constantes
- **Responsive automático** con GridConfig
- **Una fuente de verdad** para toda la app

## ✅ Ventajas de esta Arquitectura

1. **Modular**: Cada feature es independiente
2. **Escalable**: Fácil agregar nuevas apps
3. **Mantenible**: Código organizado y fácil de encontrar
4. **Testeable**: Providers y lógica separados de UI
5. **Reutilizable**: Widgets y utilidades compartidas
6. **Navegación Clara**: Router centralizado
7. **Estado Predecible**: Provider para gestión de estado
8. **Responsive**: LayoutBuilder para adaptación a pantallas

## 🚦 Próximos Pasos Recomendados

1. **Agregar tests**: Crear carpeta `test/` por feature
2. **Internacionalización**: Agregar `l10n/` para múltiples idiomas
3. **Servicios**: Crear `core/services/` para APIs, DB, etc.
4. **Repositories**: Agregar capa de datos cuando sea necesario
5. **Dependency Injection**: Usar `get_it` para inyección de dependencias

## 🎓 Recursos de Aprendizaje

- [Flutter Official Docs](https://flutter.dev/docs)
- [go_router Package](https://pub.dev/packages/go_router)
- [Provider Package](https://pub.dev/packages/provider)
- [Clean Architecture Flutter](https://resocoder.com/flutter-clean-architecture-tdd/)
