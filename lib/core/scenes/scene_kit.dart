import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

const double kSceneW = 342;
const double kSceneH = 220;
const double kSceneRadius = 24;

const Color kGold = Color(0xFFF2C14E);
const Color kStar = Color(0xFFFFF6DC);
const Color _window = Color(0xFFFFC86B);

Color k(int rgb) => Color(0xFF000000 | rgb);

class SceneCanvas {
  SceneCanvas(this.c);

  final Canvas c;

  Paint _fill(Color col, double op) =>
      Paint()..color = col.withValues(alpha: op);

  Paint _line(Color col, double w, double op, StrokeCap cap) => Paint()
    ..color = col.withValues(alpha: op)
    ..style = PaintingStyle.stroke
    ..strokeWidth = w
    ..strokeCap = cap;

  void sky(Color top, Color bottom) {
    const r = Rect.fromLTWH(0, 0, kSceneW, kSceneH);
    c.drawRect(
      r,
      Paint()
        ..shader = ui.Gradient.linear(r.topCenter, r.bottomCenter, [
          top,
          bottom,
        ]),
    );
  }

  void rect(
    double x,
    double y,
    double w,
    double h,
    Color col, {
    double op = 1,
    double rx = 0,
  }) {
    c.drawRRect(
      RRect.fromRectXY(Rect.fromLTWH(x, y, w, h), rx, rx),
      _fill(col, op),
    );
  }

  void circle(double cx, double cy, double r, Color col, {double op = 1}) =>
      c.drawCircle(Offset(cx, cy), r, _fill(col, op));

