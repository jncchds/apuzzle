import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/day.dart';
import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/game_controller.dart';
import '../../core/grid.dart';
import '../../core/puzzle_type.dart';
import '../../core/tutorial.dart';
import '../../core/value_grid.dart';
import '../../l10n/l10n.dart';
import '../../ui/symbols.dart';
import 'nines_explain.dart';
import 'nines_generator.dart';
import 'nines_model.dart';
import 'nines_tutorial.dart';

/// Moss: shade cells so every number counts the shaded cells around it.
class NinesType extends ValueGridType<NinesPuzzle> {
  const NinesType();

  static const shadeLight = Color(0xFF47682F);
  static const shadeDark = Color(0xFF6F9A4C);

  static Color shadeColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? shadeDark : shadeLight;

  @override
  String get id => 'nines';
  @override
  String name(AppLocalizations l) => l.ninesName;
  @override
  String tagline(AppLocalizations l) => l.ninesTagline;
  @override
  IconData get icon => Icons.grass_rounded;
  @override
  Color get accent => const Color(0xFF9CC069);

  @override
  String rulesText(AppLocalizations l) => l.ninesRules;

  @override
  List<TutorialStep> tutorial() => ninesTutorial;
  @override
  List<TutorialStep> strategies() => ninesStrategies;

  @override
  List<GridSize> get sizes => [for (var n = 5; n <= 10; n++) GridSize.square(n)];
  @override
  GridSize get defaultSize => const GridSize.square(7);
  @override
  GridSize dailySize(Difficulty difficulty) => switch (difficulty) {
    Difficulty.easy => const GridSize.square(6),
    Difficulty.medium => const GridSize.square(7),
    _ => const GridSize.square(8),
  };
  @override
  Day get dailySince => const Day(2026, 12, 27);
  @override
  double get minCellSize => 32;

  @override
  List<ValueSpec> get values => [
    ValueSpec.custom(
      (context, size) => Container(
        width: size * 0.7,
        height: size * 0.7,
        decoration: BoxDecoration(color: shadeColor(context), borderRadius: BorderRadius.circular(size * 0.12)),
      ),
      label: 'shade',
    ),
    ValueSpec.custom((context, size) => DotSymbol(size: size), label: 'keep'),
  ];

  @override
  bool get showLockIcon => false;
  @override
  double get gapRatio => 0.05;

  @override
  NinesPuzzle generate(GenParams params) => generateNines(params);

  List<bool> _shaded(ValueGrid s) => [for (final c in s.cells) c.value == ninesShade];

  /// A number is met once its block has that many shaded cells (a 0 once its
  /// block is all dots).
  bool _met(NinesPuzzle p, ValueGrid s, int i) {
    final block = ninesBlocksOf(p.n)[i];
    if (p.clues[i] == 0) return block.every((j) => s.cells[j].value == ninesKeep);
    return ninesCount(block, _shaded(s)) == p.clues[i];
  }

