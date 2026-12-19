import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'scene_kit.dart';

enum SceneType {
  beforeRamadan,
  waqfatRamadan,
  firstTen,
  middleTen,
  lastTen,
  laylatAlRuya,
  waqfatFitr,
  eidFitr,
  beforeAdha,
  arafah,
  eidAdha,
}

class SceneView extends StatelessWidget {
  const SceneView(this.type, {super.key});

  final SceneType type;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: kSceneW / kSceneH,
      child: RepaintBoundary(
        child: CustomPaint(painter: _ScenePainter(type), isComplex: true),
      ),
    );
  }
}

class _ScenePainter extends CustomPainter {
  const _ScenePainter(this.type);

  final SceneType type;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / kSceneW, size.height / kSceneH);
    canvas.clipRRect(
      RRect.fromRectXY(
        const Rect.fromLTWH(0, 0, kSceneW, kSceneH),
        kSceneRadius,
        kSceneRadius,
      ),
    );
    final s = SceneCanvas(canvas);
    switch (type) {
      case SceneType.beforeRamadan:
        _beforeRamadan(s);
      case SceneType.waqfatRamadan:
        _waqfatRamadan(s);
      case SceneType.firstTen:
        _firstTen(s);
      case SceneType.middleTen:
        _middleTen(s);
      case SceneType.lastTen:
        _lastTen(s);
      case SceneType.laylatAlRuya:
        _laylatAlRuya(s);
      case SceneType.waqfatFitr:
        _waqfatFitr(s);
      case SceneType.eidFitr:
        _eidFitr(s);
      case SceneType.beforeAdha:
        _beforeAdha(s);
      case SceneType.arafah:
        _arafah(s);
      case SceneType.eidAdha:
        _eidAdha(s);
    }
  }

  @override
  bool shouldRepaint(_ScenePainter old) => old.type != type;
}

void _beforeRamadan(SceneCanvas s) {
  s.sky(k(0x1B2A5C), k(0x3F54A0));
  s.stars(const [
    [30, 28, 1.5],
    [70, 60, 1],
    [120, 24, 1.2],
    [300, 30, 1.5],
    [260, 86, 1],
    [320, 120, 1.2],
    [24, 100, 1],
  ]);
  s.star8(86, 72, 16, line: kGold, op: .7);
  s.crescent(214, 84, 46, 19, 42, -25, k(0xF6D27A));
  s.hills(150, k(0x27357A), 16);
  s.hills(176, k(0x141F4F), 12);
  s.mosque(46, 184, .9, k(0x0B1235));
  s.mosque(236, 190, .6, k(0x0B1235));
  s.rect(0, 188, 342, 32, k(0x0B1235));
}

void _waqfatRamadan(SceneCanvas s) {
  s.sky(k(0x2A1B5C), k(0x4B2F8A));
  s.circle(171, 86, 80, k(0xFFC45E), op: .07);
  s.stars(const [
    [30, 100, 1.2],
    [310, 110, 1.5],
    [100, 150, 1],
    [250, 160, 1],
  ]);
  s.fanous(171, 34, 1.9);
  s.fanous(62, 44, .8);
  s.fanous(280, 56, .8);
  s.rect(0, 186, 342, 34, k(0x1B1040));
  for (final x in [40.0, 106.0, 171.0, 236.0, 302.0]) {
    s.star8(x, 203, 9, line: kGold, sw: 1.3, op: .8);
  }
}

