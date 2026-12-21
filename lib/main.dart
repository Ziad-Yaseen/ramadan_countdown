import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/utils/prefs_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsHelper.init();
  runApp(const RamadanCountdown());
}
