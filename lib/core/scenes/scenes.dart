import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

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
  s.sky(ConstColors.kBeforeRamadanSkyTop, ConstColors.kBeforeRamadanSkyBottom);
  s.stars(const [
    [30, 28, 1.5],
    [70, 60, 1],
    [120, 24, 1.2],
    [300, 30, 1.5],
    [260, 86, 1],
    [320, 120, 1.2],
    [24, 100, 1],
  ]);
  s.star8(86, 72, 16, line: ConstColors.kGold, op: .7);
  s.crescent(214, 84, 46, 19, 42, -25, ConstColors.kBeforeRamadanCrescent);
  s.hills(150, ConstColors.kBeforeRamadanHillsFar, 16);
  s.hills(176, ConstColors.kBeforeRamadanHillsNear, 12);
  s.mosque(46, 184, .9, ConstColors.kNightSilhouette);
  s.mosque(236, 190, .6, ConstColors.kNightSilhouette);
  s.rect(0, 188, 342, 32, ConstColors.kNightSilhouette);
}

void _waqfatRamadan(SceneCanvas s) {
  s.sky(ConstColors.kWaqfatRamadanSkyTop, ConstColors.kWaqfatRamadanSkyBottom);
  s.circle(171, 86, 80, ConstColors.kLanternGlow, op: .07);
  s.stars(const [
    [30, 100, 1.2],
    [310, 110, 1.5],
    [100, 150, 1],
    [250, 160, 1],
  ]);
  s.fanous(171, 34, 1.9);
  s.fanous(62, 44, .8);
  s.fanous(280, 56, .8);
  s.rect(0, 186, 342, 34, ConstColors.kWaqfatRamadanBand);
  for (final x in [40.0, 106.0, 171.0, 236.0, 302.0]) {
    s.star8(x, 203, 9, line: ConstColors.kGold, sw: 1.3, op: .8);
  }
}

void _firstTen(SceneCanvas s) {
  s.sky(ConstColors.kFirstTenSkyTop, ConstColors.kFirstTenSkyBottom);
  s.stars(const [
    [40, 30, 1.2],
    [110, 50, 1],
    [290, 34, 1.4],
    [250, 70, 1],
  ]);
  s.crescent(54, 44, 12, 5, 11, -20, ConstColors.kCream);
  s.circle(171, 152, 64, ConstColors.kSunGlow, op: .3);
  s.circle(171, 152, 42, ConstColors.kSun);
  final birds = Path()
    ..moveTo(240, 62)
    ..relativeQuadraticBezierTo(6, -6, 12, 0)
    ..relativeQuadraticBezierTo(6, -6, 12, 0)
    ..moveTo(270, 84)
    ..relativeQuadraticBezierTo(5, -5, 10, 0)
    ..relativeQuadraticBezierTo(5, -5, 10, 0);
  s.stroke(birds, ConstColors.kBirds, w: 1.6, cap: StrokeCap.round);
  s.hills(152, ConstColors.kFirstTenHillsFar, 10);
  s.hills(174, ConstColors.kFirstTenHillsNear, 8);
  s.mosque(110, 188, 1.1, ConstColors.kFirstTenSilhouette);
  s.mosque(262, 192, .6, ConstColors.kFirstTenSilhouette);
  s.rect(0, 190, 342, 30, ConstColors.kFirstTenSilhouette);
}

void _middleTen(SceneCanvas s) {
  s.sky(ConstColors.kMiddleTenSkyTop, ConstColors.kMiddleTenSkyBottom);
  s.stars(const [
    [30, 30, 1.3],
    [300, 30, 1.2],
    [110, 20, 1],
    [250, 110, 1.3],
    [60, 120, 1],
  ]);
  s.circle(171, 88, 64, ConstColors.kFullMoon, op: .1);
  s.circle(171, 88, 52, ConstColors.kFullMoon, op: .12);
  s.circle(171, 88, 40, ConstColors.kFullMoon);
  const crater = ConstColors.kMoonCrater;
  s.circle(157, 76, 8, crater, op: .45);
  s.circle(184, 100, 11, crater, op: .45);
  s.circle(188, 72, 5, crater, op: .45);
  s.circle(154, 104, 4, crater, op: .45);
  s.fanous(52, 44, .62);
  s.fanous(290, 54, .62);
  s.fanous(236, 26, .42);
  s.star8(100, 60, 8, line: ConstColors.kGold, op: .6);
  s.star8(120, 130, 6, line: ConstColors.kGold, op: .5);
  s.hills(172, ConstColors.kMiddleTenHillsFar, 10);
  s.hills(190, ConstColors.kMiddleTenHillsNear, 8);
  s.mosque(130, 200, .8, ConstColors.kMiddleTenSilhouette);
  s.rect(0, 196, 342, 24, ConstColors.kMiddleTenSilhouette);
}