void _firstTen(SceneCanvas s) {
  s.sky(k(0x2B2060), k(0xF0935A));
  s.stars(const [
    [40, 30, 1.2],
    [110, 50, 1],
    [290, 34, 1.4],
    [250, 70, 1],
  ]);
  s.crescent(54, 44, 12, 5, 11, -20, k(0xFFF0C4));
  s.circle(171, 152, 64, k(0xFFB76B), op: .3);
  s.circle(171, 152, 42, k(0xFFE29A));
  final birds = Path()
    ..moveTo(240, 62)
    ..relativeQuadraticBezierTo(6, -6, 12, 0)
    ..relativeQuadraticBezierTo(6, -6, 12, 0)
    ..moveTo(270, 84)
    ..relativeQuadraticBezierTo(5, -5, 10, 0)
    ..relativeQuadraticBezierTo(5, -5, 10, 0);
  s.stroke(birds, k(0xFFE0B0), w: 1.6, cap: StrokeCap.round);
  s.hills(152, k(0x7B3F72), 10);
  s.hills(174, k(0x42234F), 8);
  s.mosque(110, 188, 1.1, k(0x25143A));
  s.mosque(262, 192, .6, k(0x25143A));
  s.rect(0, 190, 342, 30, k(0x25143A));
}

void _middleTen(SceneCanvas s) {
  s.sky(k(0x0F2350), k(0x1F4C8C));
  s.stars(const [
    [30, 30, 1.3],
    [300, 30, 1.2],
    [110, 20, 1],
    [250, 110, 1.3],
    [60, 120, 1],
  ]);
  s.circle(171, 88, 64, k(0xFFF3CF), op: .1);
  s.circle(171, 88, 52, k(0xFFF3CF), op: .12);
  s.circle(171, 88, 40, k(0xFFF3CF));
  final crater = k(0xD9C58F);
  s.circle(157, 76, 8, crater, op: .45);
  s.circle(184, 100, 11, crater, op: .45);
  s.circle(188, 72, 5, crater, op: .45);
  s.circle(154, 104, 4, crater, op: .45);
  s.fanous(52, 44, .62);
  s.fanous(290, 54, .62);
  s.fanous(236, 26, .42);
  s.star8(100, 60, 8, line: kGold, op: .6);
  s.star8(120, 130, 6, line: kGold, op: .5);
  s.hills(172, k(0x16336A), 10);
  s.hills(190, k(0x0B1A40), 8);
  s.mosque(130, 200, .8, k(0x071230));
  s.rect(0, 196, 342, 24, k(0x071230));
}

void _lastTen(SceneCanvas s) {
  s.sky(k(0x030718), k(0x1D2F63));
  s.stars(const [
    [24, 24, 1.5],
    [58, 52, 1],
    [92, 18, 2],
    [120, 60, 1],
    [222, 24, 1.5],
    [252, 60, 1],
    [318, 70, 1.5],
    [20, 90, 1],
    [290, 110, 1],
    [60, 120, 1.2],
  ]);
  s.circle(171, 32, 28, k(0xFFE9A0), op: .15);
  s.star8(171, 32, 15, fill: k(0xFFE9A0));
  s.crescent(296, 34, 16, 7, 14, -20, k(0xFFF0BC));
  final beam = Path()
    ..moveTo(150, 0)
    ..lineTo(192, 0)
    ..lineTo(250, 180)
    ..lineTo(92, 180)
    ..close();
  s.fadePath(beam, k(0xFFF1C0), 0, .45, 0, 180);
  s.mosque(113, 178, 1.8, k(0x0A1433));
  s.rect(0, 176, 342, 44, k(0x060C22));
}

void _laylatAlRuya(SceneCanvas s) {
  s.sky(k(0x1E2A5A), k(0xD9876A));
  s.stars(const [
    [40, 30, 1.2],
    [100, 56, 1],
    [290, 28, 1.3],
    [160, 24, 1],
  ]);
  s.rect(0, 120, 342, 40, k(0xFFC38A), op: .22);
  s.ring(222, 118, 28, kGold, w: 1.5, dash: const [3, 5]);
  s.crescent(222, 118, 14, 6, 13, 30, k(0xFFF0C4));
  s.hills(158, k(0x3A2A64), 10);
  s.hills(180, k(0x1B1340), 8);
  s.mosque(40, 196, .7, k(0x120C30));
  s.rect(0, 192, 342, 28, k(0x120C30));
}

