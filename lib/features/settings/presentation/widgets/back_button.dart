import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => context.pop(),
      tooltip: 'رجوع',
      iconSize: 22,
      icon: const Icon(AppIcons.back),
      style: IconButton.styleFrom(
        padding: const EdgeInsets.all(11),
        shape: const CircleBorder(),
        backgroundColor: AppColorsDark().kSurface,
        foregroundColor: AppColorsDark().kTextPrimary,
      ),
    );
  }
}
