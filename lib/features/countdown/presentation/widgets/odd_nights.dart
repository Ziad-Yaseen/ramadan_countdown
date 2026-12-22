import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';

class OddNights extends StatelessWidget {
  const OddNights({super.key, required this.day});
  final int day;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      spacing: 12,
      children: List.generate(5, ((index) {
        final List<int> days = [21, 23, 25, 27, 29];
        return Container(
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: day == days[index]
                ? AppColorsDark().kAccent
                : days[index] > day
                ? Colors.transparent
                : AppColorsDark().kSurfaceVariant,
            shape: .circle,
            border: day < days[index]
                ? Border.all(color: AppColorsDark().kSurfaceVariant)
                : null,
          ),
          child: Text(
            days[index].toString(),
            style: GoogleFonts.cairo(
              fontSize: 15,
              fontWeight: .w400,
              color: day == days[index]
                  ? AppColorsDark().kOnAccent
                  : AppColorsDark().kTextMuted,
            ),
          ),
        );
      })),
    );
  }
}
