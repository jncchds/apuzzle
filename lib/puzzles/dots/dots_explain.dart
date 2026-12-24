import '../../core/explain.dart';
import '../../core/grid.dart';
import '../../core/latin_square.dart';
import 'dots_model.dart';
import 'dots_solver.dart';

final _solvers = Expando<DotsSolver>();

/// Explains dots with [DotsSolver]: singles, dots and missing dots next to
/// known numbers, then pairs, missing dots next to open cells and runs of
/// dots, then probing.
class DotsExplainer extends LatinExplainer<DotsPuzzle> {
  const DotsExplainer();

  DotsSolver _solver(DotsPuzzle p) => _solvers[p] ??= DotsSolver.of(p);

  @override
  int get levels => 3;

  @override
  bool probes(int level) => level == 3;

  @override
  bool propagate(DotsPuzzle p, List<int> k, int level, ExplainTrace? t) => _solver(p).propagate(k, level, t);

  @override
  ExplainLine? describeRule(DotsPuzzle p, Fact f) {
    final n = p.n, sq = LatinSquare.of(n);
    final pos = p.size.pos;
    final at = cellTok(pos(f.slot));
    final a = f.args;
    final v = LatinSquare.digits(f.value).map(valTok).join(', ');
    final rule = DotsRule.values[f.rule - latinRuleCount];
    if (rule == DotsRule.run) {
      final u = a[0], run = {for (final i in a.skip(1)) pos(i)};
      final cells = cellsTok([...run]);
      if (u < n) return ExplainLine((l) => l.exDotsRunRow(at, cells, rowTok(u), v), run);
      return ExplainLine((l) => l.exDotsRunCol(at, cells, colTok(u - n), v), run);
    }
    final other = cellTok(pos(a[0])), seen = a[1];
    final known = LatinSquare.single(seen);
    final numbers = LatinSquare.digits(seen).map(valTok).join(', ');
    return ExplainLine(
      (l) => switch (rule) {
        DotsRule.hollow => known ? l.exDotsHollowOne(at, other, numbers, v) : l.exDotsHollowSome(at, other, numbers, v),
        DotsRule.filled when seen == sq.full => l.exDotsFilledAny(at, other, v),
        DotsRule.filled => known ? l.exDotsFilledOne(at, other, numbers, v) : l.exDotsFilledSome(at, other, numbers, v),
        DotsRule.none => l.exDotsNone(at, other, numbers, v),
        DotsRule.bare || DotsRule.run => l.exDotsBare(at, other, numbers, v),
      },
      <Pos>{pos(f.slot), pos(a[0])},
    );
  }
}
