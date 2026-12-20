import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/components/logo_crescent.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/settings_button.dart';

class CountdownScreen extends StatelessWidget {
  const CountdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsDark().kBackground,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        actionsPadding: const EdgeInsetsDirectional.only(end: 24),
        backgroundColor: Colors.transparent,
        toolbarHeight: 72,
        leadingWidth: 24 + 44,
        centerTitle: false,
        titleSpacing: 24,
        title: Row(
          mainAxisSize: .min,
          children: [
            Text(
              'عدّاد رمضان',
              style: GoogleFonts.reemKufi(
                color: ConstColors.kGold,
                fontSize: 21,
              ),
            ),
            const Gap(8),
            const LogoCrescent(),
          ],
        ),
        actions: const [SettingsButton()],
      ),
    );
  }
}