  Widget _number(
    BuildContext context,
    int clue,
    double size, {
    required bool onShade,
    bool met = false,
  }) => AnimatedOpacity(
    duration: const Duration(milliseconds: 200),
    opacity: met ? 0.4 : 1,
    child: Text(
      '$clue',
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        fontSize: size * 0.52,
        height: 1,
        fontWeight: FontWeight.w700,
        color: onShade ? Colors.white : Theme.of(context).colorScheme.onSurface,
      ),
    ),
  );

  @override
  Widget buildValue(BuildContext context, NinesPuzzle puzzle, ValueGrid state, Pos pos, CellValue cell, double size) {
    final i = puzzle.size.index(pos);
    final clue = puzzle.clues[i];
    final shade = cell.value == ninesShade;
    if (clue == null) {
      if (shade) return const SizedBox.shrink();
      return super.buildValue(context, puzzle, state, pos, cell, size);
    }
    final number = _number(context, clue, size, onShade: shade, met: _met(puzzle, state, i));
    if (shade) return number;
    // A dotted number: a small dot in the corner, clear of the digit.
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          number,
          Positioned(
            right: -size * 0.06,
            bottom: -size * 0.06,
            child: DotSymbol(size: size * 0.5),
          ),
        ],
      ),
    );
  }

  @override
  Widget? buildEmptyIn(BuildContext context, NinesPuzzle puzzle, ValueGrid state, Pos pos, double size) {
    final i = puzzle.size.index(pos);
    final clue = puzzle.clues[i];
    return clue == null ? null : _number(context, clue, size, onShade: false, met: _met(puzzle, state, i));
  }

  @override
  Color? cellColor(BuildContext context, NinesPuzzle puzzle, Pos pos, CellValue cell) =>
      cell.value == ninesShade ? shadeColor(context) : null;

  /// As many shaded cells as the solution, or every cell filled.
  @override
  bool isComplete(NinesPuzzle puzzle, ValueGrid state) =>
      state.isFull || state.cells.where((c) => c.value == ninesShade).length == puzzle.shadedCount;

  @override
  bool isSolved(NinesPuzzle puzzle, ValueGrid state) => ninesConflicts(puzzle, _shaded(state)).isEmpty;

  /// Before the board is complete only what more cells can't mend.
  @override
  Set<Pos> conflicts(NinesPuzzle puzzle, ValueGrid state) {
    final complete = isComplete(puzzle, state);
    return {
      for (final i in ninesConflicts(
        puzzle,
        _shaded(state),
        kept: complete ? null : [for (final c in state.cells) c.value == ninesKeep],
      ))
        puzzle.size.pos(i),
    };
  }

  /// Fixes a wrong entry, else shades a missing cell: dots are optional.
  @override
  HintResult<ValueGrid>? hint(NinesPuzzle puzzle, ValueGrid state) {
    final wrong = <int>[], missing = <int>[];
    for (var i = 0; i < state.cells.length; i++) {
      final v = state.cells[i].value;
      if (v != null && v != puzzle.solutionAt(i)) wrong.add(i);
      if (v == null && puzzle.shaded[i]) missing.add(i);
    }
    final pool = wrong.isNotEmpty ? wrong : missing;
    if (pool.isEmpty) return null;
    final i = pool[Random().nextInt(pool.length)];
    final pos = puzzle.size.pos(i);
    return HintResult(state.set(pos, state.cells[i].withValue(puzzle.solutionAt(i))), {pos});
  }

  /// On a number whose block is decided, a long press finishes the block:
  /// dots once it has its shaded cells, shade once it needs every cell left.
  /// Any other number does nothing; a cell without one cycles back.
  @override
  void onCellLongPress(GameController ctrl, Pos pos) {
    final puzzle = ctrl.puzzle as NinesPuzzle;
    if (puzzle.clues[puzzle.size.index(pos)] == null) return onCellSecondary(ctrl, pos);
    ctrl.apply(finishBlock(puzzle, ctrl.state as ValueGrid, puzzle.size.index(pos)));
  }

  /// [state] with the block of the number at [i] finished, or [state] itself
  /// when the number doesn't decide it yet.
  ValueGrid finishBlock(NinesPuzzle puzzle, ValueGrid state, int i) {
    final block = ninesBlocksOf(puzzle.n)[i];
    final need = puzzle.clues[i]! - ninesCount(block, _shaded(state));
    if (need == 0) return dotted(state, block, ninesKeep);
    final open = block.where((j) => state.cells[j].value == null).length;
    return need == open ? dotted(state, block, ninesShade) : state;
  }

  @override
  bool get canExplain => true;

  @override
  Explanation? explain(NinesPuzzle puzzle, ValueGrid state, {Set<int> prefer = const {}}) =>
      explainStep(const NinesExplainer(), puzzle, state, prefer: prefer);

  @override
  Map<String, dynamic> encodePuzzle(NinesPuzzle puzzle) => puzzle.toJson();
  @override
  NinesPuzzle decodePuzzle(Map<String, dynamic> json) => NinesPuzzle.fromJson(json);
}
