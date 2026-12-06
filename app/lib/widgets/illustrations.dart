import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ProofGrain extends StatelessWidget {
  const ProofGrain({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        child,
        IgnorePointer(
          child: CustomPaint(painter: _GrainPainter()),
        ),
      ],
    );
  }
}

class _GrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(17);
    final dot = Paint()..color = ProofColors.ink.withValues(alpha: 0.026);
    for (var i = 0; i < 900; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      canvas.drawCircle(
        Offset(x, y),
        0.45 + random.nextDouble() * 0.9,
        dot,
      );
    }
    final fibre = Paint()
      ..color = ProofColors.ink.withValues(alpha: 0.018)
      ..strokeWidth = 0.7;
    for (var i = 0; i < 35; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      canvas.drawLine(
        Offset(x, y),
        Offset(x + 5 + random.nextDouble() * 18, y - 1),
        fibre,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class StarterJar extends StatelessWidget {
  const StarterJar({
    super.key,
    this.width = 176,
    this.height = 226,
    this.health = 86,
    this.animate = true,
  });

  final double width;
  final double height;
  final int health;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final jar = CustomPaint(
      size: Size(width, height),
      painter: _StarterJarPainter(health: health),
    );
    if (!animate) return jar;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.94, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.scale(scale: value, child: child);
      },
      child: jar,
    );
  }
}

class _StarterJarPainter extends CustomPainter {
  const _StarterJarPainter({required this.health});

