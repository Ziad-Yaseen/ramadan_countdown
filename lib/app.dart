import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'core/router/app_router.dart';
import 'core/styles/app_themes.dart';
import 'features/countdown/cubit/countdown_cubit.dart';
import 'features/settings/cubit/settings_cubit.dart';

class RamadanCountdown extends StatelessWidget {
  const RamadanCountdown({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(
          create: (ctx) => CountdownCubit(ctx.read<SettingsCubit>()),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        darkTheme: AppThemes().dark,
        theme: AppThemes().light,
        themeMode: .dark,
        title: 'Ramadan Countdown',
        routerConfig: AppRouter.router,
        builder: (context, child) =>
            Directionality(textDirection: .rtl, child: child!),
      ),
    );
  }
}
