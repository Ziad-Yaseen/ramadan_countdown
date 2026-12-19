import 'package:material_ui/material_ui.dart';

class RamadanCountdown extends StatelessWidget {
  const RamadanCountdown({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ramadan Countdown',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(),
    );
  }
}