void _lastTen(SceneCanvas s) {
  s.sky(ConstColors.kLastTenSkyTop, ConstColors.kLastTenSkyBottom);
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
  s.circle(171, 32, 28, ConstColors.kStarBright, op: .15);
  s.star8(171, 32, 15, fill: ConstColors.kStarBright);
  s.crescent(296, 34, 16, 7, 14, -20, ConstColors.kQadrCrescent);
  final beam = Path()
    ..moveTo(150, 0)
    ..lineTo(192, 0)
    ..lineTo(250, 180)
    ..lineTo(92, 180)
    ..close();
  s.fadePath(beam, ConstColors.kBeam, 0, .45, 0, 180);
  s.mosque(113, 178, 1.8, ConstColors.kLastTenMosque);
  s.rect(0, 176, 342, 44, ConstColors.kLastTenGround);
}

void _laylatAlRuya(SceneCanvas s) {
  s.sky(ConstColors.kRuyaSkyTop, ConstColors.kRuyaSkyBottom);
  s.stars(const [
    [40, 30, 1.2],
    [100, 56, 1],
    [290, 28, 1.3],
    [160, 24, 1],
  ]);
  s.rect(0, 120, 342, 40, ConstColors.kRuyaGlow, op: .22);
  s.ring(222, 118, 28, ConstColors.kGold, w: 1.5, dash: const [3, 5]);
  s.crescent(222, 118, 14, 6, 13, 30, ConstColors.kCream);
  s.hills(158, ConstColors.kRuyaHillsFar, 10);
  s.hills(180, ConstColors.kRuyaHillsNear, 8);
  s.mosque(40, 196, .7, ConstColors.kRuyaSilhouette);
  s.rect(0, 192, 342, 28, ConstColors.kRuyaSilhouette);
}

void _waqfatFitr(SceneCanvas s) {
  s.sky(ConstColors.kWaqfatFitrSkyTop, ConstColors.kWaqfatFitrSkyBottom);
  s.stars(const [
    [40, 90, 1.2],
    [300, 100, 1.4],
    [250, 50, 1],
  ]);
  s.bunting(8, [ConstColors.kGold, ConstColors.kCream, ConstColors.kPink]);
  s.circle(136, 100, 64, ConstColors.kCream, op: .12);
  s.crescent(136, 100, 46, 20, 42, -25, ConstColors.kCream);
  s.star8(214, 84, 11, fill: ConstColors.kStarBright);
  s.fanous(292, 70, .7);
  s.hills(160, ConstColors.kWaqfatFitrHillsFar, 10);
  s.hills(180, ConstColors.kWaqfatFitrHillsNear, 8);
  s.mosque(60, 192, .9, ConstColors.kWaqfatFitrSilhouette);
  s.mosque(236, 196, .7, ConstColors.kWaqfatFitrSilhouette);
  s.rect(0, 192, 342, 28, ConstColors.kWaqfatFitrSilhouette);
}

void _eidFitr(SceneCanvas s) {
  s.sky(ConstColors.kEidFitrSkyTop, ConstColors.kEidFitrSkyBottom);
  void confetti(double x, double y, Color col, double deg) {
    s.c.save();
    s.c.translate(x, y);
    s.c.rotate(deg * math.pi / 180);
    s.rect(0, 0, 7, 3.5, col, rx: 1.5);
    s.c.restore();
  }

  confetti(30, 30, ConstColors.kTeal, 30);
  confetti(80, 60, ConstColors.kPink, -20);
  confetti(130, 24, ConstColors.kGold, 50);
  confetti(250, 34, ConstColors.kTeal, -40);
  confetti(300, 70, ConstColors.kPink, 20);
  confetti(214, 20, ConstColors.kConfettiNavy, 70);
  confetti(60, 110, ConstColors.kGold, 10);
  confetti(292, 120, ConstColors.kTeal, -30);
  s.star8(48, 54, 14, line: ConstColors.kCookieBrown, op: .7);
  s.crescent(296, 48, 16, 7, 14, -20, ConstColors.kEidFitrCrescent);
  s.ellipse(171, 184, 130, 30, ConstColors.kCookieBrown, op: .25);
  s.ellipse(171, 164, 130, 44, ConstColors.kWhite);
  s.ellipseLine(171, 162, 104, 32, ConstColors.kPlateRim, w: 2.5);
  s.kahk(171, 112, 22);
  s.kahk(122, 134, 22);
  s.kahk(220, 134, 22);
  s.kahk(96, 160, 22);
  s.kahk(146, 168, 22);
  s.kahk(198, 168, 22);
  s.kahk(248, 160, 22);
}

