import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/components/logo_crescent.dart';
import '../../../../core/constants/app_colors.dart';
import 'settings_button.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      scrolledUnderElevation: 0,
      actionsPadding: const EdgeInsetsDirectional.only(end: 24),
      backgroundColor: Colors.transparent,
      leadingWidth: 24 + 44,
      centerTitle: false,
      titleSpacing: 24,
      title: Row(
        mainAxisSize: .min,
        children: [
          const LogoCrescent(),
          const Gap(8),
          Text(
            'عدّاد رمضان',
            style: GoogleFonts.reemKufi(color: ConstColors.kGold, fontSize: 21),
          ),
        ],
      ),
      actions: const [SettingsButton()],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}
