import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';

class RamadanDayTitle extends StatelessWidget {
  const RamadanDayTitle({super.key, required this.day});
  final int day;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'اليوم ',
                style: GoogleFonts.reemKufi(
                  fontWeight: .w400,
                  fontSize: 36,
                  color: AppColorsDark().kTextPrimary,
                ),
              ),
              TextSpan(
                text: day.toString(),
                style: GoogleFonts.reemKufi(
                  fontWeight: .w400,
                  fontSize: 36,
                  color: AppColorsDark().kAccent,
                ),
              ),
              TextSpan(
                text: ' رمضان',
                style: GoogleFonts.reemKufi(
                  fontWeight: .w400,
                  fontSize: 36,
                  color: AppColorsDark().kTextPrimary,
                ),
              ),
            ],
          ),
        ),
        const Gap(23),
        Text(
          day <= 10
              ? 'العشر الأوائل · رحمة'
              : day <= 20
              ? 'العشر الأواسط · مغفرة'
              : 'العشر الأواخر · عتق من النار',
          style: GoogleFonts.amiri(
            fontWeight: .w400,
            fontSize: 19,
            color: AppColorsDark().kTextMuted,
          ),
        ),
      ],
    );
  }
}
