import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/features/shrine_store/presentation/providers/shrine_provider.dart';

/// Widget que muestra la barra de opciones desplegable
/// Sigue SRP: maneja UI y acciones simples (como namer_app)
class OptionsBarWidget extends StatelessWidget {
  const OptionsBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final shrineProvider = context.watch<ShrineProvider>();
    
    return AnimatedSize(
      duration: AppConstants.mediumAnimation,
      curve: Curves.easeInOut,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: shrineProvider.showOptionsBar ? 72.0 : 0.0,
        ),
        child: shrineProvider.showOptionsBar
            ? Container(
                width: double.infinity,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.defaultPadding,
                  vertical: AppConstants.smallPadding,
                ),
                child: Row(
                  children: [
                    // Opción 1 - Login
                    TextButton.icon(
                      onPressed: () {
                        context.go(AppConstants.shrineLoginRoute);
                      },
                      icon: const Icon(Icons.login),
                      label: const Text('Login'),
                    ),
                    const SizedBox(width: AppConstants.smallPadding),
                    
                    // Opción 2 - Filtrar por Categoría
                    Expanded(
                      child: _CategorySelector(),
                    ),
                    
                    const SizedBox(width: AppConstants.smallPadding),
                    
                    // Botón para cerrar la barra
                    IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: 'Cerrar opciones',
                      onPressed: () {
                        context.read<ShrineProvider>().hideOptionsBar();
                      },
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}

/// Widget privado que muestra el selector de categorías
/// Siguiendo el patrón de widgets pequeños y específicos
class _CategorySelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final shrineProvider = context.watch<ShrineProvider>();
    final categories = shrineProvider.categories;
    final selectedCategory = shrineProvider.selectedCategory;
    
    return Row(
      children: [
        const Icon(Icons.filter_list, size: 20),
        const SizedBox(width: AppConstants.smallPadding),
        Expanded(
          child: DropdownButton<String>(
            value: selectedCategory,
            hint: const Text('Todas las categorías'),
            isExpanded: true,
            underline: const SizedBox.shrink(),
            items: [
              // Opción para mostrar todas las categorías
              const DropdownMenuItem<String>(
                value: null,
                child: Text('Todas las categorías'),
              ),
              // Categorías dinámicas
              ...categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }),
            ],
            onChanged: (String? newCategory) {
              context.read<ShrineProvider>().setCategory(newCategory);
            },
          ),
        ),
      ],
    );
  }
}
