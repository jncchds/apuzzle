import 'dart:math';

import '../../core/explain.dart';
import '../../core/value_grid.dart';
import '../../core/value_grid_explain.dart';
import 'cavern_model.dart';
import 'cavern_solver.dart';

final _solvers = Expando<CavernSolver>();

/// Explains Grotto with [CavernSolver]: how far numbers see, corners, last
/// ways out and cells cut off, then every way to split a number's view and
/// cuts, then probing. Dots on open cells are optional.
class CavernExplainer extends BinaryGridExplainer<CavernPuzzle> {
  const CavernExplainer();

  @override
  int get levels => 3;

  @override
  bool probes(int level) => level == 3;

  @override
  Set<int> get optionalValues => const {cavernOpen};

  @override
  List<int> seed(CavernPuzzle p, ValueGrid s) => knownStates(p, s);

  @override
  bool propagate(CavernPuzzle p, List<int> k, int level, ExplainTrace? t) =>
      (_solvers[p] ??= CavernSolver(p)).propagate(k, min(level, 2), t);

  @override
  int rank(CavernPuzzle p, Fact f) => placed(p, f) == cavernRock ? 0 : 1;

  @override
  ExplainLine? describe(CavernPuzzle p, Fact f) {
    final pos = p.size.pos;
    String cell(int i) => cellTok(pos(i));
    final at = f.slot >= 0 ? cell(f.slot) : '';
    final me = {if (f.slot >= 0) pos(f.slot)};
    final open = f.value == cavernOpen;
    switch (f.rule) {
      case ruleAssume:
        return ExplainLine((l) => open ? l.exCavernSupposeOpen(at) : l.exCavernSupposeRock(at), me);
      case ruleRefuted:
        // The value is the one ruled out.
        return ExplainLine((l) => open ? l.exCavernRefutedOpen(at) : l.exCavernRefutedRock(at), me);
    }
    final a = f.args;
    final here = {...me, for (final i in f.premises) pos(i)};
    return switch (CavernRule.values[f.rule]) {
      CavernRule.reach => ExplainLine((l) => l.exCavernReach(at, cell(a[0]), a[1]), here),
      CavernRule.close => ExplainLine((l) => l.exCavernClose(at, cell(a[0]), a[1]), here),
      CavernRule.corner => ExplainLine(
        (l) =>
            open ? l.exCavernCornerOpen(at, cell(a[0]), cell(a[1])) : l.exCavernCornerRock(at, cell(a[0]), cell(a[1])),
        here,
      ),
      CavernRule.exit => ExplainLine(
        (l) => open ? l.exCavernExitOpen(at, cell(a[0])) : l.exCavernExitRock(at, cell(a[0])),
        here,
      ),
      CavernRule.sealed => ExplainLine((l) => open ? l.exCavernSealedOpen(at) : l.exCavernSealedRock(at), here),
      CavernRule.ways => ExplainLine(
        (l) => open ? l.exCavernWaysOpen(at, cell(a[0]), a[1]) : l.exCavernWaysRock(at, cell(a[0]), a[1]),
        here,
      ),
      CavernRule.cut => ExplainLine((l) => open ? l.exCavernCutOpen(at) : l.exCavernCutRock(at), here),
      CavernRule.failMany => ExplainLine((l) => l.exCavernFailMany(cell(a[0]), a[1]), here),
      CavernRule.failFew => ExplainLine((l) => l.exCavernFailFew(cell(a[0]), a[1]), here),
      CavernRule.failCorner => ExplainLine(
        (l) => l.exCavernFailCorner(cell(a[0]), cell(a[1]), cell(a[2]), cell(a[3])),
        here,
      ),
      CavernRule.failWays => ExplainLine((l) => l.exCavernFailWays(cell(a[0]), a[1]), here),
      CavernRule.failApart => ExplainLine((l) => l.exCavernFailApart(cell(a[0]), cell(a[1])), here),
      CavernRule.failShut => ExplainLine((l) => l.exCavernFailShut(cell(a[0])), here),
    };
  }
}
