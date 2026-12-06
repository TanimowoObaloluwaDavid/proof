import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ProofMark extends StatelessWidget {
  const ProofMark({
    super.key,
    this.size = 36,
    this.color = ProofColors.ink,
    this.background = ProofColors.butter,
  });

  final double size;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: Border.all(color: color, width: size >= 44 ? 1.4 : 1.1),
      ),
      child: CustomPaint(painter: _MarkPainter(color: color)),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.045
      ..strokeCap = StrokeCap.round;

    final cx = size.width / 2;
    final cy = size.height / 2;
    final loaf = Rect.fromCenter(
      center: Offset(cx, cy + size.height * 0.08),
      width: size.width * 0.48,
      height: size.height * 0.34,
    );
    canvas.drawOval(loaf, paint);

    final steam = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.035
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 3; i++) {
      final x = cx + (i - 1) * size.width * 0.13;
      final path = Path()
        ..moveTo(x, cy - size.height * 0.18)
        ..quadraticBezierTo(
          x + size.width * 0.06,
          cy - size.height * 0.25,
          x,
          cy - size.height * 0.32,
        );
      canvas.drawPath(path, steam);
    }

    final score = Path()
      ..moveTo(cx - size.width * 0.1, cy + size.height * 0.05)
      ..quadraticBezierTo(
        cx,
        cy - size.height * 0.02,
        cx + size.width * 0.11,
        cy + size.height * 0.07,
      );
    canvas.drawPath(score, paint..strokeWidth = size.width * 0.025);
  }

  @override
  bool shouldRepaint(covariant _MarkPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
