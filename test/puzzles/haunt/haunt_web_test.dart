import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/puzzles/haunt/haunt_generator.dart';
import 'package:apuzzle/puzzles/haunt/haunt_model.dart';
import 'package:apuzzle/puzzles/haunt/haunt_solver.dart';
import 'package:flutter_test/flutter_test.dart';

// No dart:io here, so this also runs on the web (`flutter test --platform chrome <this file>`).
void main() {
  for (final (n, d) in [(5, Difficulty.easy), (6, Difficulty.medium), (7, Difficulty.hard)]) {
    test('haunt board $n of the daily sizes is valid, unique and at its tier', () {
      final p = generateHaunt(GenParams(size: GridSize.square(n), difficulty: d, seed: 7));
      expect(hauntConflicts(p, p.solution), isEmpty);
      final s = HauntSolver(p);
      expect(s.grade(), hauntTier(d));
      expect(s.countSolutions(), 1);
    });
  }
}
