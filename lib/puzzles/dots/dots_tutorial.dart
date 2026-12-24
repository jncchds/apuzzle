import '../../core/difficulty.dart';
import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/tutorial.dart';
import '../../l10n/l10n.dart';
import 'dots_generator.dart';
import 'dots_model.dart';
import 'dots_solver.dart';

/// A 4×4 board from rows of numbers (given) and letters a–d (a cell to fill
/// with 1–4). Its dots follow from the solution; those between 1 and 2 are
/// hollow, except next to the cells of [filled] (their earlier cell).
DotsPuzzle _board(List<String> rows, {Set<int> filled = const {}}) {
  final cells = rows.join().split('');
  final solution = [for (final ch in cells) '1234'.contains(ch) ? int.parse(ch) - 1 : 'abcd'.indexOf(ch)];
  DotKind kind(int a, int b) {
    final x = solution[a], y = solution[b];
    final hollow = dotsFit(DotKind.hollow, x, y), double = dotsFit(DotKind.filled, x, y);
    if (hollow && double) return filled.contains(a) ? DotKind.filled : DotKind.hollow;
    return hollow ? DotKind.hollow : (double ? DotKind.filled : DotKind.none);
  }

  return DotsPuzzle(
    n: 4,
    kinds: [for (final (a, b) in dotsEdges(4)) kind(a, b)],
    givens: [for (final (i, ch) in cells.indexed) '1234'.contains(ch) ? solution[i] : null],
    solution: solution,
  );
}

TutorialStep _step(Tr text, DotsPuzzle p) => TutorialStep(
  text: text,
  puzzle: p,
  focus: {
    for (var i = 0; i < 16; i++)
      if (p.givens[i] == null) p.size.pos(i),
  },
);

final List<TutorialStep> dotsTutorial = [
  // Hollow dots next to the 3s pick the 2s.
  _step((l) => l.tutDots1, _board(['ab34', '34ab', '43ba', 'ba43'])),
  // Filled dots next to the 4s pick the 2s, hollow ones the 3s.
  _step((l) => l.tutDots2, _board(['1bc4', 'c41b', '4cb1', 'b14c'])),
  // Both ways to place 2 and 4 agree with every dot: only the missing dots
  // next to the 1s settle it.
  _step((l) => l.tutDots3, _board(['13bd', '31db', 'bd13', 'db31'])),
  // Dots of both kinds between 1 and 2.
  _step((l) => l.tutDots4, _board(['ba43', '43ba', 'ab34', '34ab'], filled: {0, 14})),
  TutorialStep.generated(text: (l) => l.tutDots5, make: () => generateDots(dotsTutorialParams)),
];

const dotsTutorialParams = GenParams(size: GridSize.square(5), difficulty: Difficulty.easy, seed: 1);

final List<TutorialStep> dotsStrategies = [
  TutorialStep.generated(
    text: (l) => l.tutDotsS1,
    teaches: {DotsRule.run.id},
    make: () => generateDots(dotsStrategyParams[0]),
  ),
  TutorialStep.generated(
    text: (l) => l.tutDotsS2,
    teaches: {DotsRule.bare.id},
    make: () => generateDots(dotsStrategyParams[1]),
  ),
  TutorialStep.generated(
    text: (l) => l.tutDotsS3,
    teaches: {ruleRefuted},
    make: () => generateDots(dotsStrategyParams[2]),
  ),
];

/// The strategy boards: each needs the rule or tier it teaches (checked in
/// tests).
const dotsStrategyParams = [
  GenParams(size: GridSize.square(6), difficulty: Difficulty.medium, seed: 2),
  GenParams(size: GridSize.square(6), difficulty: Difficulty.medium, seed: 3),
  GenParams(size: GridSize.square(6), difficulty: Difficulty.hard, seed: 3),
];
