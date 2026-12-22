import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/ar_date.dart';
import '../../cubit/countdown_cubit.dart';
import '../../cubit/countdown_info.dart';

class OccasionFooterDateCard extends StatelessWidget {
  const OccasionFooterDateCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (context, state) {
        if (state is BeforeRamadan) {
          return _OccasionFooterDateCard(
            title: 'بداية رمضان',
            date: state.cardDate.arDate(),
            note: 'حسب تقويم أم القرى',
          );
        }
        if (state is WaqfatRamadan) {
          return _OccasionFooterDateCard(
            title: 'أول أيام رمضان',
            date: state.cardDate.arDate(),
            note: 'لو اختلفت الرؤية عدّل اليوم من الإعدادات',
          );
        }
        if (state is RamadanDay) {
          return _OccasionFooterDateCard(
            title: 'عيد الفطر',
            date: state.cardDate.arDate(),
            note: 'حسب تقويم أم القرى',
          );
        }
        if (state is LaylatAlRuya) {
          return _OccasionFooterDateCard(
            title: 'إن ثبتت الرؤية يبدأ الشهر',
            date: state.cardDate.arDate(),
            note:
                'وإلا فـ ${state.cardDate.add(const Duration(days: 1)).arDate()}',
          );
        }
        if (state is WaqfatFitr) {
          return _OccasionFooterDateCard(
            title: 'أول أيام عيد الفطر',
            date: state.cardDate.arDate(),
            note: 'لو اختلفت الرؤية عدّل اليوم من الإعدادات',
          );
        }
        if (state is EidFitr) {
          return _OccasionFooterDateCard(
            title: 'عيد الأضحى',
            date: state.cardDate.arDate(),
            note: 'وقفة عرفة: ${state.arafahDate.arDate()}',
          );
        }
        if (state is BeforeAdha) {
          return _OccasionFooterDateCard(
            title: 'عيد الأضحى',
            date: state.cardDate.arDate(),
            note: 'وقفة عرفة: ${state.arafahDate.arDate()}',
          );
        }
        if (state is Arafah) {
          return _OccasionFooterDateCard(
            title: 'عيد الأضحى',
            date: state.cardDate.arDate(),
            note: 'لو اختلفت الرؤية عدّل اليوم من الإعدادات',
          );
        }
        if (state is EidAdha) {
          return _OccasionFooterDateCard(
            title: 'بداية رمضان القادم',
            date: state.cardDate.arDate(),
            note: 'حسب تقويم أم القرى',
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _OccasionFooterDateCard extends StatelessWidget {
  const _OccasionFooterDateCard({
    required this.title,
    required this.date,
    required this.note,
  });
  final String title;
  final String date;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColorsDark().kSurface,
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(
            title,
            style: GoogleFonts.cairo(
              color: AppColorsDark().kTextMuted,
              fontSize: 14,
              fontWeight: .w400,
            ),
          ),
          const Gap(6),
          Text(
            date,
            style: GoogleFonts.elMessiri(
              color: AppColorsDark().kTextPrimary,
              fontSize: 24,
              fontWeight: .w600,
            ),
          ),
          const Gap(6),
          Text(
            note,
            style: GoogleFonts.cairo(
              color: AppColorsDark().kAccent,
              fontSize: 13,
              fontWeight: .w400,
            ),
          ),
        ],
      ),
    );
  }
}
