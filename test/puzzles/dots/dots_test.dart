import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/core/latin_square.dart';
import 'package:apuzzle/puzzles/dots/dots_generator.dart';
import 'package:apuzzle/puzzles/dots/dots_model.dart';
import 'package:apuzzle/puzzles/dots/dots_solver.dart';
import 'package:apuzzle/puzzles/dots/dots_tutorial.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/timing.dart';

/// Every pair of neighbours shows the dot its numbers need, or none.
bool allMarked(DotsPuzzle p) => p.edges.every((e) => dotsFit(e.kind, p.solution[e.a], p.solution[e.b]));

void main() {
  test('dots between two numbers', () {
    List<DotKind> kinds(int a, int b) => [
      for (final k in DotKind.values)
        if (dotsFit(k, a - 1, b - 1)) k,
    ];
    expect(kinds(3, 4), [DotKind.hollow]);
    expect(kinds(4, 3), [DotKind.hollow]);
    expect(kinds(3, 6), [DotKind.filled]);
    expect(kinds(8, 4), [DotKind.filled]);
    expect(kinds(1, 2), [DotKind.hollow, DotKind.filled]);
    expect(kinds(2, 1), [DotKind.hollow, DotKind.filled]);
    expect(kinds(1, 3), [DotKind.none]);
    expect(kinds(4, 9), [DotKind.none]);
    expect(kinds(5, 5), isEmpty);
  });

  test('a pair that needs a dot conflicts where none is shown', () {
    final p = dotsTutorial[2].puzzle as DotsPuzzle;
    expect(dotsConflicts(p, p.solution), isEmpty);
    // The other way to place 2 and 4 keeps rows, columns and every dot right.
    final other = [for (final d in p.solution) d == 1 ? 3 : (d == 3 ? 1 : d)];
    final bad = dotsConflicts(p, other);
    expect(bad, isNotEmpty);
    for (final e in p.edges) {
      if (e.kind != DotKind.none) expect(dotsFit(e.kind, other[e.a], other[e.b]), isTrue);
    }
    expect(dotsConflicts(p, [0, 1, ...List.filled(14, -1)]), {0, 1}, reason: 'the edge between 1 and 3 has no dot');
  });

  test('rules: filled dots, missing dots and runs', () {
    // 6×6, row 0: a filled dot, two missing ones, two hollow dots. The rest
    // of the board is left out.
    const row = [DotKind.filled, DotKind.none, DotKind.none, DotKind.hollow, DotKind.hollow];
    final s = DotsSolver(6, [for (final (i, kind) in row.indexed) (a: i, b: i + 1, kind: kind)]);
    List<int> numbers(int m) => [for (final d in LatinSquare.digits(m)) d + 1];
    final c = s.start(List.filled(36, null));
    expect(s.propagate(c, 1), isTrue);
    expect(numbers(c[0]), [1, 2, 3, 4, 6], reason: '5 has no double or half up to 6');
    expect(numbers(c[4]), [1, 2, 3, 4, 5, 6]);
    expect(s.propagate(c, 2), isTrue);
    expect(numbers(c[4]), [2, 3, 4, 5], reason: 'the middle of two hollow dots');
    // A missing dot next to a 4: no 2, 3 or 5.
    final gap = DotsSolver(6, const [(a: 1, b: 2, kind: DotKind.none)]);
    final d = gap.start([null, null, 3, ...List.filled(33, null)]);
    expect(gap.propagate(d, 1), isTrue);
    expect(numbers(d[1]), [1, 6]);
  });

  for (final n in [4, 5, 6, 7, 8, 9]) {
    for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) {
      test('dots ${n}x$n ${d.name}: valid, unique, tiered, deterministic', () {
        final info = <String>[];
        var easier = 0;
        for (var seed = 1; seed <= 6; seed++) {
          final params = GenParams(size: GridSize.square(n), difficulty: d, seed: seed);
          final sw = Stopwatch()..start();
          final p = generateDots(params);
          sw.stop();
          expect(dotsConflicts(p, p.solution), isEmpty);
          expect(allMarked(p), isTrue);
          for (var i = 0; i < n * n; i++) {
            if (p.givens[i] != null) expect(p.givens[i], p.solution[i]);
          }
          final s = DotsSolver.of(p);
          expect(s.countSolutions(s.start(p.givens)), 1, reason: 'not unique');
          final tier = dotsTier(d);
          final c = s.start(p.givens);
          expect(s.solve(c, tier), isTrue, reason: 'not solvable at tier $tier');
          expect(LatinSquare.of(n).values(c), p.solution);
          final below = tier > 1 && s.solve(s.start(p.givens), tier - 1);
          if (below) easier++;
          if (seed == 1) {
            expect(generateDots(params).toJson(), p.toJson(), reason: 'not deterministic');
            expect(DotsPuzzle.fromJson(p.toJson()).toJson(), p.toJson());
          }
          expect(sw.elapsedMilliseconds, lessThan(timeLimit(1500)), reason: 'too slow');
          final given = p.givens.where((g) => g != null).length;
          if (d == Difficulty.easy) expect(given, greaterThanOrEqualTo(n));
          info.add('${sw.elapsedMilliseconds}ms g$given${below ? ' easier' : ''}');
        }
        // Boards that need probing are rare on the smallest grids.
        if (n >= 6) expect(easier, 0, reason: 'the tier below solves it');
        // ignore: avoid_print
        print('dots $n ${d.name}: $info');
      });
    }
  }

  test('strategy boards need what they teach', () {
    bool solves(DotsPuzzle p, int tier, [Set<DotsRule> disabled = const {}]) {
      final s = DotsSolver.of(p, disabled: disabled);
      return s.solve(s.start(p.givens), tier);
    }

    final [runs, bare, probe] = [for (final x in dotsStrategyParams) generateDots(x)];
    expect(solves(runs, 2), isTrue);
    expect(solves(runs, 2, {DotsRule.run}), isFalse);
    expect(solves(bare, 2), isTrue);
    expect(solves(bare, 2, {DotsRule.bare}), isFalse);
    expect(solves(probe, 3), isTrue);
    expect(solves(probe, 2), isFalse);
  });
}
