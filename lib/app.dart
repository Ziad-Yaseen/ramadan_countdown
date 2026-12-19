import 'package:material_ui/material_ui.dart';

import 'core/router/app_router.dart';

class RamadanCountdown extends StatelessWidget {
  const RamadanCountdown({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Ramadan Countdown',
      theme: ThemeData(primarySwatch: Colors.blue),
      routerConfig: AppRouter.router,
    );
  }
}