void _waqfatFitr(SceneCanvas s) {
  s.sky(k(0x2B1A5C), k(0xE58A5A));
  s.stars(const [
    [40, 90, 1.2],
    [300, 100, 1.4],
    [250, 50, 1],
  ]);
  s.bunting(8, [kGold, k(0xFFF0C4), k(0xE86A8A)]);
  s.circle(136, 100, 64, k(0xFFF0C4), op: .12);
  s.crescent(136, 100, 46, 20, 42, -25, k(0xFFF0C4));
  s.star8(214, 84, 11, fill: k(0xFFE9A0));
  s.fanous(292, 70, .7);
  s.hills(160, k(0x7A3E78), 10);
  s.hills(180, k(0x3E2152), 8);
  s.mosque(60, 192, .9, k(0x22123A));
  s.mosque(236, 196, .7, k(0x22123A));
  s.rect(0, 192, 342, 28, k(0x22123A));
}

void _eidFitr(SceneCanvas s) {
  s.sky(k(0xFBEFD0), k(0xF5D79A));
  void confetti(double x, double y, Color col, double deg) {
    s.c.save();
    s.c.translate(x, y);
    s.c.rotate(deg * math.pi / 180);
    s.rect(0, 0, 7, 3.5, col, rx: 1.5);
    s.c.restore();
  }

  confetti(30, 30, k(0x2E9C8A), 30);
  confetti(80, 60, k(0xE86A8A), -20);
  confetti(130, 24, kGold, 50);
  confetti(250, 34, k(0x2E9C8A), -40);
  confetti(300, 70, k(0xE86A8A), 20);
  confetti(214, 20, k(0x17233F), 70);
  confetti(60, 110, kGold, 10);
  confetti(292, 120, k(0x2E9C8A), -30);
  s.star8(48, 54, 14, line: k(0xB9793A), op: .7);
  s.crescent(296, 48, 16, 7, 14, -20, k(0xC9922F));
  s.ellipse(171, 184, 130, 30, k(0xB9793A), op: .25);
  s.ellipse(171, 164, 130, 44, Colors.white);
  s.ellipseLine(171, 162, 104, 32, k(0xC9A24B), w: 2.5);
  s.kahk(171, 112, 22);
  s.kahk(122, 134, 22);
  s.kahk(220, 134, 22);
  s.kahk(96, 160, 22);
  s.kahk(146, 168, 22);
  s.kahk(198, 168, 22);
  s.kahk(248, 160, 22);
}

void _beforeAdha(SceneCanvas s) {
  s.sky(k(0x0E4B45), k(0xE8C07A));
  s.stars(const [
    [40, 30, 1.2],
    [300, 40, 1.3],
    [110, 20, 1],
  ]);
  s.ellipse(171, 190, 210, 50, k(0xE9D6A8));
  s.ellipseLine(176, 172, 128, 30, Colors.white, op: .6);
  final cream = k(0xEFE6D2);
  s.rect(18, 70, 10, 90, cream);
  s.rect(314, 70, 10, 90, cream);
  s.poly([
    [18, 70],
    [23, 50],
    [28, 70],
  ], cream);
  s.poly([
    [314, 70],
    [319, 50],
    [324, 70],
  ], cream);
  s.poly([
    [130, 92],
    [190, 92],
    [190, 172],
    [130, 172],
  ], k(0x1A1B21));
  s.poly([
    [190, 92],
    [222, 80],
    [222, 160],
    [190, 172],
  ], k(0x0A0B0E));
  s.poly([
    [130, 92],
    [162, 80],
    [222, 80],
    [190, 92],
  ], k(0x2D2F37));
  s.rect(130, 108, 60, 12, kGold);
  s.poly([
    [190, 108],
    [222, 96],
    [222, 108],
    [190, 120],
  ], k(0xB88A22));
  s.rect(146, 134, 20, 38, kGold, rx: 3);
  for (var i = 0; i < 16; i++) {
    final a = i * math.pi / 8;
    s.circle(176 + 128 * math.cos(a), 172 + 30 * math.sin(a), 3, Colors.white);
  }
}

