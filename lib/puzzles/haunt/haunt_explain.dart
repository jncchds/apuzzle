import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/value_grid.dart';
import '../../core/value_grid_explain.dart';
import 'haunt_model.dart';
import 'haunt_solver.dart';

final _solvers = Expando<HauntSolver>();

/// Explains Haunt with [HauntSolver]: single numbers and totals, then every
/// way to fill a sight line, then probing.
class HauntExplainer extends MaskGridExplainer<HauntPuzzle> {
  const HauntExplainer();

  HauntSolver _solver(HauntPuzzle p) => _solvers[p] ??= HauntSolver(p);

  @override
  int get levels => 3;

  @override
  bool probes(int level) => level == 3;

  @override
  int get lastCandidateRule => HauntRule.last.index;

  @override
  Set<int> get placingRules => {HauntRule.totalNeed.index, HauntRule.last.index};

  @override
  List<int> seed(HauntPuzzle p, ValueGrid s) {
    final st = _solver(p).start();
    final known = knownValues(p, s);
    for (var i = 0; i < known.length; i++) {
      if (known[i] >= 0) st[i] = 1 << known[i];
    }
    return st;
  }

  @override
  bool propagate(HauntPuzzle p, List<int> k, int level, ExplainTrace? t) => _solver(p).propagate(k, level, t);

  /// "Nothing else is left" goes without saying after what ruled the rest out.
  @override
  bool quiet(HauntPuzzle p, Fact f) => f.rule == HauntRule.last.index;

  @override
  ExplainLine? describe(HauntPuzzle p, Fact f) {
    final pos = p.size.pos;
    final at = f.slot >= 0 ? cellTok(pos(f.slot)) : '';
    final me = {if (f.slot >= 0) pos(f.slot)};
    final value = valTok(f.value);
    switch (f.rule) {
      case ruleAssume:
        return ExplainLine((l) => l.exSuppose(at, value), me);
      case ruleRefuted:
        return ExplainLine((l) => l.exRefuted(at, value), me);
    }
    final a = f.args;
    // A number is named by the edge cell and side it stands at.
    String end(int slot) => sideTok(pos(p.geo.cellOf(slot)), p.geo.sideOf(slot));
    Set<Pos> way(int slot) => {...me, for (final i in p.geo.sights[slot].path) pos(i)};
    return switch (HauntRule.values[f.rule]) {
      HauntRule.many => ExplainLine((l) => l.exHauntMany(at, value, p.counts[a[0]], end(a[0])), way(a[0])),
      HauntRule.few => ExplainLine((l) => l.exHauntFew(at, value, p.counts[a[0]], end(a[0])), way(a[0])),
      // Told once: it rules out every other cell.
      HauntRule.totalDone => ExplainLine((l) => l.exHauntTotalDone(value, a[0]), me, (HauntRule.totalDone, f.value)),
      HauntRule.totalNeed => ExplainLine((l) => l.exHauntTotalNeed(at, value, a[0]), me),
      HauntRule.last => ExplainLine((l) => l.exHauntLast(at, value), me),
      HauntRule.fill => ExplainLine(
        (l) => l.exHauntFill(at, value, p.counts[a[0]], end(a[0]), p.counts[a[1]], end(a[1])),
        way(a[0]),
      ),
      HauntRule.failEmpty => ExplainLine((l) => l.exHauntFailEmpty(cellTok(pos(a[0]))), {pos(a[0])}),
      HauntRule.failMany => ExplainLine((l) => l.exHauntFailMany(p.counts[a[0]], end(a[0])), way(a[0])),
      HauntRule.failFew => ExplainLine((l) => l.exHauntFailFew(p.counts[a[0]], end(a[0])), way(a[0])),
      HauntRule.failTotalMany => ExplainLine((l) => l.exHauntFailTotalMany(valTok(a[0]), a[1])),
      HauntRule.failTotalFew => ExplainLine((l) => l.exHauntFailTotalFew(valTok(a[0]), a[1])),
      HauntRule.failFill => ExplainLine(
        (l) => l.exHauntFailFill(p.counts[a[0]], end(a[0]), p.counts[a[1]], end(a[1])),
        way(a[0]),
      ),
    };
  }
}