void _beforeAdha(SceneCanvas s) {
  s.sky(ConstColors.kBeforeAdhaSkyTop, ConstColors.kBeforeAdhaSkyBottom);
  s.stars(const [
    [40, 30, 1.2],
    [300, 40, 1.3],
    [110, 20, 1],
  ]);
  s.ellipse(171, 190, 210, 50, ConstColors.kSand);
  s.ellipseLine(176, 172, 128, 30, ConstColors.kWhite, op: .6);
  const cream = ConstColors.kMinaret;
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
  ], ConstColors.kKaabaFront);
  s.poly([
    [190, 92],
    [222, 80],
    [222, 160],
    [190, 172],
  ], ConstColors.kKaabaSide);
  s.poly([
    [130, 92],
    [162, 80],
    [222, 80],
    [190, 92],
  ], ConstColors.kKaabaTop);
  s.rect(130, 108, 60, 12, ConstColors.kGold);
  s.poly([
    [190, 108],
    [222, 96],
    [222, 108],
    [190, 120],
  ], ConstColors.kKaabaBandSide);
  s.rect(146, 134, 20, 38, ConstColors.kGold, rx: 3);
  for (var i = 0; i < 16; i++) {
    final a = i * math.pi / 8;
    s.circle(
      176 + 128 * math.cos(a),
      172 + 30 * math.sin(a),
      3,
      ConstColors.kWhite,
    );
  }
}

void _arafah(SceneCanvas s) {
  s.sky(ConstColors.kArafahSkyTop, ConstColors.kArafahSkyBottom);
  s.circle(70, 100, 56, ConstColors.kArafahSun, op: .3);
  s.circle(70, 100, 34, ConstColors.kArafahSun);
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
    ConstColors.kFarMountains,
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
  ], ConstColors.kMountain);
  s.poly([
    [205, 60],
    [240, 112],
    [270, 122],
    [330, 220],
    [250, 220],
    [215, 124],
  ], ConstColors.kMountainShade);
  s.rect(203, 38, 5, 24, ConstColors.kObelisk);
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
    s.circle(p[0], p[1], 2.6, ConstColors.kWhite);
  }
  s.path(
    Path()
      ..moveTo(0, 220)
      ..lineTo(0, 204)
      ..quadraticBezierTo(80, 190, 170, 204)
      ..quadraticBezierTo(260, 218, 342, 200)
      ..lineTo(342, 220)
      ..close(),
    ConstColors.kArafahGround,
  );
}

void _eidAdha(SceneCanvas s) {
  s.sky(ConstColors.kEidAdhaSkyTop, ConstColors.kEidAdhaSkyBottom);
  s.bunting(6, [ConstColors.kGold, ConstColors.kCream, ConstColors.kPink]);
  s.crescent(290, 62, 18, 7, 16, -20, ConstColors.kCream);
  s.hills(170, ConstColors.kEidAdhaHillsFar, 12);
  s.hills(196, ConstColors.kEidAdhaHillsNear, 8);
  s.ellipse(176, 206, 100, 9, ConstColors.kGroundShadow, op: .3);
  const leg = ConstColors.kSheepLeg;
  s.rect(146, 166, 9, 38, leg, rx: 4);
  s.rect(166, 168, 9, 36, leg, rx: 4);
  s.rect(200, 168, 9, 36, leg, rx: 4);
  s.rect(220, 166, 9, 38, leg, rx: 4);
  const wool = ConstColors.kWool;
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
  const head = ConstColors.kSheepHead;
  s.ellipse(112, 136, 20, 25, head);
  s.ellipse(90, 130, 12, 6, head, rot: -20);
  s.ellipse(134, 130, 12, 6, head, rot: 20);
  final horns = Path()
    ..moveTo(102, 114)
    ..cubicTo(80, 102, 74, 126, 90, 132)
    ..moveTo(122, 114)
    ..cubicTo(144, 102, 150, 126, 134, 132);
  s.stroke(horns, ConstColors.kHorn, w: 7, cap: StrokeCap.round);
  s.circle(105, 132, 2.5, ConstColors.kSheepEye);
  s.circle(121, 132, 2.5, ConstColors.kSheepEye);
  s.ellipse(113, 150, 5, 3, ConstColors.kSheepEye);
}