  final int health;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final shadow = Paint()
      ..color = ProofColors.ink.withValues(alpha: 0.13)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.94),
        width: w * 0.54,
        height: h * 0.08,
      ),
      shadow,
    );

    final jar = Path()
      ..moveTo(w * 0.24, h * 0.24)
      ..lineTo(w * 0.76, h * 0.24)
      ..quadraticBezierTo(w * 0.85, h * 0.26, w * 0.85, h * 0.38)
      ..lineTo(w * 0.85, h * 0.84)
      ..quadraticBezierTo(w * 0.85, h * 0.92, w * 0.75, h * 0.92)
      ..lineTo(w * 0.25, h * 0.92)
      ..quadraticBezierTo(w * 0.15, h * 0.92, w * 0.15, h * 0.84)
      ..lineTo(w * 0.15, h * 0.38)
      ..quadraticBezierTo(w * 0.15, h * 0.26, w * 0.24, h * 0.24)
      ..close();

    final glass = Paint()
      ..shader = uiGradient(
        Rect.fromLTWH(0, 0, w, h),
        [
          ProofColors.paper.withValues(alpha: 0.86),
          ProofColors.proofSoft.withValues(alpha: 0.46),
          ProofColors.paper.withValues(alpha: 0.74),
        ],
        [0, 0.55, 1],
      );
    canvas.drawPath(jar, glass);

    final starter = Path()
      ..moveTo(w * 0.16, h * 0.49)
      ..cubicTo(
        w * 0.27,
        h * 0.40,
        w * 0.36,
        h * 0.50,
        w * 0.46,
        h * 0.44,
      )
      ..cubicTo(
        w * 0.58,
        h * 0.37,
        w * 0.68,
        h * 0.47,
        w * 0.84,
        h * 0.42,
      )
      ..lineTo(w * 0.84, h * 0.83)
      ..quadraticBezierTo(w * 0.84, h * 0.91, w * 0.74, h * 0.91)
      ..lineTo(w * 0.26, h * 0.91)
      ..quadraticBezierTo(w * 0.16, h * 0.91, w * 0.16, h * 0.83)
      ..close();
    final starterPaint = Paint()
      ..shader = uiGradient(
        Rect.fromLTWH(w * 0.15, h * 0.4, w * 0.7, h * 0.5),
        [
          ProofColors.butterSoft,
          ProofColors.butter.withValues(alpha: 0.95),
          ProofColors.crustSoft,
        ],
        [0, 0.58, 1],
      );
    canvas.drawPath(starter, starterPaint);

    final random = math.Random(9 + health);
    final bubble = Paint()..color = ProofColors.paper.withValues(alpha: 0.62);
    for (var i = 0; i < 18; i++) {
      final x = w * (0.2 + random.nextDouble() * 0.6);
      final y = h * (0.45 + random.nextDouble() * 0.42);
      final r = w * (0.008 + random.nextDouble() * 0.022);
      canvas.drawCircle(Offset(x, y), r, bubble);
    }
    final smallBubble = Paint()..color = ProofColors.crustDeep.withValues(alpha: 0.18);
    for (var i = 0; i < 24; i++) {
      final x = w * (0.2 + random.nextDouble() * 0.6);
      final y = h * (0.46 + random.nextDouble() * 0.4);
      canvas.drawCircle(
        Offset(x, y),
        w * (0.004 + random.nextDouble() * 0.009),
        smallBubble,
      );
    }

    final labelRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.28, h * 0.62, w * 0.44, h * 0.17),
      Radius.circular(w * 0.018),
    );
    canvas.drawRRect(
      labelRect,
      Paint()..color = ProofColors.paper.withValues(alpha: 0.94),
    );
    _text(
      canvas,
      'DOUGHLENE',
      Offset(w * 0.5, h * 0.685),
      w * 0.045,
      ProofColors.proof,
      weight: FontWeight.w500,
      letterSpacing: 1.5,
    );
    _text(
      canvas,
      '100% HYDRATION',
      Offset(w * 0.5, h * 0.735),
      w * 0.029,
      ProofColors.muted,
      letterSpacing: 0.6,
    );

    final highlight = Paint()
      ..color = ProofColors.paper.withValues(alpha: 0.52)
      ..strokeWidth = w * 0.018
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.22, h * 0.35),
      Offset(w * 0.22, h * 0.79),
      highlight,
    );

    final outline = Paint()
      ..color = ProofColors.proof.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    canvas.drawPath(jar, outline);

    final cloth = Path()
      ..moveTo(w * 0.26, h * 0.25)
      ..quadraticBezierTo(w * 0.5, h * 0.17, w * 0.74, h * 0.25)
      ..lineTo(w * 0.7, h * 0.1)
      ..quadraticBezierTo(w * 0.5, h * 0.03, w * 0.3, h * 0.1)
      ..close();
    canvas.drawPath(cloth, Paint()..color = ProofColors.proof);
    final clothLine = Paint()
      ..color = ProofColors.proofDeep.withValues(alpha: 0.55)
      ..strokeWidth = 1;
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.32, h * 0.16)
        ..quadraticBezierTo(w * 0.5, h * 0.1, w * 0.68, h * 0.16),
      clothLine,
    );

    final band = Paint()
      ..color = ProofColors.crust
      ..strokeWidth = w * 0.022;
    canvas.drawLine(
      Offset(w * 0.24, h * 0.255),
      Offset(w * 0.76, h * 0.255),
      band,
    );
  }

  void _text(
    Canvas canvas,
    String text,
    Offset center,
    double size,
    Color color, {
    FontWeight weight = FontWeight.w400,
    double letterSpacing = 0,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'DMMono',
          fontSize: size,
          fontWeight: weight,
          letterSpacing: letterSpacing,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      Offset(center.dx - painter.width / 2, center.dy - painter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant _StarterJarPainter oldDelegate) {
    return oldDelegate.health != health;
  }
}

Shader uiGradient(Rect rect, List<Color> colors, List<double> stops) {
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: colors,
    stops: stops,
  ).createShader(rect);
}

class BreadPortrait extends StatelessWidget {
  const BreadPortrait({
    super.key,
    this.seed = 1,
    this.width = 190,
    this.height = 140,
    this.showCrumb = false,
  });

  final int seed;
  final double width;
  final double height;
  final bool showCrumb;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _BreadPainter(seed: seed, showCrumb: showCrumb),
    );
  }
}

