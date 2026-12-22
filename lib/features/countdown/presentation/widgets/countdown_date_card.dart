import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/components/date_card.dart';
import '../../../../core/constants/app_colors.dart';
import '../../cubit/countdown_cubit.dart';
import '../../cubit/countdown_info.dart';

class CountdownDateCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (ctx, state) {
        if (state is LaylatAlRuya) {
          return const SizedBox.shrink();
        }
        if (state is CountdownActive) {
          final remaining = state.remaining.isNegative
              ? Duration.zero
              : state.remaining;
          final days = remaining.inDays;
          final hours = remaining.inHours.remainder(24);
          final minutes = remaining.inMinutes.remainder(60);
          final seconds = remaining.inSeconds.remainder(60);
          return DateCard(
            day: days,
            hour: hours,
            minute: minutes,
            second: seconds,
          );
        }
        return LoadingIndicator(color: AppColorsDark().kAccent);
      },
    );
  }
}
