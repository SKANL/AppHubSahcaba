import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sahcaba/core/constants/app_constants.dart';
import 'package:sahcaba/core/theme/theme_extensions.dart';
import 'package:sahcaba/features/namer_app/presentation/views/favorites_view.dart';
import 'package:sahcaba/features/namer_app/presentation/views/generator_view.dart';

class NamerHomeView extends StatefulWidget {
  const NamerHomeView({super.key});

  @override
  State<NamerHomeView> createState() => _NamerHomeViewState();
}

class _NamerHomeViewState extends State<NamerHomeView> {
  int _selectedIndex = 0;

  // Lista de páginas
  static final List<Widget> _pages = [
    const GeneratorView(),
    const FavoritesView(),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Namer App'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go(AppConstants.hubRoute),
            ),
            backgroundColor: context.colors.inversePrimary,
          ),
          body: Row(
            children: [
              SafeArea(
                child: NavigationRail(
                  extended:
                      constraints.maxWidth >= AppConstants.mobileBreakpoint,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('Generator'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.favorite),
                      label: Text('Favorites'),
                    ),
                  ],
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (value) {
                    setState(() {
                      _selectedIndex = value;
                    });
                  },
                ),
              ),
              Expanded(
                child: Container(
                  color: context.colors.primaryContainer,
                  child: _pages[_selectedIndex],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