class _BreadPainter extends CustomPainter {
  const _BreadPainter({required this.seed, required this.showCrumb});

  final int seed;
  final bool showCrumb;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final random = math.Random(seed * 31 + 4);

    final shadow = Paint()
      ..color = ProofColors.ink.withValues(alpha: 0.14)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.83),
        width: w * 0.72,
        height: h * 0.12,
      ),
      shadow,
    );

    final loaf = Path()
      ..moveTo(w * 0.12, h * 0.64)
      ..cubicTo(w * 0.1, h * 0.31, w * 0.28, h * 0.16, w * 0.5, h * 0.15)
      ..cubicTo(w * 0.74, h * 0.15, w * 0.91, h * 0.35, w * 0.88, h * 0.64)
      ..cubicTo(w * 0.85, h * 0.82, w * 0.67, h * 0.87, w * 0.5, h * 0.86)
      ..cubicTo(w * 0.3, h * 0.87, w * 0.14, h * 0.81, w * 0.12, h * 0.64)
      ..close();

    final crust = Paint()
      ..shader = uiGradient(
        Rect.fromLTWH(w * 0.1, h * 0.14, w * 0.8, h * 0.72),
        [
          const Color(0xFFD18A54),
          ProofColors.crust,
          ProofColors.crustDeep,
        ],
        [0, 0.56, 1],
      );
    canvas.drawPath(loaf, crust);

    final flour = Paint()..color = ProofColors.paper.withValues(alpha: 0.28);
    for (var i = 0; i < 44; i++) {
      final x = w * (0.17 + random.nextDouble() * 0.66);
      final y = h * (0.2 + random.nextDouble() * 0.58);
      canvas.drawCircle(Offset(x, y), 0.6 + random.nextDouble() * 1.2, flour);
    }

    final score = Paint()
      ..color = ProofColors.butterSoft.withValues(alpha: 0.96)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.023
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      final offset = (i - 1) * w * 0.16;
      final path = Path()
        ..moveTo(w * 0.3 + offset, h * 0.62)
        ..quadraticBezierTo(
          w * 0.44 + offset,
          h * 0.32,
          w * 0.6 + offset,
          h * 0.55,
        );
      canvas.drawPath(path, score);
    }

    if (seed >= 3) {
      final seedPaint = Paint()..color = ProofColors.ink.withValues(alpha: 0.45);
      for (var i = 0; i < 18; i++) {
        final x = w * (0.2 + random.nextDouble() * 0.6);
        final y = h * (0.25 + random.nextDouble() * 0.5);
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(x, y),
            width: 2.1,
            height: 1.2,
          ),
          seedPaint,
        );
      }
    }

    final highlight = Paint()
      ..color = ProofColors.paper.withValues(alpha: 0.18)
      ..strokeWidth = w * 0.012
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromLTWH(w * 0.2, h * 0.2, w * 0.6, h * 0.55),
      math.pi * 1.08,
      math.pi * 0.45,
      false,
      highlight,
    );

    if (showCrumb) {
      final slice = Rect.fromCenter(
        center: Offset(w * 0.72, h * 0.58),
        width: w * 0.32,
        height: h * 0.46,
      );
      final crumb = Paint()..color = ProofColors.butterSoft;
      canvas.drawOval(slice, crumb);
      canvas.drawOval(
        slice,
        Paint()
          ..color = ProofColors.crustDeep.withValues(alpha: 0.75)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      final hole = Paint()..color = ProofColors.paper;
      for (var i = 0; i < 10; i++) {
        final x = slice.left + 8 + random.nextDouble() * (slice.width - 16);
        final y = slice.top + 8 + random.nextDouble() * (slice.height - 16);
        canvas.drawCircle(
          Offset(x, y),
          1.5 + random.nextDouble() * 4.5,
          hole,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BreadPainter oldDelegate) {
    return oldDelegate.seed != seed || oldDelegate.showCrumb != showCrumb;
  }
}

class CrumbSlice extends StatelessWidget {
  const CrumbSlice({super.key, this.seed = 1, this.size = 160});

  final int seed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _CrumbPainter(seed: seed),
    );
  }
}

