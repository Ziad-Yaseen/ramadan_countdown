import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/components/date_card.dart';
import '../../../../core/components/state_title.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/scenes/scenes.dart';
import '../../cubit/countdown_cubit.dart';
import '../../cubit/countdown_info.dart';
import '../widgets/app_appbar.dart';

class CountdownScreen extends StatelessWidget {
  const CountdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountdownCubit, CountdownState>(
      builder: (context, state) => const _CountdownScreen(),
    );
  }
}

class _CountdownScreen extends StatelessWidget {
  const _CountdownScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsDark().kBackground,
      appBar: const AppAppBar(),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 24),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: SceneView(SceneType.arafah),
            ),
            Gap(38.11),
            StateTitle(
              title: 'باقٍ على رمضان',
              subtitle: 'نسأل الله أن يبلّغنا الشهر الكريم',
            ),
            Gap(33),
            DateCard(),
          ],
        ),
      ),
    );
  }
}
