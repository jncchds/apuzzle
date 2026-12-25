import 'package:flutter/material.dart';

import 'haunt_model.dart';

/// The monsters' colors; their shapes tell them apart as well.
Color monsterColor(BuildContext context, int kind) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  return switch (kind) {
    hauntGhost => dark ? const Color(0xFFD5DBF7) : const Color(0xFF6877B8),
    hauntVampire => dark ? const Color(0xFFF2708A) : const Color(0xFFB02A48),
    _ => dark ? const Color(0xFF9CCB6B) : const Color(0xFF4C8A3A),
  };
}

/// A ghost (a sheet with a wavy hem), a vampire (a high collar, pointed
/// hairline and fangs) or a zombie (a square, stitched head).
class MonsterSymbol extends StatelessWidget {
  const MonsterSymbol({super.key, required this.kind, required this.size});

  final int kind;
  final double size;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _MonsterPainter(
      kind,
      monsterColor(context, kind),
      Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1B1B22) : Colors.white,
    ),
  );
}

class _MonsterPainter extends CustomPainter {
  _MonsterPainter(this.kind, this.color, this.cut);

  final int kind;
  final Color color;

  /// Eyes, mouths and other details, in a color that reads on [color].
  final Color cut;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width);
    final fill = Paint()..color = color;
    final hole = Paint()..color = cut;
    final line = Paint()
      ..color = cut
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.05
      ..strokeCap = StrokeCap.round;
    switch (kind) {
      case hauntGhost:
        final sheet = Path()
          ..moveTo(0.22, 0.84)
          ..lineTo(0.22, 0.42)
          ..arcToPoint(const Offset(0.78, 0.42), radius: const Radius.circular(0.28))
          ..lineTo(0.78, 0.84)
          ..quadraticBezierTo(0.687, 0.66, 0.593, 0.84)
          ..quadraticBezierTo(0.5, 0.66, 0.407, 0.84)
          ..quadraticBezierTo(0.313, 0.66, 0.22, 0.84)
          ..close();
        canvas.drawPath(sheet, fill);
        canvas.drawOval(Rect.fromCenter(center: const Offset(0.4, 0.42), width: 0.1, height: 0.15), hole);
        canvas.drawOval(Rect.fromCenter(center: const Offset(0.6, 0.42), width: 0.1, height: 0.15), hole);
      case hauntVampire:
        // The cape with its high collar, then the face cut out of it.
        final cape = Path()
          ..moveTo(0.13, 0.46)
          ..lineTo(0.5, 0.78)
          ..lineTo(0.87, 0.46)
          ..lineTo(0.94, 0.88)
          ..lineTo(0.06, 0.88)
          ..close();
        canvas.drawPath(cape, fill);
        final head = Path()..addOval(Rect.fromCenter(center: const Offset(0.5, 0.43), width: 0.54, height: 0.66));
        canvas.drawPath(head, fill);
        final face = Path()
          ..moveTo(0.31, 0.35)
          ..lineTo(0.4, 0.31)
          ..lineTo(0.5, 0.42)
          ..lineTo(0.6, 0.31)
          ..lineTo(0.69, 0.35)
          ..quadraticBezierTo(0.72, 0.62, 0.5, 0.7)
          ..quadraticBezierTo(0.28, 0.62, 0.31, 0.35)
          ..close();
        canvas.drawPath(face, hole);
        canvas.drawCircle(const Offset(0.41, 0.46), 0.035, fill);
        canvas.drawCircle(const Offset(0.59, 0.46), 0.035, fill);
        final fangs = Path()
          ..moveTo(0.4, 0.555)
          ..lineTo(0.6, 0.555)
          ..lineTo(0.565, 0.64)
          ..lineTo(0.53, 0.565)
          ..lineTo(0.47, 0.565)
          ..lineTo(0.435, 0.64)
          ..close();
        canvas.drawPath(fangs, fill);
      default:
        // Ears and neck bolts, a square head, a flat fringe.
        canvas.drawRRect(RRect.fromLTRBR(0.12, 0.44, 0.88, 0.58, const Radius.circular(0.04)), fill);
        canvas.drawRRect(RRect.fromLTRBR(0.2, 0.16, 0.8, 0.84, const Radius.circular(0.08)), fill);
        final fringe = Path()
          ..moveTo(0.27, 0.3)
          ..lineTo(0.37, 0.24)
          ..lineTo(0.47, 0.3)
          ..lineTo(0.57, 0.24)
          ..lineTo(0.73, 0.3);
        canvas.drawPath(fringe, line);
        // One eye open, one crossed out.
        canvas.drawCircle(const Offset(0.37, 0.46), 0.075, hole);
        canvas.drawLine(const Offset(0.57, 0.4), const Offset(0.69, 0.52), line);
        canvas.drawLine(const Offset(0.69, 0.4), const Offset(0.57, 0.52), line);
        canvas.drawLine(const Offset(0.32, 0.68), const Offset(0.68, 0.68), line);
        for (final x in const [0.41, 0.5, 0.59]) {
          canvas.drawLine(Offset(x, 0.63), Offset(x, 0.73), line);
        }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MonsterPainter old) => old.kind != kind || old.color != color || old.cut != cut;
}

/// A mirror from corner to corner: `/` ([slash]) or `\`.
class MirrorSymbol extends StatelessWidget {
  const MirrorSymbol({super.key, required this.slash, required this.size});

  final bool slash;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CustomPaint(
      size: Size.square(size),
      painter: _MirrorPainter(slash, scheme.onSurface.withValues(alpha: 0.75), scheme.surfaceContainerLowest),
    );
  }
}

class _MirrorPainter extends CustomPainter {
  _MirrorPainter(this.slash, this.color, this.shine);

  final bool slash;
  final Color color;
  final Color shine;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, a = w * 0.14, b = w * 0.86;
    final from = Offset(a, slash ? b : a), to = Offset(b, slash ? a : b);
    Paint line(Color c, double width) => Paint()
      ..color = c
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(from, to, line(color, w * 0.13));
    canvas.drawLine(from, to, line(shine, w * 0.045));
  }

  @override
  bool shouldRepaint(_MirrorPainter old) => old.slash != slash || old.color != color || old.shine != shine;
}
