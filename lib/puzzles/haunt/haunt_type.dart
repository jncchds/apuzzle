import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/day.dart';
import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/tutorial.dart';
import '../../core/value_grid.dart';
import '../../l10n/l10n.dart';
import '../../ui/board/cell_grid_board.dart';
import 'haunt_explain.dart';
import 'haunt_generator.dart';
import 'haunt_model.dart';
import 'haunt_symbols.dart';
import 'haunt_tutorial.dart';

/// Haunt: ghosts, vampires and zombies in a maze of mirrors, counted from
/// the edges.
class HauntType extends ValueGridType<HauntPuzzle> {
  const HauntType();

  @override
  String get id => 'haunt';
  @override
  String name(AppLocalizations l) => l.hauntName;
  @override
  String tagline(AppLocalizations l) => l.hauntTagline;
  @override
  IconData get icon => Icons.castle_rounded;
  @override
  Color get accent => const Color(0xFF7E6BC4);

  @override
  String rulesText(AppLocalizations l) => l.hauntRules;

  @override
  List<TutorialStep> tutorial() => hauntTutorial;
  @override
  List<TutorialStep> strategies() => hauntStrategies;

  @override
  List<GridSize> get sizes => const [
    GridSize.square(4),
    GridSize.square(5),
    GridSize.square(6),
    GridSize.square(7),
    GridSize.square(8),
  ];
  @override
  GridSize get defaultSize => const GridSize.square(6);
  @override
  GridSize dailySize(Difficulty difficulty) => switch (difficulty) {
    Difficulty.easy => const GridSize.square(5),
    Difficulty.medium => const GridSize.square(6),
    _ => const GridSize.square(7),
  };
  @override
  Day get dailySince => const Day(2026, 12, 26);

  @override
  List<ValueSpec> get values => [
    for (final (v, label) in const [(hauntGhost, 'ghost'), (hauntVampire, 'vampire'), (hauntZombie, 'zombie')])
      ValueSpec.custom(
        (context, size) => MonsterSymbol(kind: v, size: size),
        label: label,
      ),
    ValueSpec.custom((context, size) => const SizedBox.shrink(), label: 'mirror'),
  ];

  /// Mirrors are part of the board, never a choice.
  @override
  List<ValueSpec> valuesFor(HauntPuzzle puzzle) => values.sublist(0, hauntKinds);

  @override
  bool get supportsPencil => true;
  @override
  bool get showLockIcon => false;

  @override
  HauntPuzzle generate(GenParams params) => generateHaunt(params);

  List<int> _values(ValueGrid s) => [for (final c in s.cells) c.value ?? -1];

  @override
  bool isSolved(HauntPuzzle puzzle, ValueGrid state) => state.isFull && hauntConflicts(puzzle, _values(state)).isEmpty;

  @override
  Set<Pos> conflicts(HauntPuzzle puzzle, ValueGrid state) => {
    for (final i in hauntConflicts(puzzle, _values(state))) puzzle.size.pos(i),
  };

  /// Pencils into every empty cell the monsters that the numbers through it
  /// and the totals still allow, looking at one number at a time and only at
  /// the monsters placed so far. Cells with marks only lose some.
  @override
  ValueGrid markForbidden(HauntPuzzle puzzle, ValueGrid state) {
    final allowed = hauntAllowed(puzzle, _values(state));
    return ValueGrid(state.size, [
      for (var i = 0; i < state.cells.length; i++)
        if (state.cells[i] case final c when c.value == null)
          CellValue(marks: _narrowed(c.marks, allowed[i]))
        else
          state.cells[i],
    ]);
  }

  static Set<int> _narrowed(Set<int> marks, Set<int> allowed) {
    if (marks.isEmpty) return allowed;
    final both = marks.intersection(allowed);
    return both.isEmpty ? marks : both;
  }

  @override
  Color? cellColorIn(BuildContext context, HauntPuzzle puzzle, ValueGrid state, Pos pos, CellValue cell) {
    final theme = Theme.of(context), scheme = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    if (puzzle.isMirror(puzzle.size.index(pos))) return scheme.surfaceContainerLow;
    final v = cell.value;
    if (v == null) return null;
    return Color.lerp(scheme.surfaceContainerHighest, monsterColor(context, v), dark ? 0.16 : 0.14);
  }

