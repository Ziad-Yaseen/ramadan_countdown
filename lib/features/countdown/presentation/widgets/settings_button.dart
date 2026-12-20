import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/route_names.dart';

class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => context.push(RouteNames.settings),
      tooltip: 'الإعدادات',
      iconSize: 22,
      icon: const Icon(AppIcons.settings),
      style: IconButton.styleFrom(
        padding: const EdgeInsets.all(11),
        shape: const CircleBorder(),
        backgroundColor: AppColorsDark().kSurface,
        foregroundColor: AppColorsDark().kTextPrimary,
      ),
    );
  }
}
