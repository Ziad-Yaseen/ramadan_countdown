import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../scenes/scene_kit.dart';

class LogoCrescent extends StatelessWidget {
  const LogoCrescent({super.key, this.size = 22});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: const CustomPaint(painter: _LogoCrescentPainter()),
    );
  }
}

class _LogoCrescentPainter extends CustomPainter {
  const _LogoCrescentPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(size.width / 24);
    SceneCanvas(canvas).crescent(0, 0, 10, 4, 9, -25, ConstColors.kGold);
  }

  @override
  bool shouldRepaint(_LogoCrescentPainter old) => false;
}
