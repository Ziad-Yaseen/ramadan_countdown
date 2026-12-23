import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';

class OngoingCharity extends StatelessWidget {
  const OngoingCharity({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 29, horizontal: 23),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColorsDark().kAccent),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          Icon(Icons.bedtime, size: 36, color: AppColorsDark().kAccent),
          const Gap(13.7),
          Text(
            'صدقة جارية',
            style: GoogleFonts.cairo(
              fontWeight: .bold,
              fontSize: 20,
              color: AppColorsDark().kAccent,
            ),
          ),
          const Gap(13.7),
          Text(
            'هذا التطبيق صدقة جارية على روح والدتي',
            style: GoogleFonts.cairo(
              fontWeight: .w400,
              fontSize: 16,
              color: AppColorsDark().kTextPrimary,
            ),
          ),
          const Gap(13.7),
          Text(
            'اللهم اغفر لها وارحمها، واجعل قبرها روضة من رياض الجنة',
            textAlign: .center,
            style: GoogleFonts.amiri(
              fontWeight: .w400,
              fontSize: 19,
              color: AppColorsDark().kTextMuted,
            ),
          ),
          const Gap(13.7),
          Text(
            'لا تنسوها من صالح دعائكم',
            style: GoogleFonts.cairo(
              fontWeight: .w400,
              fontSize: 13,
              color: AppColorsDark().kTextMuted,
            ),
          ),
        ],
      ),
    );
  }
}
