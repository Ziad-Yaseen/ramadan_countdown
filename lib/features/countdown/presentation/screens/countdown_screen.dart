import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../widgets/settings_button.dart';

class CountdownScreen extends StatelessWidget {
  const CountdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsDark().kBackground,
      appBar: AppBar(
        // actionsPadding: const EdgeInsets.symmetric(vertical: 24),
        backgroundColor: Colors.transparent,
        toolbarHeight: 72,
        leadingWidth: 24 + 44,
        leading: const Padding(
          padding: EdgeInsetsDirectional.only(start: 24),
          child: SettingsButton(),
        ),
        actions: [
          Text('عدّاد رمضان'),
          Image.asset('assets/splash/splash_mark.png'),
        ],
      ),
    );
  }
}
