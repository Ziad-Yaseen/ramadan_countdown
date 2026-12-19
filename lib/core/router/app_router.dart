import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/splash/screens/splash_screen.dart';
import 'route_names.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    routes: [
      _route(RouteNames.splash, const SplashScreen()),
      _route(RouteNames.countdown, const SizedBox()),
      _route(RouteNames.settings, const SizedBox()),
    ],
  );

  static GoRoute _route(String path, Widget screen) => GoRoute(
    path: path,
    name: path,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: screen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
}
