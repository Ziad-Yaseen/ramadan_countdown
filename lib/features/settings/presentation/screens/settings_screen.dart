import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../widgets/settings_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsDark().kBackground,
      appBar: const SettingsAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColorsDark().kSurface,
              ),
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                children: [
                  const Gap(16),
                  Text(
                    'تعديل التاريخ الهجري',
                    style: GoogleFonts.cairo(
                      fontSize: 17,
                      fontWeight: .bold,
                      color: AppColorsDark().kTextPrimary,
                    ),
                  ),
                  const Gap(12 + 17 + 12.9),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 38.0),
                    child: Text(
                      'التطبيق بيحسب بتقويم أم القرى. لو دار الإفتاء أعلنت يوم مختلف في بلدك، زوّد أو انقص يوم.',
                      style: GoogleFonts.cairo(
                        fontWeight: .w400,
                        fontSize: 14,
                        color: AppColorsDark().kTextMuted,
                      ),
                    ),
                  ),

                  const Gap(14 + 12),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: AppColorsDark().kAccent,
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.add),
                      ),
                      Text(
                        '0 يوم',
                        style: GoogleFonts.cairo(
                          fontSize: 22,
                          fontWeight: .bold,
                          color: AppColorsDark().kTextPrimary,
                        ),
                      ),
                      IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: AppColorsDark().kAccent,
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.remove),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Gap(14),

            // Container(
            //   padding: const EdgeInsets.all(18),
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(20),
            //     color: AppColorsDark().kSurface,
            //   ),

            //   child: Column(
            //     crossAxisAlignment: .start,
            //     children: [
            //       Gap(16),
            //       Text('data')
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
