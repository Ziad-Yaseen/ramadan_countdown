import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/scenes/scenes.dart';
import '../../cubit/countdown_cubit.dart';
import '../../cubit/countdown_info.dart';

class SceneViewBuilder extends StatelessWidget {
  const SceneViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: BlocBuilder<CountdownCubit, CountdownState>(
        builder: (ctx, state) {
          if (state is LoadingCountdown) {
            return SizedBox(
              height: 220,

              child: LoadingIndicator(color: AppColorsDark().kAccent),
            );
          }
          if (state is BeforeRamadan) {
            return const SceneView(SceneType.beforeRamadan);
          }
          if (state is WaqfatRamadan) {
            return const SceneView(SceneType.waqfatRamadan);
          }
          if (state is RamadanDay) {
            if (state.tens == RamadanTens.first) {
              return const SceneView(SceneType.firstTen);
            }
            if (state.tens == RamadanTens.middle) {
              return const SceneView(SceneType.middleTen);
            }
            if (state.tens == RamadanTens.last) {
              return const SceneView(SceneType.lastTen);
            }
          }
          if (state is LaylatAlRuya) {
            return const SceneView(SceneType.laylatAlRuya);
          }
          if (state is WaqfatFitr) {
            return const SceneView(SceneType.waqfatFitr);
          }
          if (state is EidFitr) {
            return const SceneView(SceneType.eidFitr);
          }
          if (state is BeforeAdha) {
            return const SceneView(SceneType.beforeAdha);
          }
          if (state is Arafah) {
            return const SceneView(SceneType.arafah);
          }
          if (state is EidAdha) {
            return const SceneView(SceneType.eidAdha);
          }

          return SizedBox(
            height: 220,
            child: LoadingIndicator(color: AppColorsDark().kAccent),
          );
        },
      ),
    );
  }
}
