import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../cubit/countdown_cubit.dart';
import '../../cubit/countdown_info.dart';
import 'odd_nights.dart';
import 'ramadan_segmented_progress.dart';

class CustomCasesWidgets extends StatelessWidget {
  const CustomCasesWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (context, state) {
        if (state is LoadingCountdown) {
          return SizedBox(
            height: 21 + 14,
            child: LoadingIndicator(color: AppColorsDark().kAccent),
          );
        }

        // if (state is BeforeRamadan) {
        //   return const SizedBox.shrink();
        // }
        if (state is WaqfatRamadan) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              'باقٍ على رمضان',
              style: GoogleFonts.cairo(
                color: AppColorsDark().kTextMuted,
                fontSize: 14,
                fontWeight: .w400,
              ),
            ),
          );
        }
        if (state is RamadanDay) {
          return Column(
            mainAxisSize: .min,
            children: [
              RamadanSegmentedProgress(day: state.dayOfRamadan),
              const Gap(13),
              if (state.dayOfRamadan >= 20) ...[
                const Gap(1),
                OddNights(day: state.dayOfRamadan),
                if (state.isOddNight) ...[
                  const Gap(13),
                  Text(
                    'الليالي الوترية · ليالي القدر',
                    style: GoogleFonts.cairo(
                      color: AppColorsDark().kTextMuted,
                      fontSize: 14,
                      fontWeight: .w400,
                    ),
                  ),
                ],
              ],
              const Gap(13),
              Text(
                'باقٍ على عيد الفطر',
                style: GoogleFonts.cairo(
                  color: AppColorsDark().kTextMuted,
                  fontSize: 14,
                  fontWeight: .w400,
                ),
              ),
              const Gap(14),
            ],
          );
        }
        if (state is LaylatAlRuya) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColorsDark().kSurface,
            ),
            child: Column(
              mainAxisSize: .min,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'يُعلَن عن الهلال بعد صلاة ',
                        style: GoogleFonts.cairo(
                          fontSize: 16,
                          fontWeight: .w400,
                          color: AppColorsDark().kTextPrimary,
                        ),
                      ),
                      TextSpan(
                        text: 'المغرب',
                        style: GoogleFonts.cairo(
                          fontSize: 16,
                          fontWeight: .bold,
                          color: AppColorsDark().kAccent,
                        ),
                      ),
                      TextSpan(
                        text: '.',
                        style: GoogleFonts.cairo(
                          fontSize: 16,
                          fontWeight: .w400,
                          color: AppColorsDark().kTextPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'لو اختلف الإعلان عن التطبيق، عدّل اليوم من الإعدادات.',
                  textAlign: .center,
                  style: GoogleFonts.cairo(
                    fontSize: 16,
                    fontWeight: .w400,
                    color: AppColorsDark().kTextPrimary,
                  ),
                ),
              ],
            ),
          );
        }
        if (state is WaqfatFitr) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              'باقٍ على عيد الفطر',
              style: GoogleFonts.cairo(
                color: AppColorsDark().kTextMuted,
                fontSize: 14,
                fontWeight: .w400,
              ),
            ),
          );
        }
        if (state is EidFitr) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              'باقٍ على عيد الأضحى',
              style: GoogleFonts.cairo(
                color: AppColorsDark().kTextMuted,
                fontSize: 14,
                fontWeight: .w400,
              ),
            ),
          );
        }
        if (state is BeforeAdha) {
          return const SizedBox.shrink();
        }
        if (state is Arafah) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              'باقٍ على عيد الأضحى',
              style: GoogleFonts.cairo(
                color: AppColorsDark().kTextMuted,
                fontSize: 14,
                fontWeight: .w400,
              ),
            ),
          );
        }
        if (state is EidAdha) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              'باقٍ على رمضان القادم',
              style: GoogleFonts.cairo(
                color: AppColorsDark().kTextMuted,
                fontSize: 14,
                fontWeight: .w400,
              ),
            ),
          );
        }

        return SizedBox(
          height: 21 + 14,
          child: LoadingIndicator(color: AppColorsDark().kAccent),
        );
      },
    );
  }
}
