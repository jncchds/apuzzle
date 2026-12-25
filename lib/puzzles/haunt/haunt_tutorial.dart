import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/tutorial.dart';
import 'haunt_generator.dart';
import 'haunt_model.dart';
import 'haunt_solver.dart';

/// A board from rows separated by |: G, V and Z are monsters to find, `/`
/// and `\` mirrors.
HauntPuzzle hauntBoard(String board) {
  final rows = board.split('|');
  return HauntPuzzle.parse(rows.length, rows.first.length, rows.join());
}

final List<TutorialStep> hauntTutorial = [
  // No mirrors: ghosts aren't seen, the totals tell vampires from zombies.
  TutorialStep(text: (l) => l.tutHaunt1, puzzle: hauntBoard('GZZ|GZZ')),
  // The top right cell is seen directly from one side, in the mirror from the other.
  TutorialStep(text: (l) => l.tutHaunt2, puzzle: hauntBoard(r'V\Z|GZZ'), focus: {const Pos(0, 2)}),
  // The totals are needed.
  TutorialStep(text: (l) => l.tutHaunt3, puzzle: hauntTotalsBoard),
  // A sight line that passes a cell twice.
  TutorialStep(text: (l) => l.tutHaunt4, puzzle: hauntTwiceBoard, focus: {hauntTwiceCell}),
  TutorialStep.generated(
    text: (l) => l.tutHaunt5,
    make: () => generateHaunt(const GenParams(size: GridSize.square(5), difficulty: Difficulty.easy, seed: 1)),
  ),
];

/// Without the totals tier 1 gets stuck here.
final hauntTotalsBoard = hauntBoard(r'GGV|V/Z|V\Z');

/// The numbers above and left of [hauntTwiceCell] see it twice.
final hauntTwiceBoard = hauntBoard(r'Z\G|\/V|VZG');
const hauntTwiceCell = Pos(0, 0);

/// Tier 1 gets stuck here: a line has to be read from both ends together.
final hauntEndsBoard = hauntBoard(r'/GZ|GZZ|VZ\');

/// The hard strategy board: needs probing.
const hauntStrategyParams = GenParams(size: GridSize.square(5), difficulty: Difficulty.hard, seed: 1);

final List<TutorialStep> hauntStrategies = [
  TutorialStep(text: (l) => l.tutHauntS1, teaches: {HauntRule.fill.index}, puzzle: hauntEndsBoard),
  TutorialStep.generated(
    text: (l) => l.tutHauntS2,
    teaches: {ruleRefuted},
    make: () => generateHaunt(hauntStrategyParams),
  ),
];
