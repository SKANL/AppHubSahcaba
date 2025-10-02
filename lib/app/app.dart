import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahcaba/app/router/app_router.dart';
import 'package:sahcaba/core/theme/app_theme.dart';
import 'package:sahcaba/features/namer_app/presentation/providers/namer_provider.dart';
import 'package:sahcaba/features/shrine_store/presentation/providers/shrine_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NamerProvider()),
        ChangeNotifierProvider(create: (_) => ShrineProvider()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Sahcaba - Flutter Practice Hub',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system, // Respeta la configuración del sistema
        routerConfig: appRouter,
      ),
    );
  }
}
