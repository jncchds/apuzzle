import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/puzzles/cavern/cavern_generator.dart';
import 'package:apuzzle/puzzles/cavern/cavern_model.dart';
import 'package:apuzzle/puzzles/cavern/cavern_solver.dart';
import 'package:flutter_test/flutter_test.dart';

// No dart:io here, so this also runs on the web (`flutter test --platform chrome <this file>`).
void main() {
  for (final (n, d) in [(6, Difficulty.easy), (8, Difficulty.medium), (9, Difficulty.hard)]) {
    test('cavern ${n}x$n ${d.name} generates a valid, unique board at its tier', () {
      final p = generateCavern(GenParams(size: GridSize.square(n), difficulty: d, seed: 7));
      expect(cavernConflicts(p, p.rock), isEmpty);
      final s = CavernSolver(p);
      expect(s.grade(), cavernTier(d));
      expect(s.countSolutions(), 1);
    });
  }
}
