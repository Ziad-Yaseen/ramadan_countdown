import 'package:material_ui/material_ui.dart';

import '../widgets/settings_button.dart';

class CountdownScreen extends StatelessWidget {
  const CountdownScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(leading: SettingsButton()));
  }
}
