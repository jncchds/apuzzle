import 'dart:math';
import 'dart:typed_data';

import '../../core/difficulty.dart';
import '../../core/explain.dart';
import 'haunt_model.dart';

/// What a traced [HauntSolver.propagate] records ([Fact.rule]). [totalNeed]
/// and [last] record the monster placed, the others the monster ruled out.
enum HauntRule {
  /// With this monster here a number would see too many / could no longer
  /// see enough. Args: slot.
  many,
  few,

  /// All monsters of the kind are placed / every cell that can still hold
  /// one does. Args: how many there are.
  totalDone,
  totalNeed,

  /// One monster is left.
  last,

  /// No way to fill a sight line that meets the numbers at both its ends
  /// puts the monster here. Args: the two slots.
  fill,

  failEmpty,
  failMany,
  failFew,
  failTotalMany,
  failTotalFew,
  failFill,
}

/// The logic tier a difficulty is built for: 1 single numbers and totals,
/// 2 + every way to fill a sight line, 3 + probing.
int hauntTier(Difficulty d) => switch (d) {
  Difficulty.easy => 1,
  Difficulty.medium => 2,
  _ => 3,
};

const int _all = (1 << hauntKinds) - 1;

bool _single(int m) => m != 0 && m & (m - 1) == 0;
int _valueOf(int m) => m.bitLength - 1;

/// Candidate masks per cell (bit v: monster v; mirrors hold their own bit).
class HauntSolver {
  HauntSolver(this.p, {this.disabled = const {}})
    : _open = [
        for (var i = 0; i < p.solution.length; i++)
          if (!p.isMirror(i)) i,
      ];

  final HauntPuzzle p;

  /// Rules left out (for tests that check a board needs a rule).
  final Set<HauntRule> disabled;

  final List<int> _open;

  /// The start: every monster possible, shown cells settled.
  List<int> start() => [
    for (var i = 0; i < p.solution.length; i++) p.givenAt(i) == null ? _all : 1 << p.solution[i],
  ];

  /// Applies the rules up to [tier] (1 or 2) until nothing changes. False on
  /// a contradiction. With [tr], every deduction is recorded (see [HauntRule]).
  bool propagate(List<int> st, int tier, [ExplainTrace? tr]) {
    final sights = p.geo.sights;
    var changed = true;

    // Rules [v] out of [i]; false when nothing is left.
    bool remove(int i, int v, HauntRule rule, List<int> premises, List<int> args) {
      final bit = 1 << v;
      if (st[i] & bit == 0) return true;
      st[i] &= ~bit;
      changed = true;
      if (tr != null) {
        tr.fact(i, v, rule.index, premises: premises, args: args);
        if (_single(st[i])) tr.fact(i, _valueOf(st[i]), HauntRule.last.index, premises: [i]);
        if (st[i] == 0) tr.fail(HauntRule.failEmpty.index, premises: [i], args: [i]);
      }
      return st[i] != 0;
    }

    bool on(HauntRule r) => !disabled.contains(r);

    while (changed) {
      changed = false;

      // Each number by itself.
      for (var s = 0; s < sights.length; s++) {
        final cells = sights[s].cells, weights = sights[s].weights, want = p.counts[s];
        var least = 0, most = 0;
        for (var k = 0; k < cells.length; k++) {
          final (lo, hi) = _range(st[cells[k]], weights[k]);
          least += lo;
          most += hi;
        }
        if (least > want || most < want) {
          tr?.fail((least > want ? HauntRule.failMany : HauntRule.failFew).index, premises: cells, args: [s]);
          return false;
        }
        if (least == most) continue;
        for (var k = 0; k < cells.length; k++) {
          final i = cells[k], w = weights[k];
          if (_single(st[i])) continue;
          final (lo, hi) = _range(st[i], w);
          for (var v = 0; v < hauntKinds; v++) {
            if (st[i] & (1 << v) == 0) continue;
            if (least - lo + w[v] > want) {
              if (on(HauntRule.many) && !remove(i, v, HauntRule.many, cells, [s])) return false;
            } else if (most - hi + w[v] < want) {
              if (on(HauntRule.few) && !remove(i, v, HauntRule.few, cells, [s])) return false;
            }
          }
        }
      }

      // Totals.
      for (var v = 0; v < hauntKinds; v++) {
        final bit = 1 << v, want = p.totals[v];
        var sure = 0, can = 0;
        for (final i in _open) {
          if (st[i] == bit) sure++;
          if (st[i] & bit != 0) can++;
        }
        if (sure > want || can < want) {
          tr?.fail(
            (sure > want ? HauntRule.failTotalMany : HauntRule.failTotalFew).index,
            premises: [
              for (final i in _open)
                if (sure > want ? st[i] == bit : st[i] & bit == 0) i,
            ],
            args: [v, want],
          );
          return false;
        }
        if (sure == can) continue;
        if (sure == want && on(HauntRule.totalDone)) {
          final placed = tr == null
              ? const <int>[]
              : [
                  for (final i in _open)
                    if (st[i] == bit) i,
                ];
          for (final i in _open) {
            if (st[i] != bit && !remove(i, v, HauntRule.totalDone, placed, [want])) return false;
          }
        } else if (can == want && on(HauntRule.totalNeed)) {
          final out = tr == null
              ? const <int>[]
              : [
                  for (final i in _open)
                    if (st[i] & bit == 0) i,
                ];
          for (final i in _open) {
            if (st[i] & bit == 0 || st[i] == bit) continue;
            st[i] = bit;
            changed = true;
            tr?.fact(i, v, HauntRule.totalNeed.index, premises: out, args: [want]);
          }
        }
      }
      if (changed || tier < 2 || !on(HauntRule.fill)) continue;

      // Every way to fill a sight line, against the numbers at both ends.
      for (var s = 0; s < sights.length; s++) {
        final other = sights[s].exit, cells = sights[s].cells;
        if (other < s || cells.every((i) => _single(st[i]))) continue;
        final ok = _fills(st, s, other);
        if (ok == null) {
          tr?.fail(HauntRule.failFill.index, premises: cells, args: [s, other]);
          return false;
        }
        for (var k = 0; k < cells.length; k++) {
          final i = cells[k], gone = st[i] & ~ok[k];
          for (var v = 0; v < hauntKinds; v++) {
            if (gone & (1 << v) != 0 && !remove(i, v, HauntRule.fill, cells, [s, other])) return false;
          }
        }
        if (changed) break;
      }
    }
    return true;
  }

