import 'package:go_router/go_router.dart';
import 'package:sahcaba/features/hub/presentation/views/hub_view.dart';
import 'package:sahcaba/features/namer_app/presentation/views/namer_home_view.dart';
import 'package:sahcaba/features/shrine_store/presentation/views/shrine_home_view.dart';
import 'package:sahcaba/features/shrine_store/presentation/views/shrine_login_view.dart';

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
    GoRoute(
      path: '/shrine-store',
      name: 'shrine-store',
      builder:(context, state) => ShrineHomeView(),
    ),
    GoRoute(
      path: '/shrine-store/login',
      name: 'shrine-login',
      builder: (context, state) => const ShrineLoginView(),
    ),

    // Aquí podrás agregar más rutas para tus futuras apps de práctica
    // GoRoute(
    //   path: '/todo-app',
    //   name: 'todo-app',
    //   builder: (context, state) => TodoHomeView(),
    // ),
  ],
);
