import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:sahcaba/features/namer_app/presentation/providers/namer_provider.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final namerProvider = context.watch<NamerProvider>();
    final favorites = namerProvider.favorites;

    if (favorites.isEmpty) {
      return Center(
        child: Text(
          AppConstants.noFavoritesMessage,
          style: context.textStyles.bodyLarge,
        ),
      );
    }

    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Text(
            'You have ${favorites.length} favorite${favorites.length == 1 ? '' : 's'}:',
            style: context.textStyles.titleLarge,
          ),
        ),
        for (var pair in favorites)
          ListTile(
            leading: const Icon(Icons.favorite),
            title: Text(pair.asLowerCase),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                namerProvider.removeFavorite(pair);
              },
            ),
          ),
      ],
    );
  }
}