  /// The fewest and most times a cell of candidates [m] can be seen.
  static (int, int) _range(int m, List<int> w) {
    var lo = 99, hi = 0;
    for (var v = 0; v < hauntKinds; v++) {
      if (m & (1 << v) == 0) continue;
      lo = min(lo, w[v]);
      hi = max(hi, w[v]);
    }
    return (lo, hi);
  }

  /// The monsters each cell of the line between slots [a] and [b] takes in
  /// some way to meet both numbers, or null if there is none.
  List<int>? _fills(List<int> st, int a, int b) {
    final from = p.geo.sights[a], back = p.geo.sights[b];
    final cells = from.cells, n = cells.length;
    final wantA = p.counts[a], wantB = p.counts[b], w = wantB + 1;
    final other = [for (final i in cells) back.weights[back.cells.indexOf(i)]];
    // Forward: (seen from a, seen from b) reachable after k cells.
    final size = (wantA + 1) * w;
    final fwd = List.generate(n + 1, (_) => Uint8List(size));
    fwd[0][0] = 1;
    for (var k = 0; k < n; k++) {
      final m = st[cells[k]];
      for (var s = 0; s < size; s++) {
        if (fwd[k][s] == 0) continue;
        for (var v = 0; v < hauntKinds; v++) {
          if (m & (1 << v) == 0) continue;
          final x = s ~/ w + from.weights[k][v], y = s % w + other[k][v];
          if (x <= wantA && y <= wantB) fwd[k + 1][x * w + y] = 1;
        }
      }
    }
    if (fwd[n][size - 1] == 0) return null;
    // Backward: which of those lead to both numbers.
    final out = List.filled(n, 0);
    var good = Uint8List(size)..[size - 1] = 1;
    for (var k = n - 1; k >= 0; k--) {
      final m = st[cells[k]];
      final here = Uint8List(size);
      for (var s = 0; s < size; s++) {
        if (fwd[k][s] == 0) continue;
        for (var v = 0; v < hauntKinds; v++) {
          if (m & (1 << v) == 0) continue;
          final x = s ~/ w + from.weights[k][v], y = s % w + other[k][v];
          if (x > wantA || y > wantB || good[x * w + y] == 0) continue;
          here[s] = 1;
          out[k] |= 1 << v;
        }
      }
      good = here;
    }
    return out;
  }

  bool solved(List<int> st) => st.every(_single);

  /// True if [st] gets fully determined using logic up to [tier] (3 probes).
  bool solve(List<int> st, int tier) {
    if (!propagate(st, min(tier, 2))) return false;
    if (tier < 3) return solved(st);
    var progress = true;
    while (progress && !solved(st)) {
      progress = false;
      for (final i in _open) {
        for (var v = 0; v < hauntKinds; v++) {
          if (_single(st[i]) || st[i] & (1 << v) == 0) continue;
          final t = List.of(st)..[i] = 1 << v;
          if (propagate(t, 2)) continue;
          st[i] &= ~(1 << v);
          if (!propagate(st, 2)) return false;
          progress = true;
        }
      }
    }
    return solved(st);
  }

  /// The cells the logic of [tier] leaves open.
  List<int> stuck(int tier) {
    final st = start();
    solve(st, tier);
    return [
      for (final i in _open)
        if (!_single(st[i])) i,
    ];
  }

  /// The lowest tier that solves the board (4: none does).
  int grade() {
    for (var t = 1; t <= 3; t++) {
      if (solve(start(), t)) return t;
    }
    return 4;
  }

  int countSolutions({int limit = 2}) => _count(start(), limit);

  int _count(List<int> st, int limit) {
    if (!propagate(st, 2)) return 0;
    final i = st.indexWhere((m) => !_single(m));
    if (i < 0) return 1;
    var total = 0;
    for (var v = 0; v < hauntKinds && total < limit; v++) {
      if (st[i] & (1 << v) == 0) continue;
      total += _count(List.of(st)..[i] = 1 << v, limit - total);
    }
    return total;
  }
}
