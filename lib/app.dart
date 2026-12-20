import 'package:material_ui/material_ui.dart';

import 'core/router/app_router.dart';
import 'core/styles/app_themes.dart';

class RamadanCountdown extends StatelessWidget {
  const RamadanCountdown({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      darkTheme: AppThemes().dark,
      theme: AppThemes().light,
      themeMode: .dark,
      title: 'Ramadan Countdown',
      routerConfig: AppRouter.router,
      builder: (context, child) =>
          Directionality(textDirection: .rtl, child: child!),
    );
  }
}
