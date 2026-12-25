import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/day.dart';
import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/puzzle_type.dart';
import '../../core/tutorial.dart';
import '../../core/value_grid.dart';
import '../../l10n/l10n.dart';
import '../../ui/board/cell_grid_board.dart';
import 'dots_explain.dart';
import 'dots_generator.dart';
import 'dots_model.dart';
import 'dots_tutorial.dart';

/// A Latin square where dots between neighbouring cells mark every pair of
/// numbers that are one apart (hollow) or double (filled).
class DotsType extends ValueGridType<DotsPuzzle> {
  const DotsType();

  @override
  String get id => 'dots';
  @override
  String name(AppLocalizations l) => l.dotsName;
  @override
  String tagline(AppLocalizations l) => l.dotsTagline;
  @override
  IconData get icon => Icons.commit_rounded;
  @override
  Color get accent => const Color(0xFFE6A0C4);

  @override
  String rulesText(AppLocalizations l) => l.dotsRules;

  @override
  List<TutorialStep> tutorial() => dotsTutorial;
  @override
  List<TutorialStep> strategies() => dotsStrategies;

  @override
  List<GridSize> get sizes => [for (var n = 4; n <= 9; n++) GridSize.square(n)];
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
  InputMode get defaultInputMode => InputMode.palette;
  @override
  bool get supportsModeSwitch => false;
  @override
  bool get supportsPencil => true;
  @override
  bool get highlightSameValue => true;
  @override
  bool get highlightPeers => true;
  @override
  bool get showLockIcon => false;

  /// Room between cells for the dots.
  @override
  double get gapRatio => 0.18;

  static const _all = [
    ValueSpec.text('1'), ValueSpec.text('2'), ValueSpec.text('3'), //
    ValueSpec.text('4'), ValueSpec.text('5'), ValueSpec.text('6'),
    ValueSpec.text('7'), ValueSpec.text('8'), ValueSpec.text('9'),
  ];

  @override
  List<ValueSpec> get values => _all;

  @override
  List<ValueSpec> valuesFor(DotsPuzzle puzzle) => _all.sublist(0, puzzle.n);

  @override
  Iterable<Pos> markPeers(DotsPuzzle puzzle, Pos pos) => [
    for (var k = 0; k < puzzle.n; k++) ...[if (k != pos.c) Pos(pos.r, k), if (k != pos.r) Pos(k, pos.c)],
  ];

  @override
  Widget buildValue(BuildContext context, DotsPuzzle puzzle, ValueGrid state, Pos pos, CellValue cell, double size) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      '${cell.value! + 1}',
      style: TextStyle(
        fontSize: size * 0.55,
        height: 1,
        fontWeight: cell.given ? FontWeight.w800 : FontWeight.w500,
        color: cell.given ? scheme.onSurface : (dark ? const Color(0xFF7CB6FF) : const Color(0xFF1F63D6)),
      ),
    );
  }

  @override
  DotsPuzzle generate(GenParams params) => generateDots(params);

  @override
  bool isSolved(DotsPuzzle puzzle, ValueGrid state) => state.isFull && dotsConflicts(puzzle, state.toFlat()).isEmpty;

  @override
  Set<Pos> conflicts(DotsPuzzle puzzle, ValueGrid state) => {
    for (final i in dotsConflicts(puzzle, state.toFlat())) puzzle.size.pos(i),
  };

  @override
  List<Widget> buildOverlayIn(BuildContext context, DotsPuzzle puzzle, ValueGrid state, BoardMetrics m) => [
    Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(
          painter: _DotsPainter(puzzle, state.toFlat(), m, Theme.of(context).colorScheme),
        ),
      ),
    ),
  ];

  @override
  bool get canExplain => true;

  @override
  Explanation? explain(DotsPuzzle puzzle, ValueGrid state, {Set<int> prefer = const {}}) =>
      explainStep(const DotsExplainer(), puzzle, state, prefer: prefer);

  @override
  Map<String, dynamic> encodePuzzle(DotsPuzzle puzzle) => puzzle.toJson();
  @override
  DotsPuzzle decodePuzzle(Map<String, dynamic> json) => DotsPuzzle.fromJson(json);
}

/// The dots on the borders between their cells: a ring or a disc. A dot whose
/// two numbers agree with it fades.
class _DotsPainter extends CustomPainter {
  _DotsPainter(this.puzzle, this.grid, this.m, this.scheme);

  final DotsPuzzle puzzle;
  final List<int> grid;
  final BoardMetrics m;
  final ColorScheme scheme;

  @override
  void paint(Canvas canvas, Size size) {
    final pos = puzzle.size.pos;
    final radius = m.cell * 0.13, stroke = (m.cell * 0.05).clamp(1.5, 4.0);
    for (final e in puzzle.edges) {
      if (e.kind == DotKind.none) continue;
      final at = (m.center(pos(e.a)) + m.center(pos(e.b))) / 2;
      final done = grid[e.a] >= 0 && grid[e.b] >= 0 && dotsFit(e.kind, grid[e.a], grid[e.b]);
      // Mixed with the background rather than see-through, so the cells'
      // corners don't show inside a ring.
      final ink = Color.lerp(scheme.surface, scheme.onSurface, done ? 0.35 : 0.9)!;
      canvas.drawCircle(at, radius, Paint()..color = e.kind == DotKind.filled ? ink : scheme.surface);
      if (e.kind == DotKind.filled) continue;
      canvas.drawCircle(
        at,
        radius - stroke / 2,
        Paint()
          ..color = ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke,
      );
    }
  }

  @override
  bool shouldRepaint(_DotsPainter old) =>
      old.puzzle != puzzle || old.m.cell != m.cell || old.scheme != scheme || !listEquals(old.grid, grid);
}
