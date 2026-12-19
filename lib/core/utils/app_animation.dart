import 'package:material_ui/material_ui.dart';

class AppAnimation {
  static const splashDuration = Duration(seconds: 2);

  static Animation<double> bgFade(AnimationController c) => CurvedAnimation(
    parent: c,
    curve: Curves.easeOut,
  );
  static Animation<double> textFade(AnimationController c) => CurvedAnimation(
    parent: c,
    curve: const Interval(.4, 1, curve: Curves.easeOut),
  );
}
