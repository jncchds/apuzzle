import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/tutorial.dart';
import 'nines_generator.dart';
import 'nines_model.dart';
import 'nines_solver.dart';

/// A board from rows separated by `|`, cells by spaces: `#` is shaded, `.`
/// unshaded; `+` after it shows the cell's number (counted from the board).
NinesPuzzle ninesBoard(String board) {
  final rows = board.split('|');
  final cells = [for (final r in rows) ...r.trim().split(' ')];
  final n = rows.length;
  final shaded = [for (final c in cells) c.startsWith('#')];
  final blocks = ninesBlocksOf(n);
  return NinesPuzzle(
    n: n,
    clues: [for (var i = 0; i < cells.length; i++) cells[i].endsWith('+') ? ninesCount(blocks[i], shaded) : null],
    shaded: shaded,
  );
}

final List<TutorialStep> ninesTutorial = [
  // The corner 4 counts four cells only; the other corners then have theirs.
  TutorialStep(
    text: (l) => l.tutNines1,
    puzzle: ninesBoard('#+ # .+|# # .|.+ . .+'),
    focus: {const Pos(0, 0), const Pos(0, 1), const Pos(1, 0), const Pos(1, 1)},
  ),
  // The 0 rules out four cells of the 5's block, its own cell too.
  TutorialStep(
    text: (l) => l.tutNines2,
    puzzle: ninesBoard('.+ . #|. .+ #|# # #'),
    focus: {const Pos(0, 0), const Pos(1, 1)},
  ),
  // The 6 on the edge is full; the 2s then have their cells.
  TutorialStep(
    text: (l) => l.tutNines3,
    puzzle: ninesBoard('# #+ # .|# # # .+|. . .+ .|.+ . . .'),
    focus: {const Pos(0, 1), const Pos(1, 3), const Pos(2, 2)},
  ),
  TutorialStep.generated(
    text: (l) => l.tutNines4,
    make: () => generateNines(const GenParams(size: GridSize.square(5), difficulty: Difficulty.easy, seed: 1)),
  ),
];

/// Generated strategy boards: medium needs numbers compared, hard needs
/// probing.
const ninesStrategyParams = [
  GenParams(size: GridSize.square(6), difficulty: Difficulty.medium, seed: 1),
  GenParams(size: GridSize.square(7), difficulty: Difficulty.hard, seed: 1),
];

final List<TutorialStep> ninesStrategies = [
  // The 4 needs three more than the 1 beside it: the right column.
  TutorialStep(
    text: (l) => l.tutNinesS1,
    teaches: {NinesRule.pairShade.index},
    puzzle: ninesBoard('.+ . #|.+ .+ #+|# . #'),
    focus: {const Pos(1, 0), const Pos(1, 1), const Pos(0, 2), const Pos(1, 2), const Pos(2, 2)},
  ),
  TutorialStep.generated(
    text: (l) => l.tutNinesS2,
    teaches: {NinesRule.pairShade.index, NinesRule.pairKeep.index},
    make: () => generateNines(ninesStrategyParams[0]),
  ),
  TutorialStep.generated(
    text: (l) => l.tutNinesS3,
    teaches: {ruleRefuted},
    make: () => generateNines(ninesStrategyParams[1]),
  ),
];
