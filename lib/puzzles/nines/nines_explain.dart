import 'dart:math';

import '../../core/explain.dart';
import '../../core/value_grid.dart';
import '../../core/value_grid_explain.dart';
import 'nines_model.dart';
import 'nines_solver.dart';

final _solvers = Expando<NinesSolver>();

/// Explains Moss with [NinesSolver]: numbers on their own, then two numbers
/// compared, then probing. Dots on cells that stay are optional.
class NinesExplainer extends BinaryGridExplainer<NinesPuzzle> {
  const NinesExplainer();

  @override
  int get levels => 3;

  @override
  bool probes(int level) => level == 3;

  @override
  Set<int> get optionalValues => const {ninesKeep};

  @override
  List<int> seed(NinesPuzzle p, ValueGrid s) => knownStates(p, s);

  @override
  bool propagate(NinesPuzzle p, List<int> k, int level, ExplainTrace? t) =>
      (_solvers[p] ??= NinesSolver(p)).propagate(k, tier: min(level, 2), t: t);

  @override
  int rank(NinesPuzzle p, Fact f) => placed(p, f) == ninesShade ? 0 : 1;

  @override
  ExplainLine? describe(NinesPuzzle p, Fact f) {
    final pos = p.size.pos;
    final at = f.slot >= 0 ? cellTok(pos(f.slot)) : '';
    final me = {if (f.slot >= 0) pos(f.slot)};
    final keep = f.value == ninesKeep;
    switch (f.rule) {
      case ruleAssume:
        return ExplainLine((l) => keep ? l.exSoloSupposeKeep(at) : l.exSoloSupposeShade(at), me);
      case ruleRefuted:
        // The value is the one ruled out.
        return ExplainLine((l) => keep ? l.exSoloRefutedKeep(at) : l.exSoloRefutedShade(at), me);
    }
    // The numbers the rule is about, and their whole blocks.
    final rule = NinesRule.values[f.rule];
    final two = rule == NinesRule.pairShade || rule == NinesRule.pairKeep || rule == NinesRule.failPair;
    final a = f.args[0], b = two ? f.args[1] : f.args[0];
    final clue = cellTok(pos(a)), other = cellTok(pos(b));
    final count = p.clues[a]!, count2 = p.clues[b]!;
    final blocks = ninesBlocksOf(p.n);
    final here = {
      ...me,
      for (final i in [...blocks[a], ...blocks[b]]) pos(i),
    };
    return switch (rule) {
      NinesRule.full => ExplainLine((l) => l.exNinesFull(at, clue, count), here),
      NinesRule.done => ExplainLine((l) => l.exNinesDone(at, clue, count), here),
      NinesRule.pairShade => ExplainLine(
        (l) => l.exNinesPairShade(at, clue, count, other, count2, f.args[2], f.args[3]),
        here,
      ),
      NinesRule.pairKeep => ExplainLine((l) => l.exNinesPairKeep(at, clue, count, other, count2, f.args[3]), here),
      NinesRule.failMany => ExplainLine((l) => l.exNinesFailMany(clue, count), here),
      NinesRule.failFew => ExplainLine((l) => l.exNinesFailFew(clue, count), here),
      NinesRule.failPair => ExplainLine((l) => l.exNinesFailPair(clue, count, other, count2), here),
    };
  }
}
