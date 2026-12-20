import 'package:flutter/widgets.dart';

import '../../../../core/constants/app_colors.dart';

class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        shape: .circle,
        color: AppColorsDark().kSurface,
      ),
    );
  }
}
