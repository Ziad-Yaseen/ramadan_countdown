import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../widgets/app_appbar.dart';

class CountdownScreen extends StatelessWidget {
  const CountdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsDark().kBackground,
      appBar: const AppAppBar(),
    );
  }
}
