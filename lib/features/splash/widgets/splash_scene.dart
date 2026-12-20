import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/scenes/scene_kit.dart';

const List<List<double>> _stars = [
  [0.103, 0.071, 1.5],
  [0.308, 0.142, 1.0],
  [0.846, 0.095, 1.5],
  [0.718, 0.201, 1.0],
  [0.154, 0.273, 1.2],
  [0.897, 0.308, 1.0],
  [0.513, 0.047, 1.2],
  [0.231, 0.391, 1.0],
  [0.795, 0.427, 1.4],
  [0.410, 0.225, 1.0],
];

class StarsBackdrop extends StatefulWidget {
  const StarsBackdrop({super.key, this.twinkle = true});

  final bool twinkle;

  @override
  State<StarsBackdrop> createState() => _StarsBackdropState();
}

class _StarsBackdropState extends State<StarsBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );

  @override
  void initState() {
    super.initState();
    if (widget.twinkle) _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(painter: _StarsPainter(_c), size: Size.infinite),
  );
}

class _StarsPainter extends CustomPainter {
  _StarsPainter(this.t) : super(repaint: t);

  final Animation<double> t;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < _stars.length; i++) {
      final s = _stars[i];
      final phase = (t.value + i / _stars.length) * 2 * math.pi;
      final opacity = .55 + .45 * math.sin(phase);
      canvas.drawCircle(
        Offset(s[0] * size.width, s[1] * size.height),
        s[2],
        Paint()..color = ConstColors.kStar.withValues(alpha: opacity),
      );
    }
  }

  @override
  bool shouldRepaint(_StarsPainter old) => false;
}

class Skyline extends StatelessWidget {
  const Skyline({super.key});

  @override
  Widget build(BuildContext context) => const AspectRatio(
    aspectRatio: 342 / 130,
    child: RepaintBoundary(child: CustomPaint(painter: _SkylinePainter())),
  );
}

class _SkylinePainter extends CustomPainter {
  const _SkylinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    canvas.scale(size.width / 342);
    canvas.translate(0, -90);
    final s = SceneCanvas(canvas);
    s.hills(110, ConstColors.kBeforeRamadanHillsFar, 14);
    s.hills(140, ConstColors.kBeforeRamadanHillsNear, 10);
    s.mosque(40, 160, .8, ConstColors.kNightSilhouette);
    s.mosque(250, 166, .6, ConstColors.kNightSilhouette);
    s.rect(0, 160, 342, 60, ConstColors.kNightSilhouette);
  }

  @override
  bool shouldRepaint(_SkylinePainter old) => false;
}
