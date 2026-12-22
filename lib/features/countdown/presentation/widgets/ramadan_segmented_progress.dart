import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';

class RamadanSegmentedProgress extends StatelessWidget {
  const RamadanSegmentedProgress({super.key, required this.day});
  final int day;

  @override
  Widget build(BuildContext context) {
    final clampedDay = day.clamp(0, 30);
    return Row(
      spacing: 6,
      children: List.generate(3, ((index) {
        final start = index * 10;
        final progress = ((clampedDay - start) / 10).clamp(0.0, 1.0);

        final activeFlex = (progress * 1000).round();
        final remainingFlex = 1000 - activeFlex;
        return Expanded(
          child: Container(
            height: 10,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              color: AppColorsDark().kSurfaceVariant,
            ),
            child: Row(
              children: [
                if (activeFlex > 0)
                  Expanded(
                    flex: activeFlex,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColorsDark().kAccent,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                if (remainingFlex > 0)
                  Expanded(flex: remainingFlex, child: const SizedBox.shrink()),
              ],
            ),
          ),
        );
      })),
    );
  }
}
