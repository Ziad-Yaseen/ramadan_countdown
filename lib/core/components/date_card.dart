import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class DateCard extends StatelessWidget {
  const DateCard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> days = ['ثانية', 'دقيقة', 'ساعة', 'يوم'];
    return Row(
      spacing: 8,
      children: List.generate(
        4,
        ((index) => _SingleCard(text: days[index], time: 1)),
      ),
    );
  }
}

class _SingleCard extends StatelessWidget {
  const _SingleCard({required this.text, required this.time});
  final int time;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColorsDark().kSurface,
        ),
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              time.toString(),
              style: GoogleFonts.cairo(
                fontSize: 30,
                fontWeight: .w700,
                color: AppColorsDark().kAccent,
              ),
            ),
            const Gap(2.5),
            Text(
              text,
              style: GoogleFonts.cairo(
                fontWeight: .w400,
                fontSize: 13,
                color: AppColorsDark().kTextMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