void _arafah(SceneCanvas s) {
  s.sky(k(0x5A6FA0), k(0xF3B873));
  s.circle(70, 100, 56, k(0xFFF0C0), op: .3);
  s.circle(70, 100, 34, k(0xFFF0C0));
  s.path(
    Path()
      ..moveTo(0, 150)
      ..lineTo(50, 124)
      ..lineTo(90, 140)
      ..lineTo(145, 116)
      ..lineTo(205, 146)
      ..lineTo(260, 120)
      ..lineTo(342, 160)
      ..lineTo(342, 220)
      ..lineTo(0, 220)
      ..close(),
    k(0xC98F7A),
    op: .7,
  );
  s.poly([
    [30, 220],
    [120, 124],
    [150, 132],
    [205, 60],
    [240, 112],
    [270, 122],
    [330, 220],
  ], k(0xB07848));
  s.poly([
    [205, 60],
    [240, 112],
    [270, 122],
    [330, 220],
    [250, 220],
    [215, 124],
  ], k(0x7A4B2B));
  s.rect(203, 38, 5, 24, k(0xFFFDF6));
  for (final p in const [
    [120.0, 168.0],
    [140.0, 160.0],
    [160.0, 172.0],
    [180.0, 164.0],
    [200.0, 176.0],
    [150.0, 186.0],
    [172.0, 190.0],
    [196.0, 192.0],
    [222.0, 186.0],
    [108.0, 190.0],
    [238.0, 196.0],
    [130.0, 204.0],
  ]) {
    s.circle(p[0], p[1], 2.6, Colors.white);
  }
  s.path(
    Path()
      ..moveTo(0, 220)
      ..lineTo(0, 204)
      ..quadraticBezierTo(80, 190, 170, 204)
      ..quadraticBezierTo(260, 218, 342, 200)
      ..lineTo(342, 220)
      ..close(),
    k(0x5B3824),
  );
}

void _eidAdha(SceneCanvas s) {
  s.sky(k(0x1F7A5E), k(0xBFE3C8));
  s.bunting(6, [kGold, k(0xFFF0C4), k(0xE86A8A)]);
  s.crescent(290, 62, 18, 7, 16, -20, k(0xFFF0C4));
  s.hills(170, k(0x2F9A74), 12);
  s.hills(196, k(0x1C6B52), 8);
  s.ellipse(176, 206, 100, 9, k(0x0E3B32), op: .3);
  final leg = k(0x4A382E);
  s.rect(146, 166, 9, 38, leg, rx: 4);
  s.rect(166, 168, 9, 36, leg, rx: 4);
  s.rect(200, 168, 9, 36, leg, rx: 4);
  s.rect(220, 166, 9, 38, leg, rx: 4);
  final wool = k(0xFBF6E8);
  for (final w in const [
    [130.0, 138.0, 18.0],
    [150.0, 120.0, 20.0],
    [182.0, 114.0, 22.0],
    [212.0, 122.0, 20.0],
    [228.0, 144.0, 18.0],
    [208.0, 162.0, 18.0],
    [160.0, 164.0, 18.0],
    [186.0, 140.0, 34.0],
  ]) {
    s.circle(w[0], w[1], w[2], wool);
  }
  final head = k(0x5B463A);
  s.ellipse(112, 136, 20, 25, head);
  s.ellipse(90, 130, 12, 6, head, rot: -20);
  s.ellipse(134, 130, 12, 6, head, rot: 20);
  final horns = Path()
    ..moveTo(102, 114)
    ..cubicTo(80, 102, 74, 126, 90, 132)
    ..moveTo(122, 114)
    ..cubicTo(144, 102, 150, 126, 134, 132);
  s.stroke(horns, k(0xE7D3A8), w: 7, cap: StrokeCap.round);
  s.circle(105, 132, 2.5, k(0x17100C));
  s.circle(121, 132, 2.5, k(0x17100C));
  s.ellipse(113, 150, 5, 3, k(0x17100C));
}