  void ellipse(
    double cx,
    double cy,
    double rx,
    double ry,
    Color col, {
    double op = 1,
    double rot = 0,
  }) {
    c.save();
    c.translate(cx, cy);
    c.rotate(rot * math.pi / 180);
    c.drawOval(
      Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2),
      _fill(col, op),
    );
    c.restore();
  }

  void ellipseLine(
    double cx,
    double cy,
    double rx,
    double ry,
    Color col, {
    double w = 1.5,
    double op = 1,
  }) {
    c.drawOval(
      Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
      _line(col, w, op, StrokeCap.butt),
    );
  }

  void ring(
    double cx,
    double cy,
    double r,
    Color col, {
    double w = 1.5,
    double op = 1,
    List<double>? dash,
  }) {
    final p = Path()
      ..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: r));
    final paint = _line(col, w, op, StrokeCap.butt);
    if (dash == null) {
      c.drawPath(p, paint);
      return;
    }
    for (final m in p.computeMetrics()) {
      var d = 0.0;
      var i = 0;
      while (d < m.length) {
        final len = dash[i % dash.length];
        if (i.isEven) {
          c.drawPath(m.extractPath(d, math.min(d + len, m.length)), paint);
        }
        d += len;
        i++;
      }
    }
  }

  void path(Path p, Color col, {double op = 1}) =>
      c.drawPath(p, _fill(col, op));

  void stroke(
    Path p,
    Color col, {
    double w = 1.5,
    double op = 1,
    StrokeCap cap = StrokeCap.butt,
  }) => c.drawPath(p, _line(col, w, op, cap));

  void poly(List<List<double>> pts, Color col, {double op = 1}) {
    final p = Path()..moveTo(pts[0][0], pts[0][1]);
    for (final q in pts.skip(1)) {
      p.lineTo(q[0], q[1]);
    }
    p.close();
    path(p, col, op: op);
  }

  void fadePath(Path p, Color col, double a0, double a1, double y0, double y1) {
    c.drawPath(
      p,
      Paint()
        ..shader = ui.Gradient.linear(Offset(0, y0), Offset(0, y1), [
          col.withValues(alpha: a0),
          col.withValues(alpha: a1),
        ]),
    );
  }

  void stars(List<List<double>> pts, {Color col = kStar}) {
    for (final p in pts) {
      circle(p[0], p[1], p[2], col);
    }
  }

  void star8(
    double cx,
    double cy,
    double r, {
    Color? fill,
    Color? line,
    double sw = 1.5,
    double op = 1,
  }) {
    final p = Path();
    for (var i = 0; i < 16; i++) {
      final a = math.pi * i / 8 - math.pi / 2;
      final rr = i.isEven ? r : r * .72;
      final x = cx + rr * math.cos(a);
      final y = cy + rr * math.sin(a);
      if (i == 0) {
        p.moveTo(x, y);
      } else {
        p.lineTo(x, y);
      }
    }
    p.close();
    if (fill != null) path(p, fill, op: op);
    if (line != null) stroke(p, line, w: sw, op: op);
  }

  void crescent(
    double cx,
    double cy,
    double R,
    double d,
    double r2,
    double rotDeg,
    Color col,
  ) {
    final x = (d * d + R * R - r2 * r2) / (2 * d);
    final y = math.sqrt(R * R - x * x);
    final p = Path()
      ..moveTo(x, -y)
      ..arcToPoint(
        Offset(x, y),
        radius: Radius.circular(R),
        largeArc: true,
        clockwise: false,
      )
      ..arcToPoint(Offset(x, -y), radius: Radius.circular(r2), largeArc: true)
      ..close();
    c.save();
    c.translate(cx, cy);
    c.rotate(rotDeg * math.pi / 180);
    path(p, col);
    c.restore();
  }

  void hills(double y, Color col, [double a = 14]) {
    final p = Path()
      ..moveTo(0, y)
      ..quadraticBezierTo(85, y - a, 171, y)
      ..quadraticBezierTo(257, y + a, 342, y)
      ..lineTo(342, kSceneH)
      ..lineTo(0, kSceneH)
      ..close();
    path(p, col);
  }

  void mosque(double x, double b, double sc, Color col) {
    c.save();
    c.translate(x, b);
    c.scale(sc);
    rect(0, -30, 64, 30, col);
    path(
      Path()
        ..moveTo(8, -30)
        ..arcToPoint(const Offset(56, -30), radius: const Radius.circular(24))
        ..close(),
      col,
    );
    rect(31, -64, 2, 12, col);
    rect(70, -80, 8, 80, col);
    rect(67, -62, 14, 4, col);
    poly([
      [70, -80],
      [74, -96],
      [78, -80],
    ], col);
    rect(-14, -60, 8, 60, col);
    rect(-17, -46, 14, 4, col);
    poly([
      [-14, -60],
      [-10, -74],
      [-6, -60],
    ], col);
    for (final wx in [12.0, 28.0, 44.0]) {
      rect(wx, -22, 7, 14, _window, rx: 3.5);
    }
    c.restore();
  }

  void fanous(
    double cx,
    double cy,
    double sc, {
    Color body = const Color(0xFFFFB238),
    Color metal = const Color(0xFFE9C168),
    bool glow = true,
  }) {
    stroke(
      Path()
        ..moveTo(cx, 0)
        ..lineTo(cx, cy - 12 * sc),
      metal,
    );
    c.save();
    c.translate(cx, cy);
    c.scale(sc);
    if (glow) {
      circle(0, 26, 36, body, op: .14);
      circle(0, 26, 24, body, op: .16);
    }
    poly([
      [-8, 0],
      [0, -12],
      [8, 0],
    ], metal);
    rect(-10, 0, 20, 4, metal);
    poly([
      [-9, 4],
      [9, 4],
      [15, 24],
      [9, 44],
      [-9, 44],
      [-15, 24],
    ], body);
    stroke(
      Path()
        ..moveTo(-9, 4)
        ..lineTo(-4, 24)
        ..lineTo(-9, 44)
        ..moveTo(9, 4)
        ..lineTo(4, 24)
        ..lineTo(9, 44)
        ..moveTo(-15, 24)
        ..lineTo(15, 24),
      metal,
      w: 2,
    );
    poly([
      [-9, 44],
      [9, 44],
      [6, 52],
      [-6, 52],
    ], metal);
    c.restore();
  }

  void bunting(double y, List<Color> cols, {double sag = 14}) {
    stroke(
      Path()
        ..moveTo(0, y)
        ..quadraticBezierTo(171, y + 2 * sag, 342, y),
      const Color(0xFFE9C168),
    );
    for (var i = 1; i < 12; i++) {
      final t = i / 12;
      final x = 342 * t;
      final yy = y + 2 * t * (1 - t) * 2 * sag;
      poly([
        [x - 8, yy],
        [x + 8, yy],
        [x, yy + 18],
      ], cols[i % cols.length]);
    }
  }

  void kahk(double x, double y, double r) {
    c.save();
    c.translate(x, y);
    c.scale(r / 24);
    ellipse(0, 8, 26, 14, k(0xB9793A));
    ellipse(0, 0, 26, 16, k(0xE0A85F));
    ellipse(0, -3, 19, 10, k(0xF1C77F));
    for (final d in const [
      [-9.0, -6.0, 1.8],
      [0.0, -9.0, 1.8],
      [9.0, -5.0, 1.8],
      [-2.0, -1.0, 1.5],
      [12.0, 2.0, 1.5],
      [-14.0, 1.0, 1.5],
    ]) {
      circle(d[0], d[1], d[2], Colors.white);
    }
    c.restore();
  }
}
