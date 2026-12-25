import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/core/explain.dart';
import 'package:apuzzle/core/value_grid.dart';
import 'package:apuzzle/l10n/app_localizations_en.dart';
import 'package:apuzzle/puzzles/nines/nines_explain.dart';
import 'package:apuzzle/puzzles/nines/nines_generator.dart';
import 'package:apuzzle/puzzles/nines/nines_model.dart';
import 'package:apuzzle/puzzles/nines/nines_solver.dart';
import 'package:apuzzle/puzzles/nines/nines_tutorial.dart';
import 'package:apuzzle/puzzles/nines/nines_type.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/timing.dart';

void main() {
  const type = NinesType();
  List<int> solution(NinesPuzzle p) => [for (var i = 0; i < p.shaded.length; i++) p.solutionAt(i)];

  test('a number counts its block, itself included, cut off at the edge', () {
    final p = ninesBoard('#+ # .+|# #+ .|.+ . .+');
    expect(
      [
        for (final i in [0, 2, 4, 6, 8]) p.clues[i],
      ],
      [4, 2, 4, 2, 1],
    );
    expect(ninesBlocksOf(3)[0], [0, 1, 3, 4]);
    expect(ninesBlocksOf(3)[1], hasLength(6));
    expect(ninesBlocksOf(3)[4], hasLength(9));
  });

  test('conflicts: too many shaded, too few left', () {
    final p = ninesBoard('#+ # .+|# # .|.+ . .+');
    expect(ninesConflicts(p, p.shaded), isEmpty);
    final none = List.filled(9, false);
    expect(ninesConflicts(p, none), {0, 2, 6, 8});
    // Before the board is complete only dotted cells count as staying.
    expect(ninesConflicts(p, none, kept: none), isEmpty);
    expect(ninesConflicts(p, none, kept: List.of(none)..[1] = true), {0});
    // One more shaded cell is too many for the bottom-right 1 and the top-right 2.
    expect(ninesConflicts(p, List.of(p.shaded)..[5] = true, kept: none), {2, 8});
  });

  test('solver: single numbers, then two numbers compared', () {
    final p = ninesBoard('.+ . #|. .+ #|# # #');
    final s = NinesSolver(p);
    final st = s.start();
    expect(s.propagate(st, tier: 1), isTrue);
    expect(st, solution(p));
    final pair = NinesSolver(ninesBoard('.+ . #|.+ .+ #+|# . #'));
    expect(pair.slack(1), greaterThan(0));
    final st2 = pair.start();
    expect(pair.propagate(st2), isTrue);
    expect(st2, solution(pair.p));
  });

  test('solver: no deduction contradicts the solution, whatever the start', () {
    for (var seed = 1; seed <= 20; seed++) {
      final p = generateNines(GenParams(size: const GridSize.square(6), difficulty: Difficulty.hard, seed: seed));
      final s = NinesSolver(p);
      final want = solution(p);
      for (var i = 0; i < want.length; i++) {
        final st = s.start()..[i] = want[i];
        expect(s.propagate(st), isTrue);
        for (var j = 0; j < st.length; j++) {
          expect(st[j], anyOf(-1, want[j]));
        }
      }
    }
  });

  test('a refuted guess names the value the cell gets instead', () {
    final p = ninesBoard('.+ . #|. .+ #|# # #');
    String text(int refuted) => const NinesExplainer()
        .describe(p, Fact(0, 0, refuted, ruleRefuted, const [], const [], const []))!
        .text(AppLocalizationsEn());
    expect(text(ninesShade), contains('stays'));
    expect(text(ninesKeep), contains('is shaded'));
  });

  test('a long press finishes the block of a decided number only', () {
    final p = ninesBoard('# #+ # .|# # # .+|. . .+ .|.+ . . .');
    final start = type.initialState(p);
    // The 2s aren't decided yet.
    expect(identical(type.finishBlock(p, start, 7), start), isTrue);
    final full = type.finishBlock(p, start, 1);
    expect(full.toFlat().take(8), [0, 0, 0, -1, 0, 0, 0, -1]);
    final done = type.finishBlock(p, full, 7);
    expect([
      for (final i in [3, 7, 10, 11]) done.cells[i].value,
    ], everyElement(ninesKeep));
    expect(done.cells[9].value, isNull);
    // A number with too many shaded cells changes nothing.
    final wrong = done.set(const Pos(0, 3), const CellValue(value: ninesShade));
    expect(identical(type.finishBlock(p, wrong, 7), wrong), isTrue);
  });

  for (final n in [5, 6, 7, 8, 9, 10]) {
    for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) {
      test('nines ${n}x$n ${d.name}: valid, unique, tiered, deterministic', () {
        final info = <String>[];
        final tier = ninesTier(d);
        for (var seed = 1; seed <= 8; seed++) {
          final params = GenParams(size: GridSize.square(n), difficulty: d, seed: seed);
          final sw = Stopwatch()..start();
          final p = generateNines(params);
          sw.stop();
          expect(ninesConflicts(p, p.shaded), isEmpty);
          final s = NinesSolver(p);
          expect(s.grade(), tier, reason: 'seed $seed');
          final st = s.start();
          expect(s.solve(st, tier), isTrue);
          expect(st, solution(p));
          expect(s.countSolutions(), 1);
          if (seed == 1) expect(generateNines(params).toJson(), p.toJson(), reason: 'not deterministic');
          expect(NinesPuzzle.fromJson(p.toJson()).toJson(), p.toJson());
          expect(sw.elapsedMilliseconds, lessThan(timeLimit(3500)));
          info.add(
            '${sw.elapsedMilliseconds}ms numbers ${p.clues.nonNulls.length} '
            'shaded ${p.shadedCount} below ${tier > 1 ? s.slack(tier - 1) : 0}',
          );
        }
        // ignore: avoid_print
        print('nines $n ${d.name}: $info');
      });
    }
  }

  test('strategy boards need their technique', () {
    for (final params in ninesStrategyParams) {
      expect(NinesSolver(generateNines(params)).grade(), ninesTier(params.difficulty));
    }
  });
}
