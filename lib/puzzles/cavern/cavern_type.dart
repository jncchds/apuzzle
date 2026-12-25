import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/day.dart';
import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/grid_graph.dart';
import '../../core/puzzle_type.dart';
import '../../core/tutorial.dart';
import '../../core/value_grid.dart';
import '../../l10n/l10n.dart';
import '../../ui/board/cell_grid_board.dart';
import '../../ui/board/region_borders.dart';
import '../../ui/symbols.dart';
import 'cavern_explain.dart';
import 'cavern_generator.dart';
import 'cavern_model.dart';
import 'cavern_tutorial.dart';

/// Grotto: fill rock in from the edge so every number sees as many open cells
/// as it says. The outline of the open cells is drawn along: it starts round
/// the whole board and moves in with the rock.
class CavernType extends ValueGridType<CavernPuzzle> {
  const CavernType();

  static const rockLight = Color(0xFF6B5748);
  static const rockDark = Color(0xFF7D6757);
  static const outlineLight = Color(0xFFB4631C);
  static const outlineDark = Color(0xFFF2B36B);

  static bool _dark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
  static Color rockColor(BuildContext context) => _dark(context) ? rockDark : rockLight;

  @override
  String get id => 'cavern';
  @override
  String name(AppLocalizations l) => l.cavernName;
  @override
  String tagline(AppLocalizations l) => l.cavernTagline;
  @override
  IconData get icon => Icons.flashlight_on_rounded;
  @override
  Color get accent => const Color(0xFFD69A5B);

  @override
  String rulesText(AppLocalizations l) => l.cavernRules;

  @override
  List<TutorialStep> tutorial() => cavernTutorial;
  @override
  List<TutorialStep> strategies() => cavernStrategies;

  @override
  List<GridSize> get sizes => [for (var n = 5; n <= 10; n++) GridSize.square(n)];
  @override
  GridSize get defaultSize => const GridSize.square(7);
  @override
  GridSize dailySize(Difficulty difficulty) => switch (difficulty) {
    Difficulty.easy => const GridSize.square(6),
    Difficulty.medium => const GridSize.square(8),
    _ => const GridSize.square(9),
  };
  @override
  Day get dailySince => const Day(2026, 12, 26);
  @override
  double get minCellSize => 32;

  @override
  List<ValueSpec> get values => [
    ValueSpec.custom(
      (context, size) => Container(
        width: size * 0.7,
        height: size * 0.7,
        decoration: BoxDecoration(color: rockColor(context), borderRadius: BorderRadius.circular(size * 0.12)),
      ),
      label: 'rock',
    ),
    ValueSpec.custom((context, size) => DotSymbol(size: size), label: 'open'),
  ];

  @override
  bool get showLockIcon => false;
  @override
  double get gapRatio => 0.06;

  @override
  CavernPuzzle generate(GenParams params) => generateCavern(params);

  List<bool> _rock(ValueGrid s) => [for (final c in s.cells) c.value == cavernRock];

  /// A number is met once rock and edges close its view at its count; with
  /// no rock in view, only once every cell it sees is filled.
  bool _met(CavernPuzzle p, ValueGrid s, int i) {
    final rock = _rock(s);
    if (cavernSeen(p.n, i, (j) => !rock[j]) != p.clues[i]) return false;
    final rays = cavernRaysOf(p.n)[i];
    return rays.any((ray) => ray.any((j) => rock[j])) ||
        rays.every((ray) => ray.every((j) => s.cells[j].value != null));
  }

