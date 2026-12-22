import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/components/state_title.dart';
import '../../../../core/constants/app_colors.dart';
import '../../cubit/countdown_cubit.dart';
import '../../cubit/countdown_info.dart';
import 'ramadan_day_title.dart';

class DayTitleAndDescription extends StatelessWidget {
  const DayTitleAndDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (ctx, state) {
        if (state is LoadingCountdown) {
          return SizedBox(
            height: 125,
            child: LoadingIndicator(color: AppColorsDark().kAccent),
          );
        }
        if (state is BeforeRamadan) {
          return const StateTitle(
            title: 'باقٍ على رمضان',
            subtitle: 'نسأل الله أن يبلّغنا الشهر الكريم',
          );
        }
        if (state is WaqfatRamadan) {
          return const StateTitle(
            title: 'اليوم وقفة رمضان',
            subtitle: 'غدًا أول أيام الشهر الكريم',
          );
        }
        if (state is RamadanDay) {
          return RamadanDayTitle(day: state.dayOfRamadan);
        }
        if (state is LaylatAlRuya) {
          return const StateTitle(
            title: 'الليلة ليلة الرؤية',
            subtitle: 'في انتظار إعلان دار الإفتاء',
          );
        }
        if (state is WaqfatFitr) {
          return const StateTitle(
            title: 'اليوم وقفة عيد الفطر',
            subtitle: 'آخر أيام رمضان · غدًا العيد',
          );
        }
        if (state is EidFitr) {
          return StateTitle(
            title: 'عيد فطر مبارك',
            subtitle:
                'تقبّل الله منا ومنكم · اليوم ${['الأول', 'الثاني', 'الثالث'][state.eidDay - 1]} من العيد',
          );
        }
        if (state is BeforeAdha) {
          return const StateTitle(
            title: 'باقٍ على عيد الأضحى',
            subtitle: 'بإذن الله نحجّ ونضحّي ونفرح',
          );
        }
        if (state is Arafah) {
          return const StateTitle(
            title: 'اليوم وقفة عرفة',
            subtitle: 'غدًا عيد الأضحى · لا تنسَ صيام عرفة والدعاء',
          );
        }
        if (state is EidAdha) {
          return StateTitle(
            title: 'عيد أضحى مبارك',
            subtitle:
                'اليوم ${['الأول', 'الثاني', 'الثالث', 'الرابع'][state.eidDay - 1]} من العيد · كل عام وأنتم بخير',
          );
        }

        return SizedBox(
          height: 125,
          child: LoadingIndicator(color: AppColorsDark().kAccent),
        );
      },
    );
  }
}
