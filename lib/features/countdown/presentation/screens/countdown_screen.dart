import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../cubit/countdown_cubit.dart';
import '../../cubit/countdown_info.dart';
import '../widgets/app_appbar.dart';
import '../widgets/countdown_date_card.dart';
import '../widgets/custom_cases_widgets.dart';
import '../widgets/day_title_and_disc.dart';
import '../widgets/occasion_footer_date_card.dart';
import '../widgets/scene_view_builder.dart';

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
      body: const SafeArea(
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    SceneViewBuilder(),
                    Gap(38.11),
                    DayTitleAndDescription(),
                    Gap(33),
                    CustomCasesWidgets(),
                    CountdownDateCard(),
                    Spacer(),
                    Gap(32),
                    OccasionFooterDateCard(),
                    Gap(24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