  @override
  Widget buildValue(BuildContext context, CavernPuzzle puzzle, ValueGrid state, Pos pos, CellValue cell, double size) {
    final i = puzzle.size.index(pos);
    final clue = puzzle.clues[i];
    if (clue == null) {
      if (cell.value == cavernRock) return const SizedBox.shrink();
      return super.buildValue(context, puzzle, state, pos, cell, size);
    }
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: _met(puzzle, state, i) ? 0.35 : 1,
      child: Text(
        '$clue',
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
          fontSize: size * (clue >= 10 ? 0.44 : 0.52),
          height: 1,
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }

  @override
  Color? cellColor(BuildContext context, CavernPuzzle puzzle, Pos pos, CellValue cell) =>
      cell.value == cavernRock ? rockColor(context) : null;

  /// Rock joined into one mass, and the outline of what is still open.
  @override
  List<Widget> buildOverlayIn(BuildContext context, CavernPuzzle puzzle, ValueGrid state, BoardMetrics m) {
    final rock = _rock(state);
    return [
      Positioned.fill(
        child: CustomPaint(painter: _RockPainter(m, rock, rockColor(context))),
      ),
      RegionBorders(
        metrics: m,
        split: (a, b) => rock[a] != rock[b],
        edge: (i) => !rock[i],
        color: _dark(context) ? outlineDark : outlineLight,
      ),
    ];
  }

  /// As much rock as the solution has, or every cell filled.
  @override
  bool isComplete(CavernPuzzle puzzle, ValueGrid state) =>
      state.isFull || state.cells.where((c) => c.value == cavernRock).length == puzzle.rockCount;

  @override
  bool isSolved(CavernPuzzle puzzle, ValueGrid state) => cavernConflicts(puzzle, _rock(state)).isEmpty;

  /// Before the board is complete only dotted cells count as open.
  @override
  Set<Pos> conflicts(CavernPuzzle puzzle, ValueGrid state) {
    final complete = isComplete(puzzle, state);
    return {
      for (final i in cavernConflicts(
        puzzle,
        _rock(state),
        open: complete ? null : [for (final c in state.cells) c.value == cavernOpen],
      ))
        puzzle.size.pos(i),
    };
  }

  /// Fixes a wrong entry, else fills in missing rock: dots are optional.
  @override
  HintResult<ValueGrid>? hint(CavernPuzzle puzzle, ValueGrid state) {
    final wrong = <int>[], missing = <int>[];
    for (var i = 0; i < state.cells.length; i++) {
      final v = state.cells[i].value;
      if (v != null && v != puzzle.solutionAt(i)) wrong.add(i);
      if (v == null && puzzle.rock[i]) missing.add(i);
    }
    final pool = wrong.isNotEmpty ? wrong : missing;
    if (pool.isEmpty) return null;
    final i = pool[Random().nextInt(pool.length)];
    final pos = puzzle.size.pos(i);
    return HintResult(state.set(pos, state.cells[i].withValue(puzzle.solutionAt(i))), {pos});
  }

  /// Dots every cell a number sees once rock and edges close its view at its
  /// count, and fills the cells rock cuts off from the numbers and dots.
  @override
  ValueGrid markForbidden(CavernPuzzle puzzle, ValueGrid state) {
    final n = puzzle.n;
    final rock = _rock(state);
    final dots = <int>{};
    for (var i = 0; i < n * n; i++) {
      if (puzzle.clues[i] == null || cavernSeen(n, i, (j) => !rock[j]) != puzzle.clues[i]) continue;
      for (final ray in cavernRaysOf(n)[i]) {
        dots.addAll(ray.takeWhile((j) => !rock[j]));
      }
    }
    final next = dotted(state, dots, cavernOpen);
    return dotted(next, [
      for (final part in components(orthNeighbors(n, n), (i) => !rock[i]))
        if (part.every((i) => next.cells[i].value == null)) ...part,
    ], cavernRock);
  }

  @override
  bool get canExplain => true;

  @override
  Explanation? explain(CavernPuzzle puzzle, ValueGrid state, {Set<int> prefer = const {}}) =>
      explainStep(const CavernExplainer(), puzzle, state, prefer: prefer);

  @override
  Map<String, dynamic> encodePuzzle(CavernPuzzle puzzle) => puzzle.toJson();
  @override
  CavernPuzzle decodePuzzle(Map<String, dynamic> json) => CavernPuzzle.fromJson(json);
}

/// Fills the gaps (and the tiles' rounded corners) between neighbouring rocks,
/// and paints over the tiles' thin borders so no seams show.
class _RockPainter extends CustomPainter {
  _RockPainter(this.m, this.rock, this.color);

  final BoardMetrics m;
  final List<bool> rock;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final border = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final corner = m.cell * 0.2;
    for (var r = 0; r < m.rows; r++) {
      for (var c = 0; c < m.cols; c++) {
        if (!rock[r * m.cols + c]) continue;
        final here = m.rectOf(Pos(r, c));
        canvas.drawRRect(RRect.fromRectAndRadius(here.deflate(0.8), Radius.circular(m.cell * 0.18)), border);
        final right = c + 1 < m.cols && rock[r * m.cols + c + 1];
        final down = r + 1 < m.rows && rock[(r + 1) * m.cols + c];
        if (right) {
          canvas.drawRect(
            Rect.fromLTRB(here.right - corner, here.top, here.right + m.gap + corner, here.bottom),
            paint,
          );
        }
        if (down) {
          canvas.drawRect(
            Rect.fromLTRB(here.left, here.bottom - corner, here.right, here.bottom + m.gap + corner),
            paint,
          );
        }
        if (right && down && rock[(r + 1) * m.cols + c + 1]) {
          canvas.drawRect(Rect.fromLTWH(here.right, here.bottom, m.gap, m.gap).inflate(1), paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_RockPainter old) => true;
}
