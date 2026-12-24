import '../../core/explain.dart';
import '../../core/latin_square.dart';
import 'dots_model.dart';

/// The dot rules on top of [LatinRule], recorded with the id
/// `latinRuleCount + index`; eliminations carry the removed digits as
/// [Fact.value] (a mask):
/// - [hollow], [filled]: a cell can't hold a number that no number left in the
///   neighbour across the dot goes with (args: neighbour, its candidates);
/// - [none]: no dot next to a placed number rules out the numbers that would
///   need one (args: neighbour, its candidates);
/// - [bare]: the same next to a cell with several candidates, when every one
///   of them would need a dot (args: neighbour, its candidates);
/// - [run]: cells of one line joined by dots all hold different numbers, so
///   only the ways to fill the whole run count (args: line, the cells...).
enum DotsRule {
  hollow,
  filled,
  none,
  bare,
  run;

  int get id => latinRuleCount + index;
}

/// Three or more cells in a row of line [line], each joined to the next by a
/// dot; [kinds] are the dots between them.
class _Run {
  const _Run(this.line, this.cells, this.kinds);

  final int line;
  final List<int> cells;
  final List<DotKind> kinds;
}

/// Candidate logic for dots. Tier 1: the Latin singles, both kinds of dots,
/// and missing dots next to placed numbers. Tier 2: + naked pairs, missing
/// dots next to cells still open, and runs of dots in a line. Tier 3: +
/// probing. All sound, so a full solve proves the solution unique.
class DotsSolver {
  DotsSolver(this.n, this.edges, {this.disabled = const {}}) : sq = LatinSquare.of(n), _partners = _partnersOf(n) {
    final kinds = {for (final e in edges) (e.a, e.b): e.kind};
    for (var u = 0; u < sq.lines.length; u++) {
      final line = sq.lines[u];
      for (var from = 0; from < n; from++) {
        var to = from;
        while (to + 1 < n && (kinds[(line[to], line[to + 1])] ?? DotKind.none) != DotKind.none) {
          to++;
        }
        if (to - from >= 2) {
          _runs.add(
            _Run(u, line.sublist(from, to + 1), [for (var q = from; q < to; q++) kinds[(line[q], line[q + 1])]!]),
          );
        }
        from = to;
      }
    }
  }

  DotsSolver.of(DotsPuzzle p, {Set<DotsRule> disabled = const {}}) : this(p.n, p.edges, disabled: disabled);

  final int n;
  final List<DotEdge> edges;

  /// Rules left out, for tests.
  final Set<DotsRule> disabled;
  final LatinSquare sq;
  final List<_Run> _runs = [];

  /// By kind, then candidate mask of a cell: the digits that go with at least
  /// one of them across that kind.
  final List<List<int>> _partners;

  static final _cache = <int, List<List<int>>>{};
  static List<List<int>> _partnersOf(int n) => _cache.putIfAbsent(n, () {
    return [
      for (final kind in DotKind.values)
        [
          for (var m = 0; m < 1 << n; m++)
            [
              for (var d = 0; d < n; d++)
                if (LatinSquare.digits(m).any((x) => dotsFit(kind, d, x))) 1 << d,
            ].fold(0, (a, b) => a | b),
        ],
    ];
  });

  List<int> start(List<int?> givens) => sq.start(givens);

  /// Applies the rules of [tier] (1 or 2) in place until nothing changes;
  /// false on a contradiction. With [t], every deduction is recorded.
  bool propagate(List<int> c, int tier, [ExplainTrace? t]) {
    while (true) {
      if (!sq.propagate(c, pairs: tier >= 2, t: t)) return false;
      final near = _neighbours(c, tier, t);
      if (near != 0) {
        if (near < 0) return false;
        continue;
      }
      if (tier < 2) return true;
      final runs = _fillRuns(c, t);
      if (runs <= 0) return runs == 0;
    }
  }

  /// -1 on a contradiction, 1 if something was ruled out, else 0.
  int _neighbours(List<int> c, int tier, ExplainTrace? t) {
    var changed = 0;
    for (final e in edges) {
      for (final (x, y) in [(e.a, e.b), (e.b, e.a)]) {
        final seen = c[y];
        final gone = c[x] & ~_partners[e.kind.index][seen];
        if (gone == 0) continue;
        final rule = switch (e.kind) {
          DotKind.hollow => DotsRule.hollow,
          DotKind.filled => DotsRule.filled,
          DotKind.none => LatinSquare.single(seen) ? DotsRule.none : DotsRule.bare,
        };
        if (rule == DotsRule.bare && tier < 2 || disabled.contains(rule)) continue;
        changed = 1;
        if (!sq.remove(c, x, gone, rule.id, t: t, premises: [y], args: [y, seen])) return -1;
      }
    }
    return changed;
  }

  int _fillRuns(List<int> c, ExplainTrace? t) {
    if (disabled.contains(DotsRule.run)) return 0;
    var changed = 0;
    for (final r in _runs) {
      final fits = sq.lineFills(
        [for (final i in r.cells) c[i]],
        (_) => true,
        prefix: (fill, k) => k < 2 || dotsFit(r.kinds[k - 2], fill[k - 2], fill[k - 1]),
      );
      for (var q = 0; q < r.cells.length; q++) {
        final x = r.cells[q], gone = c[x] & ~fits[q];
        if (gone == 0) continue;
        changed = 1;
        final ok = sq.remove(c, x, gone, DotsRule.run.id, t: t, premises: r.cells, args: [r.line, ...r.cells]);
        if (!ok) return -1;
      }
    }
    return changed;
  }

  /// Solves [c] in place with the rules up to [tier] (3 probes); true if
  /// every cell is known.
  bool solve(List<int> c, int tier) {
    final ok = tier >= 3 ? sq.probe(c, (x) => propagate(x, 2)) : propagate(c, tier);
    return ok && sq.solved(c);
  }

  int countSolutions(List<int> c, {int limit = 2}) => sq.countSolutions(c, (x) => propagate(x, 2), limit: limit);
}