  @override
  Widget buildValue(BuildContext context, HauntPuzzle puzzle, ValueGrid state, Pos pos, CellValue cell, double size) {
    final i = puzzle.size.index(pos);
    if (puzzle.isMirror(i)) return MirrorSymbol(slash: puzzle.mirrors[i] == hauntSlash, size: size);
    return MonsterSymbol(kind: cell.value!, size: size);
  }

  @override
  (double, double) header(HauntPuzzle puzzle) => (_band, _band);

  /// Below the numbers there is room for the totals.
  @override
  (double, double) footer(HauntPuzzle puzzle) => (_band, _band + 0.85);

  static const double _band = 0.72;

  @override
  List<Widget> buildOverlayIn(BuildContext context, HauntPuzzle puzzle, ValueGrid state, BoardMetrics m) {
    final values = _values(state);
    final style = Theme.of(context).textTheme.titleMedium!.copyWith(
      fontSize: m.cell * 0.42,
      height: 1,
      fontWeight: FontWeight.w700,
    );
    return [
      Positioned(
        left: 0,
        width: m.outerWidth,
        top: m.height + m.cell * (_band + 0.1),
        height: m.cell * 0.75,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var v = 0; v < hauntKinds; v++) ...[
                if (v > 0) SizedBox(width: m.cell * 0.45),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: values.where((x) => x == v).length == puzzle.totals[v] ? 0.3 : 1,
                  child: Row(
                    children: [
                      MonsterSymbol(kind: v, size: m.cell * 0.72),
                      SizedBox(width: m.cell * 0.08),
                      Text('${puzzle.totals[v]}', style: style),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ];
  }

  @override
  List<Widget> buildFront(BuildContext context, HauntPuzzle puzzle, ValueGrid state, BoardMetrics m) => [
    Positioned.fill(
      key: const ValueKey('sights'),
      child: _Sights(puzzle: puzzle, values: _values(state), m: m),
    ),
  ];

  @override
  bool get canExplain => true;

  @override
  Explanation? explain(HauntPuzzle puzzle, ValueGrid state, {Set<int> prefer = const {}}) =>
      explainStep(const HauntExplainer(), puzzle, state, prefer: prefer);

  @override
  Map<String, dynamic> encodePuzzle(HauntPuzzle puzzle) => puzzle.toJson();
  @override
  HauntPuzzle decodePuzzle(Map<String, dynamic> json) => HauntPuzzle.fromJson(json);
}

/// The numbers round the board. A tap on one shows its sight line (another
/// tap hides it): solid as far as it looks directly, dashed after a mirror.
class _Sights extends StatefulWidget {
  const _Sights({required this.puzzle, required this.values, required this.m});

  final HauntPuzzle puzzle;
  final List<int> values;
  final BoardMetrics m;

  @override
  State<_Sights> createState() => _SightsState();
}

class _SightsState extends State<_Sights> {
  int? _picked;

  @override
  void didUpdateWidget(_Sights old) {
    super.didUpdateWidget(old);
    if (old.puzzle != widget.puzzle) _picked = null;
  }

  Rect _rect(int slot) {
    final m = widget.m, geo = widget.puzzle.geo;
    final cell = m.rectOf(widget.puzzle.size.pos(geo.cellOf(slot)));
    return switch (geo.sideOf(slot)) {
      0 => Rect.fromLTWH(cell.left, 0, m.cell, m.oy),
      1 => Rect.fromLTWH(cell.left, cell.bottom, m.cell, m.cell * HauntType._band),
      2 => Rect.fromLTWH(0, cell.top, m.ox, m.cell),
      _ => Rect.fromLTWH(cell.right, cell.top, m.ex, m.cell),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context), scheme = theme.colorScheme;
    final p = widget.puzzle, m = widget.m, geo = p.geo, picked = _picked;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (picked != null)
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _SightPainter(
                  points: [
                    _rect(picked).center,
                    for (final i in geo.sights[picked].path) m.center(p.size.pos(i)),
                    _rect(geo.sights[picked].exit).center,
                  ],
                  direct: _direct(geo.sights[picked]),
                  color: scheme.primary.withValues(alpha: 0.6),
                  width: max(2, m.cell * 0.07),
                  inset: m.cell * 0.26,
                ),
              ),
            ),
          ),
        for (var s = 0; s < geo.slots; s++)
          Positioned.fromRect(
            rect: _rect(s),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _picked = picked == s ? null : s),
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  width: m.cell * 0.56,
                  height: m.cell * 0.56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: scheme.primaryContainer.withValues(alpha: picked == s ? 1 : 0),
                  ),
                  child: Text(
                    '${p.counts[s]}',
                    style: theme.textTheme.bodyLarge!.copyWith(
                      fontSize: m.cell * 0.4,
                      height: 1,
                      fontWeight: FontWeight.w700,
                      color: (picked == s ? scheme.onPrimaryContainer : scheme.onSurface).withValues(
                        alpha: _met(s) ? 0.3 : 0.95,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  /// The point of the way (0 is the number) that is the last one looked at
  /// directly: the first mirror, or the end.
  int _direct(HauntSight sight) {
    final mirror = sight.path.indexWhere(widget.puzzle.isMirror);
    return (mirror < 0 ? sight.path.length : mirror) + 1;
  }

  /// Every cell in sight is filled and the number is right.
  bool _met(int slot) =>
      widget.puzzle.geo.sights[slot].cells.every((i) => widget.values[i] >= 0) &&
      widget.puzzle.geo.seen(slot, widget.values) == widget.puzzle.counts[slot];
}

class _SightPainter extends CustomPainter {
  _SightPainter({
    required this.points,
    required this.direct,
    required this.color,
    required this.width,
    required this.inset,
  });

  /// From the number to the slot where the way leaves.
  final List<Offset> points;

  /// The last point looked at directly.
  final int direct;
  final Color color;
  final double width;

  /// How far the line stays off the middle of the first and last point.
  final double inset;

  @override
  void paint(Canvas canvas, Size size) {
    final pts = List.of(points);
    Offset toward(Offset a, Offset b) => a + (b - a) / (b - a).distance * inset;
    pts[0] = toward(points[0], points[1]);
    final n = pts.length;
    pts[n - 1] = toward(points[n - 1], points[n - 2]);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final last = min(direct, n - 1);
    final solid = Path()..moveTo(pts[0].dx, pts[0].dy);
    for (var k = 1; k <= last; k++) {
      solid.lineTo(pts[k].dx, pts[k].dy);
    }
    canvas.drawPath(solid, paint);
    if (last < n - 1) {
      final rest = Path()..moveTo(pts[last].dx, pts[last].dy);
      for (var k = last + 1; k < n; k++) {
        rest.lineTo(pts[k].dx, pts[k].dy);
      }
      final dash = width * 1.8, step = width * 4.2;
      for (final metric in rest.computeMetrics()) {
        for (var at = step - dash; at < metric.length; at += step) {
          canvas.drawPath(metric.extractPath(at, min(at + dash, metric.length)), paint);
        }
      }
    }
    // An arrow head where the way leaves.
    final d = (pts[n - 1] - pts[n - 2]) / (pts[n - 1] - pts[n - 2]).distance * width * 2.4;
    final side = Offset(-d.dy, d.dx) * 0.8;
    final tip = pts[n - 1];
    canvas.drawPath(
      Path()
        ..moveTo(tip.dx - d.dx + side.dx, tip.dy - d.dy + side.dy)
        ..lineTo(tip.dx, tip.dy)
        ..lineTo(tip.dx - d.dx - side.dx, tip.dy - d.dy - side.dy),
      paint,
    );
  }

  @override
  bool shouldRepaint(_SightPainter old) =>
      old.color != color ||
      old.width != width ||
      old.direct != direct ||
      old.points.length != points.length ||
      [for (var k = 0; k < points.length; k++) old.points[k] == points[k]].contains(false);
}
