import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:sahcaba/features/shrine_store/presentation/providers/shrine_provider.dart';
import 'package:sahcaba/features/shrine_store/presentation/views/login_prompt_view.dart';
import 'package:sahcaba/features/shrine_store/presentation/views/products_view.dart';
import 'package:sahcaba/features/shrine_store/presentation/widgets/options_bar_widget.dart';

/// Vista principal de Shrine Store
/// Siguiendo el patrón de NamerHomeView: StatefulWidget con navegación interna
class ShrineHomeView extends StatefulWidget {
  const ShrineHomeView({super.key});

  @override
  State<ShrineHomeView> createState() => _ShrineHomeViewState();
}

class _ShrineHomeViewState extends State<ShrineHomeView> {
  @override
  Widget build(BuildContext context) {
    final shrineProvider = context.watch<ShrineProvider>();
    
    // Seleccionar la vista apropiada según el estado de autenticación
    final currentView = shrineProvider.isAuthenticated 
        ? const ProductsView() 
        : const LoginPromptView();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.colors.inversePrimary,
        title: const Text('Shrine Store'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppConstants.hubRoute),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.read<ShrineProvider>().onSearchPressed(),
            tooltip: 'Search',
          ),
          IconButton(
            icon: Icon(
              shrineProvider.showOptionsBar
                  ? Icons.expand_less
                  : Icons.expand_more,
            ),
            onPressed: () =>
                context.read<ShrineProvider>().toggleOptionsBar(),
            tooltip: shrineProvider.showOptionsBar
                ? 'Hide Options'
                : 'Show Options',
          ),
        ],
      ),
      body: Column(
        children: [
          const OptionsBarWidget(),
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (shrineProvider.showOptionsBar) {
                  context.read<ShrineProvider>().hideOptionsBar();
                }
              },
              child: currentView,
            ),
          ),
        ],
      ),
    );
  }
}
