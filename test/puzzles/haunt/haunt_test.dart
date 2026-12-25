import 'dart:math';

import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/explain.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/core/value_grid.dart';
import 'package:apuzzle/l10n/l10n.dart';
import 'package:apuzzle/puzzles/haunt/haunt_generator.dart';
import 'package:apuzzle/puzzles/haunt/haunt_model.dart';
import 'package:apuzzle/puzzles/haunt/haunt_solver.dart';
import 'package:apuzzle/puzzles/haunt/haunt_tutorial.dart';
import 'package:apuzzle/puzzles/haunt/haunt_type.dart';
import 'package:apuzzle/ui/board/cell_grid_board.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/timing.dart';

void main() {
  const type = HauntType();

  test('sight lines turn at mirrors, both ways', () {
    // V \ Z
    // G Z Z
    final p = hauntBoard(r'V\Z|GZZ');
    final g = p.geo;
    // Slots: top 0-2, bottom 3-5, left 6-7, right 8-9.
    expect(g.sights[6].path, [0, 1, 4]);
    expect(g.sights[6].mirrored, [false, false, true]);
    expect(g.sights[6].exit, 4);
    expect(g.sights[4].exit, 6);
    expect(g.sights[1].path, [1, 2]);
    expect(g.sights[1].exit, 8);
    expect(p.counts, [1, 1, 2, 1, 1, 2, 2, 2, 1, 2]);
    expect(p.totals, [1, 1, 3]);
    for (var s = 0; s < g.slots; s++) {
      expect(g.sights[g.sights[s].exit].exit, s);
      expect(g.sights[g.sights[s].exit].path, g.sights[s].path.reversed);
    }
  });

  test('a way that passes a cell twice counts it twice', () {
    final p = hauntTwiceBoard;
    final i = p.size.index(hauntTwiceCell);
    // Above it and left of it.
    for (final s in [0, 6]) {
      final sight = p.geo.sights[s];
      expect(sight.path.where((j) => j == i).length, 2);
      expect(sight.weights[sight.cells.indexOf(i)], [1, 1, 2]);
    }
  });

  test('conflicts: numbers and totals passed or out of reach', () {
    final p = hauntBoard('GZZ|GZZ');
    List<int> at(Map<int, int> v) => [for (var i = 0; i < 6; i++) v[i] ?? -1];
    expect(hauntConflicts(p, p.solution), isEmpty);
    expect(hauntConflicts(p, at({})), isEmpty);
    expect(hauntConflicts(p, at({0: hauntZombie})), contains(0));
    expect(hauntConflicts(p, at({1: hauntGhost})), contains(1));
    // No vampire on this board.
    expect(hauntConflicts(p, at({1: hauntVampire})), {1});
  });

  test('the solver finds exactly the answers the rules allow', () {
    final rng = Random(3);
    var several = 0;
    for (var k = 0; k < 30; k++) {
      final cells = [for (var i = 0; i < 9; i++) i < 2 ? r'/\'[rng.nextInt(2)] : 'GVZ'[rng.nextInt(3)]]..shuffle(rng);
      final p = HauntPuzzle.parse(3, 3, cells.join());
      final open = [
        for (var i = 0; i < 9; i++)
          if (!p.isMirror(i)) i,
      ];
      var count = 0;
      final v = List.of(p.solution);
      for (var m = 0; m < pow(3, open.length); m++) {
        var x = m;
        for (final i in open) {
          v[i] = x % 3;
          x ~/= 3;
        }
        if (hauntConflicts(p, v).isEmpty) count++;
      }
      expect(HauntSolver(p).countSolutions(limit: 5000), count, reason: cells.join());
      if (count > 1) several++;
    }
    expect(several, greaterThan(0));
  });

  test('solver: no deduction contradicts the solution, whatever the start', () {
    final rng = Random(1);
    for (var seed = 1; seed <= 12; seed++) {
      final p = generateHaunt(GenParams(size: const GridSize.square(6), difficulty: Difficulty.hard, seed: seed));
      final s = HauntSolver(p);
      for (var k = 0; k < 20; k++) {
        final st = s.start();
        for (var i = 0; i < st.length; i++) {
          if (rng.nextInt(6) == 0) st[i] = 1 << p.solution[i];
        }
        expect(s.propagate(st, 2, ExplainTrace()), isTrue);
        for (var i = 0; i < st.length; i++) {
          expect(st[i] & (1 << p.solution[i]), isNonZero, reason: 'seed $seed cell $i');
        }
      }
    }
  });

  test('a long press pencils what the numbers allow, and only narrows marks', () {
    final p = hauntBoard(r'V\Z|GZZ');
    var s = type.markForbidden(p, type.initialState(p));
    for (var i = 0; i < 6; i++) {
      if (p.isMirror(i)) continue;
      expect(s.cells[i].value, isNull);
      expect(s.cells[i].marks, contains(p.solution[i]));
    }
    // The left number needs both of its cells, the first one directly.
    expect(s.cells[0].marks, {hauntVampire, hauntZombie});
    s = s.set(p.size.pos(0), const CellValue(marks: {hauntZombie}));
    expect(type.markForbidden(p, s).cells[0].marks, {hauntZombie});
    // All ghosts placed: no other cell keeps one.
    s = type.initialState(p).set(const Pos(1, 0), const CellValue(value: hauntGhost));
    for (final c in type.markForbidden(p, s).cells) {
      expect(c.marks, isNot(contains(hauntGhost)));
    }
  });

  for (final n in [4, 5, 6, 7, 8]) {
    for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) {
      test('haunt ${n}x$n ${d.name}: valid, unique, tiered, deterministic', () {
        final info = <String>[];
        final tier = hauntTier(d);
        for (var seed = 1; seed <= 6; seed++) {
          final params = GenParams(size: GridSize.square(n), difficulty: d, seed: seed);
          final sw = Stopwatch()..start();
          final p = generateHaunt(params);
          sw.stop();
          expect(hauntConflicts(p, p.solution), isEmpty);
          final s = HauntSolver(p);
          expect(s.grade(), tier, reason: 'seed $seed');
          final st = s.start();
          expect(s.solve(st, tier), isTrue);
          expect(st, [for (final v in p.solution) 1 << v]);
          expect(s.countSolutions(), 1);
          if (seed == 1) expect(generateHaunt(params).toJson(), p.toJson(), reason: 'not deterministic');
          expect(HauntPuzzle.fromJson(p.toJson()).toJson(), p.toJson());
          expect(sw.elapsedMilliseconds, lessThan(timeLimit(4000)));
          info.add('${sw.elapsedMilliseconds}ms shown ${p.shown.length} ${p.totals}');
        }
        // ignore: avoid_print
        print('haunt $n ${d.name}: $info');
      });
    }
  }

  test('tutorial and strategy boards need what they teach', () {
    expect(HauntSolver(hauntTotalsBoard).grade(), 1);
    final noTotals = HauntSolver(hauntTotalsBoard, disabled: {HauntRule.totalDone, HauntRule.totalNeed});
    expect(noTotals.stuck(1), isNotEmpty);
    expect(HauntSolver(hauntTwiceBoard).grade(), 1);
    expect(HauntSolver(hauntEndsBoard).grade(), 2);
    expect(HauntSolver(generateHaunt(hauntStrategyParams)).grade(), 3);
  });

  testWidgets('a tap on a number shows its way, another hides it', (tester) async {
    final p = hauntBoard(r'V\Z|GZZ');
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => CellGridBoard(
            rows: 2,
            cols: 3,
            headerCols: 0.72,
            headerRows: 0.72,
            footerCols: 0.72,
            footerRows: 0.72,
            cellBuilder: (_, _, _) => const SizedBox.expand(),
            frontBuilder: (context, m) => type.buildFront(context, p, type.initialState(p), m),
          ),
        ),
      ),
    );
    Finder way() => find.byWidgetPredicate((w) => w is CustomPaint && '${w.painter}'.contains('_SightPainter'));
    expect(way(), findsNothing);
    await tester.tap(find.text('1').first);
    await tester.pumpAndSettle();
    expect(way(), findsOneWidget);
    await tester.tap(find.text('1').first);
    await tester.pumpAndSettle();
    expect(way(), findsNothing);
  });
}
