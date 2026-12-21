import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/countdown/presentation/screens/countdown_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/splash/screens/splash_screen.dart';
import 'route_names.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    routes: [
      _route(RouteNames.splash, const SplashScreen()),
      _route(RouteNames.countdown, const CountdownScreen()),
      _route(RouteNames.settings, const SettingsScreen()),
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
