import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class StateTitle extends StatelessWidget {
  const StateTitle({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        Text(
          title,
          style: GoogleFonts.reemKufi(
            fontWeight: .w400,
            fontSize: 36,
            color: AppColorsDark().kTextPrimary,
          ),
        ),
        const Gap(23),
        Text(
          subtitle,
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
