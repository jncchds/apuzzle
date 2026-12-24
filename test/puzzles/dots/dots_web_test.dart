import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/puzzles/dots/dots_generator.dart';
import 'package:apuzzle/puzzles/dots/dots_model.dart';
import 'package:apuzzle/puzzles/dots/dots_solver.dart';
import 'package:flutter_test/flutter_test.dart';

// No dart:io here, so this also runs on the web (`flutter test --platform
// chrome <this file>`), where ints are JS numbers.
void main() {
  for (final (n, d, firstRow) in [
    (6, Difficulty.easy, '215436'),
    (7, Difficulty.medium, '7432615'),
    (9, Difficulty.hard, '198745326'),
  ]) {
    test('dots ${n}x$n ${d.name} generates the same unique board everywhere', () {
      final p = generateDots(GenParams(size: GridSize.square(n), difficulty: d, seed: 7));
      expect(dotsConflicts(p, p.solution), isEmpty);
      final s = DotsSolver.of(p);
      expect(s.countSolutions(s.start(p.givens)), 1);
      expect(s.solve(s.start(p.givens), dotsTier(d)), isTrue);
      expect(p.solution.take(n).map((x) => x + 1).join(), firstRow);
    });
  }
}
