import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/features/namer_app/presentation/providers/namer_provider.dart';
import 'package:sahcaba/features/namer_app/presentation/widgets/big_card_widget.dart';

class GeneratorView extends StatelessWidget {
  const GeneratorView({super.key});

  @override
  Widget build(BuildContext context) {
    final namerProvider = context.watch<NamerProvider>();
    final currentPair = namerProvider.current;
    final isFavorite = namerProvider.isFavorite(currentPair);

    final icon = isFavorite ? Icons.favorite : Icons.favorite_border;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BigCardWidget(pair: currentPair),
          const SizedBox(height: AppConstants.smallPadding),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  namerProvider.toggleFavorite();
                },
                icon: Icon(icon),
                label: const Text('Like'),
              ),
              const SizedBox(width: AppConstants.smallPadding),
              ElevatedButton(
                onPressed: () {
                  namerProvider.getNext();
                },
                child: const Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
