import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/app_colors.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:sahcaba/features/hub/models/app_item.dart';
import 'package:sahcaba/features/hub/presentation/widgets/app_card_widget.dart';

class HubView extends StatelessWidget {
  const HubView({super.key});

  // Lista de apps disponibles - aquí agregarás tus futuras prácticas
  static final List<AppItem> availableApps = [
    AppItem(
      id: 'namer-app',
      title: 'Namer App',
      description: 'Generador de palabras aleatorias con favoritos',
      icon: Icons.text_fields,
      color: AppColors.getAppCardColor(0),
      route: '/namer-app',
    ),
    AppItem(
      id: 'shrine-store',
      title: 'Shrine Store',
      description: 'Tienda de moda',
      icon: Icons.store,
      color: AppColors.getAppCardColor(1),
      route: '/shrine-store',
    ),

    // Aquí puedes agregar más apps en el futuro usando AppColors.getAppCardColor(index)
    // AppItem(
    //   id: 'todo-app',
    //   title: 'Todo App',
    //   description: 'Lista de tareas pendientes',
    //   icon: Icons.checklist,
    //   color: AppColors.getAppCardColor(1),
    //   route: '/todo-app',
    // ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        centerTitle: true,
        backgroundColor: context.colors.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppConstants.welcomeMessage,
              style: context.textStyles.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppConstants.smallPadding),
            Text(
              AppConstants.selectAppMessage,
              style: context.textStyles.bodyLarge?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppConstants.largePadding),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _getCrossAxisCount(context),
                  crossAxisSpacing: AppConstants.gridCrossAxisSpacing,
                  mainAxisSpacing: AppConstants.gridMainAxisSpacing,
                  childAspectRatio: AppConstants.gridChildAspectRatio,
                ),
                itemCount: availableApps.length,
                itemBuilder: (context, index) {
                  final app = availableApps[index];
                  return AppCardWidget(
                    appItem: app,
                    onTap: () => context.go(app.route),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return GridConfig.getCrossAxisCount(width);
  }
}
