import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/puzzles/nines/nines_generator.dart';
import 'package:apuzzle/puzzles/nines/nines_model.dart';
import 'package:apuzzle/puzzles/nines/nines_solver.dart';
import 'package:flutter_test/flutter_test.dart';

// No dart:io here, so this also runs on the web (`flutter test --platform chrome <this file>`).
void main() {
  for (final (n, d) in [(6, Difficulty.easy), (8, Difficulty.medium), (9, Difficulty.hard)]) {
    test('nines ${n}x$n ${d.name} generates a valid, unique board at its tier', () {
      final p = generateNines(GenParams(size: GridSize.square(n), difficulty: d, seed: 7));
      expect(ninesConflicts(p, p.shaded), isEmpty);
      final s = NinesSolver(p);
      expect(s.grade(), ninesTier(d));
      expect(s.countSolutions(), 1);
    });
  }
}
