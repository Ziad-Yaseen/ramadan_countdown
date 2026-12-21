import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import 'back_button.dart';

class SettingsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SettingsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      leadingWidth: 24 + 44,
      centerTitle: true,
      title: Text(
        'الإعدادات',
        style: GoogleFonts.reemKufi(color: ConstColors.kGold, fontSize: 21),
      ),
      leading: const Padding(
        padding: EdgeInsetsDirectional.only(start: 22.0),
        child: AppBackButton(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}
