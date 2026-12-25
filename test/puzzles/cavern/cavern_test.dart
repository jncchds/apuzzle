import 'dart:math';

import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/explain.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/core/value_grid.dart';
import 'package:apuzzle/l10n/app_localizations_en.dart';
import 'package:apuzzle/puzzles/cavern/cavern_explain.dart';
import 'package:apuzzle/puzzles/cavern/cavern_generator.dart';
import 'package:apuzzle/puzzles/cavern/cavern_model.dart';
import 'package:apuzzle/puzzles/cavern/cavern_solver.dart';
import 'package:apuzzle/puzzles/cavern/cavern_tutorial.dart';
import 'package:apuzzle/puzzles/cavern/cavern_type.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/timing.dart';

void main() {
  const type = CavernType();
  List<int> solution(CavernPuzzle p) => [for (var i = 0; i < p.rock.length; i++) p.solutionAt(i)];

  test('a number sees along its row and column up to rock or the edge', () {
    final p = cavernBoard('...6|###.|4..6|##2#');
    for (final i in [3, 8, 11, 14]) {
      expect(cavernSeen(4, i, (j) => !p.rock[j]), p.clues[i]);
    }
    expect(cavernConflicts(p, p.rock), isEmpty);
  });

  test('conflicts: counts, cut off open cells, shut in rock, corners', () {
    final p = cavernBoard('...6|###.|4..6|##2#');
    final none = List.filled(16, false);
    expect(cavernConflicts(p, none), {3, 8, 11, 14});
    // Before the board is complete only dotted cells and numbers count as open.
    expect(cavernConflicts(p, none, open: none), isEmpty);
    // Dots all around the rock at 6 shut it in; with a way out at 5 it is fine.
    final rock = List.of(none)..[6] = true;
    final dots = List.of(none)
      ..[2] = true
      ..[7] = true
      ..[10] = true;
    expect(cavernConflicts(p, rock, open: dots), isEmpty);
    expect(cavernConflicts(p, rock, open: List.of(dots)..[5] = true), {6});
    // Rock on a number, and a dot rock cuts off.
    expect(cavernConflicts(p, List.of(none)..[3] = true, open: none), contains(3));
    final corner = List.of(none)
      ..[1] = true
      ..[4] = true;
    expect(cavernConflicts(p, corner, open: List.of(none)..[0] = true), contains(0));
    // Two rocks and two open cells meeting only at a corner.
    final cross = cavernConflicts(
      cavernBoard('...|...|..3'),
      List.filled(9, false)
        ..[0] = true
        ..[4] = true,
      open: List.filled(9, false)
        ..[1] = true
        ..[3] = true,
    );
    expect(cross, containsAll([0, 1, 3, 4]));
  });

  test('the solver finds exactly the answers the rules allow', () {
    // Every way to fill a 4×4 board, against boards with random numbers left out.
    final rng = Random(4);
    final open = [for (var i = 0; i < 16; i++) i];
    var several = 0;
    for (var k = 0; k < 12; k++) {
      final rock = cavernLayout(4, rng);
      final clues = [
        for (final i in open) rock[i] || rng.nextInt(3) > 0 ? null : cavernSeen(4, i, (j) => !rock[j]),
      ];
      if (clues.nonNulls.isEmpty) continue;
      final p = CavernPuzzle(n: 4, clues: clues, rock: rock);
      var count = 0;
      for (var m = 0; m < 1 << 16; m++) {
        if (open.any((i) => clues[i] != null && m & (1 << i) != 0)) continue;
        if (cavernConflicts(p, [for (final i in open) m & (1 << i) != 0]).isEmpty) count++;
      }
      expect(CavernSolver(p).countSolutions(limit: 1000), count, reason: p.toJson().toString());
      if (count > 1) several++;
    }
    expect(several, greaterThan(0));
  });

  test('solver: no deduction contradicts the solution, whatever the start', () {
    final rng = Random(1);
    for (var seed = 1; seed <= 20; seed++) {
      final p = generateCavern(GenParams(size: const GridSize.square(7), difficulty: Difficulty.hard, seed: seed));
      final s = CavernSolver(p);
      final want = solution(p);
      for (var k = 0; k < 20; k++) {
        final st = s.start();
        for (var i = 0; i < st.length; i++) {
          if (rng.nextInt(6) == 0) st[i] = want[i];
        }
        final t = ExplainTrace();
        expect(s.propagate(st, 2, t), isTrue);
        for (final f in t.facts) {
          expect(f.value, want[f.slot], reason: 'seed $seed ${CavernRule.values[f.rule]}');
        }
      }
    }
  });

  test('a refuted guess names the value the cell gets instead', () {
    final p = cavernBoard('5.3|3##|3##');
    String text(int refuted) => const CavernExplainer()
        .describe(p, Fact(0, 4, refuted, ruleRefuted, const [], const [], const []))!
        .text(AppLocalizationsEn());
    expect(text(cavernRock), contains('is open'));
    expect(text(cavernOpen), contains('is rock'));
  });

  test('a long press dots finished views and fills cells rock cuts off', () {
    final p = cavernBoard('5.3|3##|3##');
    var s = type.initialState(p);
    // The 5 sees to the edges: its cells are dotted, nothing is cut off yet.
    s = type.markForbidden(p, s);
    expect(s.toFlat(), [1, 1, 1, 1, -1, -1, 1, -1, -1]);
    for (final i in [4, 5, 7]) {
      s = s.set(p.size.pos(i), const CellValue(value: cavernRock));
    }
    s = type.markForbidden(p, s);
    expect(s.cells[8].value, cavernRock);
    expect(type.isSolved(p, s), isTrue);
  });

  for (final n in [5, 6, 7, 8, 9, 10]) {
    for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) {
      test('cavern ${n}x$n ${d.name}: valid, unique, tiered, deterministic', () {
        final info = <String>[];
        final tier = cavernTier(d);
        for (var seed = 1; seed <= 8; seed++) {
          final params = GenParams(size: GridSize.square(n), difficulty: d, seed: seed);
          final sw = Stopwatch()..start();
          final p = generateCavern(params);
          sw.stop();
          expect(cavernConflicts(p, p.rock), isEmpty);
          final s = CavernSolver(p);
          expect(s.grade(), tier, reason: 'seed $seed');
          final st = s.start();
          expect(s.solve(st, tier), isTrue);
          expect(st, solution(p));
          expect(s.countSolutions(), 1);
          if (seed == 1) expect(generateCavern(params).toJson(), p.toJson(), reason: 'not deterministic');
          expect(CavernPuzzle.fromJson(p.toJson()).toJson(), p.toJson());
          expect(sw.elapsedMilliseconds, lessThan(timeLimit(3000)));
          info.add('${sw.elapsedMilliseconds}ms numbers ${p.clues.nonNulls.length} rock ${p.rockCount}');
        }
        // ignore: avoid_print
        print('cavern $n ${d.name}: $info');
      });
    }
  }

  test('strategy boards need their technique', () {
    expect(CavernSolver(cavernCornerBoard).slack(1), 0);
    expect(CavernSolver(cavernCornerBoard, disabled: {CavernRule.corner}).slack(2), greaterThan(0));
    for (final params in cavernStrategyParams) {
      expect(CavernSolver(generateCavern(params)).grade(), cavernTier(params.difficulty));
    }
  });
}
