import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/features/shrine_store/presentation/providers/shrine_provider.dart';
import 'package:sahcaba/features/shrine_store/presentation/widgets/product_card_widget.dart';

/// Vista que muestra el grid de productos
/// Siguiendo el patrón de GeneratorView en namer_app: vista simple que consume provider
class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    final shrineProvider = context.watch<ShrineProvider>();
    final products = shrineProvider.filteredProducts; // Usar productos filtrados

    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive: ajustar número de columnas según ancho
        int crossAxisCount = 2;
        if (constraints.maxWidth > 600) {
          crossAxisCount = 3;
        }
        if (constraints.maxWidth > 900) {
          crossAxisCount = 4;
        }

        return GridView.builder(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            // More vertical space to avoid bottom overflow on small screens
            childAspectRatio: 0.68,
            crossAxisSpacing: AppConstants.smallPadding,
            mainAxisSpacing: AppConstants.smallPadding,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCardWidget(product: product);
          },
        );
      },
    );
  }
}
