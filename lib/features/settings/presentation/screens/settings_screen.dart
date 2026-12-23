import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../widgets/amendment_data_widget.dart';
import '../widgets/ongoing_charity.dart';
import '../widgets/settings_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsDark().kBackground,
      appBar: const SettingsAppBar(),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.0),
        child: SafeArea(
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  children: [
                    AmendmentDateWidget(),
                    Gap(14),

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
                    Spacer(),
                    OngoingCharity(),
                    Gap(32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
