import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';

/// Vista que muestra el mensaje de login cuando no está autenticado
/// Siguiendo el patrón de vistas simples en namer_app
class LoginPromptView extends StatelessWidget {
  const LoginPromptView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.store,
              size: 80,
              color: context.colors.primary,
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            Text(
              'Shrine Store',
              style: context.textStyles.headlineMedium,
            ),
            const SizedBox(height: AppConstants.smallPadding),
            Text(
              'Inicia sesión para ver los productos',
              style: context.textStyles.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.largePadding),
            ElevatedButton.icon(
              onPressed: () {
                context.go(AppConstants.shrineLoginRoute);
              },
              icon: const Icon(Icons.login),
              label: const Text('Ir a Login'),
            ),
          ],
        ),
      ),
    );
  }
}
