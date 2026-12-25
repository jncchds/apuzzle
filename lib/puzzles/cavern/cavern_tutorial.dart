import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/tutorial.dart';
import 'cavern_generator.dart';
import 'cavern_model.dart';
import 'cavern_solver.dart';

/// A board from rows separated by |: `#` is rock, a digit is a number (its
/// count of seen cells), `.` any other open cell.
CavernPuzzle cavernBoard(String board) {
  final rows = board.split('|');
  final cells = rows.join().split('');
  return CavernPuzzle(
    n: rows.length,
    clues: [for (final ch in cells) int.tryParse(ch)],
    rock: [for (final ch in cells) ch == '#'],
  );
}

final List<TutorialStep> cavernTutorial = [
  // Every number already sees enough: rock closes their views.
  TutorialStep(
    text: (l) => l.tutCavern1,
    puzzle: cavernBoard('#42|#3#|#3#'),
    focus: {const Pos(0, 0), const Pos(0, 1)},
  ),
  // The 5 sees all it can; the 3s then have theirs.
  TutorialStep(
    text: (l) => l.tutCavern2,
    puzzle: cavernBoard('#.#|353|#.#'),
    focus: {const Pos(1, 1), const Pos(0, 1), const Pos(2, 1)},
  ),
  // No number sees the last corner: rock cuts it off.
  TutorialStep(
    text: (l) => l.tutCavern3,
    puzzle: cavernBoard('5.3|3##|3##'),
    focus: {const Pos(2, 2)},
  ),
  // The rock above the 2's cell needs a way to the edge.
  TutorialStep(
    text: (l) => l.tutCavern4,
    puzzle: cavernBoard('...6|###.|4..6|##2#'),
    focus: {const Pos(1, 1)},
  ),
  TutorialStep.generated(
    text: (l) => l.tutCavern5,
    make: () => generateCavern(const GenParams(size: GridSize.square(5), difficulty: Difficulty.easy, seed: 1)),
  ),
];

/// Generated strategy boards: medium needs every way to split a view or
/// cuts, hard needs probing.
const cavernStrategyParams = [
  GenParams(size: GridSize.square(6), difficulty: Difficulty.medium, seed: 1),
  GenParams(size: GridSize.square(7), difficulty: Difficulty.hard, seed: 1),
];

/// Without the corner rule tier 2 gets stuck here.
final cavernCornerBoard = cavernBoard('#3#.|#.36|2.#.|###.');

final List<TutorialStep> cavernStrategies = [
  TutorialStep(
    text: (l) => l.tutCavernS1,
    teaches: {CavernRule.corner.index},
    puzzle: cavernCornerBoard,
    focus: {const Pos(1, 1), const Pos(2, 0), const Pos(1, 0), const Pos(2, 1)},
  ),
  TutorialStep.generated(
    text: (l) => l.tutCavernS2,
    teaches: {CavernRule.ways.index, CavernRule.cut.index},
    make: () => generateCavern(cavernStrategyParams[0]),
  ),
  TutorialStep.generated(
    text: (l) => l.tutCavernS3,
    teaches: {ruleRefuted},
    make: () => generateCavern(cavernStrategyParams[1]),
  ),
];
