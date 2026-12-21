import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../cubit/settings_cubit.dart';

class AmendmentDateWidget extends StatelessWidget {
  const AmendmentDateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          BlocProvider(
            create: (context) => SettingsCubit(),
            child: BlocBuilder<SettingsCubit, int>(
              builder: (context, state) => Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColorsDark().kAccent,
                    ),
                    onPressed: () => context.read<SettingsCubit>().addOne(),
                    icon: const Icon(Icons.add),
                  ),
                  Text(
                    '${context.read<SettingsCubit>().state} يوم',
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
                    onPressed: () =>
                        context.read<SettingsCubit>().subtractOne(),
                    icon: const Icon(Icons.remove),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