class _CrumbPainter extends CustomPainter {
  const _CrumbPainter({required this.seed});

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final random = math.Random(seed * 17 + 8);
    final crumb = Rect.fromCircle(center: Offset(w * 0.5, h * 0.52), radius: w * 0.39);
    canvas.drawOval(crumb, Paint()..color = ProofColors.butterSoft);
    canvas.drawOval(
      crumb,
      Paint()
        ..color = ProofColors.crust
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.035,
    );
    final hole = Paint()..color = ProofColors.paper.withValues(alpha: 0.95);
    for (var i = 0; i < 24; i++) {
      final angle = random.nextDouble() * math.pi * 2;
      final distance = math.sqrt(random.nextDouble()) * w * 0.33;
      final x = w * 0.5 + math.cos(angle) * distance;
      final y = h * 0.52 + math.sin(angle) * distance * 0.92;
      canvas.drawCircle(
        Offset(x, y),
        w * (0.008 + random.nextDouble() * 0.035),
        hole,
      );
    }
    final crustGrain = Paint()..color = ProofColors.crustDeep.withValues(alpha: 0.35);
    for (var i = 0; i < 18; i++) {
      final angle = random.nextDouble() * math.pi * 2;
      final x = w * 0.5 + math.cos(angle) * w * 0.39;
      final y = h * 0.52 + math.sin(angle) * w * 0.39;
      canvas.drawCircle(Offset(x, y), 0.8 + random.nextDouble(), crustGrain);
    }
  }

  @override
  bool shouldRepaint(covariant _CrumbPainter oldDelegate) {
    return oldDelegate.seed != seed;
  }
}

class ArticleGlyph extends StatelessWidget {
  const ArticleGlyph({
    super.key,
    required this.accent,
    required this.background,
    this.variant = 0,
    this.size = 84,
  });

  final Color accent;
  final Color background;
  final int variant;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.26),
      ),
      child: CustomPaint(
        painter: _GlyphPainter(accent: accent, variant: variant),
      ),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  const _GlyphPainter({required this.accent, required this.variant});

  final Color accent;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.045
      ..strokeCap = StrokeCap.round;
    final fill = Paint()..color = accent.withValues(alpha: 0.16);

    if (variant % 3 == 0) {
      canvas.drawCircle(Offset(w * 0.5, h * 0.48), w * 0.22, fill);
      canvas.drawArc(
        Rect.fromCircle(center: Offset(w * 0.5, h * 0.48), radius: w * 0.31),
        math.pi * 0.9,
        math.pi * 1.2,
        false,
        paint,
      );
      canvas.drawLine(
        Offset(w * 0.22, h * 0.72),
        Offset(w * 0.78, h * 0.72),
        paint,
      );
    } else if (variant % 3 == 1) {
      final path = Path()
        ..moveTo(w * 0.18, h * 0.68)
        ..quadraticBezierTo(w * 0.38, h * 0.12, w * 0.56, h * 0.52)
        ..quadraticBezierTo(w * 0.7, h * 0.8, w * 0.84, h * 0.26);
      canvas.drawPath(path, paint);
      canvas.drawCircle(Offset(w * 0.7, h * 0.3), w * 0.07, fill);
    } else {
      for (var i = 0; i < 5; i++) {
        final x = w * (0.22 + i * 0.14);
        canvas.drawLine(
          Offset(x, h * 0.24),
          Offset(x, h * (0.4 + (i % 2) * 0.22)),
          paint,
        );
      }
      canvas.drawCircle(Offset(w * 0.5, h * 0.58), w * 0.19, fill);
    }
  }

  @override
  bool shouldRepaint(covariant _GlyphPainter oldDelegate) {
    return oldDelegate.accent != accent || oldDelegate.variant != variant;
  }
}
