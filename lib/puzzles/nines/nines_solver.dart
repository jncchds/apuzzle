import '../../core/explain.dart';
import 'nines_model.dart';

/// What a traced [NinesSolver.propagate] records ([Fact.rule]); [Fact.value]
/// is [ninesShade] or [ninesKeep]. Args: the number's cell, for the pair
/// rules then the other number's cell and the shaded cells the first (for
/// [pairShade]) still needs and the most, or least, the two can share.
enum NinesRule { full, done, pairShade, pairKeep, failMany, failFew, failPair }

/// Moss logic on cell states: -1 undecided, [ninesShade], [ninesKeep].
/// Tier 1: a number that has all its shaded cells keeps the rest of its block
/// (`done`), one that needs every open cell shades them (`full`). Tier 2: +
/// two numbers whose blocks overlap: the second lets the shared cells take at
/// most so many shaded cells, so the first needs all its other cells
/// (`pairShade`), or it puts so many there that the first has all it needs
/// (`pairKeep`). Tier 3: + probing.
class NinesSolver {
  NinesSolver(this.p) : n = p.n, blocks = ninesBlocksOf(p.n) {
    numbers = [
      for (var i = 0; i < n * n; i++)
        if (p.clues[i] != null) i,
    ];
    // Numbers at most two steps apart share cells.
    near = {
      for (final a in numbers)
        a: [
          for (final b in numbers)
            if (a != b && (a ~/ n - b ~/ n).abs() <= 2 && (a % n - b % n).abs() <= 2) b,
        ],
    };
  }

  final NinesPuzzle p;
  final int n;
  final List<List<int>> blocks;
  late final List<int> numbers;
  late final Map<int, List<int>> near;

  List<int> start() => List<int>.filled(n * n, -1);

  bool _inBlock(int i, int c) => (i ~/ n - c ~/ n).abs() <= 1 && (i % n - c % n).abs() <= 1;

  /// The shaded cells number [c] still needs, and its open cells.
  (int, int) _left(List<int> st, int c) {
    var need = p.clues[c]!, open = 0;
    for (final i in blocks[c]) {
      if (st[i] == ninesShade) need--;
      if (st[i] == -1) open++;
    }
    return (need, open);
  }

  /// Applies logic up to [tier] (1 or 2) in place; false on a contradiction.
  /// With [from], only that cell changed since logic last came to rest.
  /// With [t], every deduction is recorded (see [NinesRule]).
  bool propagate(List<int> st, {int tier = 2, int? from, ExplainTrace? t}) {
    // Numbers to look at again, first in first out so stories stay short.
    final queue = <int>[], pairs = <int>{};
    final queued = List<bool>.filled(n * n, false);
    void touch(int c) {
      if (p.clues[c] == null) return;
      pairs.add(c);
      if (queued[c]) return;
      queued[c] = true;
      queue.add(c);
    }

    void set(int i, int v, NinesRule rule, List<int> premises, List<int> args) {
      if (st[i] != -1) return;
      st[i] = v;
      blocks[i].forEach(touch);
      t?.fact(i, v, rule.index, premises: premises, args: args);
    }

    (from == null ? numbers : blocks[from]).forEach(touch);
    var head = 0;
    while (true) {
      while (head < queue.length) {
        final c = queue[head++];
        queued[c] = false;
        final (need, open) = _left(st, c);
        if (need < 0 || need > open) {
          final rule = need < 0 ? NinesRule.failMany : NinesRule.failFew;
          t?.fail(rule.index, premises: blocks[c], args: [c]);
          return false;
        }
        if (open == 0 || need != 0 && need != open) continue;
        final premises = [
          for (final i in blocks[c])
            if (st[i] != -1) i,
        ];
        for (final i in blocks[c]) {
          if (need == 0) {
            set(i, ninesKeep, NinesRule.done, premises, [c]);
          } else {
            set(i, ninesShade, NinesRule.full, premises, [c]);
          }
        }
      }
      if (tier < 2 || pairs.isEmpty) return true;
      final a = pairs.first;
      pairs.remove(a);
      for (final b in near[a]!) {
        if (!_pair(st, a, b, set, t) || !_pair(st, b, a, set, t)) return false;
        // Simple rules first again; the rest of the pairs of [a] stay due.
        if (head < queue.length) {
          pairs.add(a);
          break;
        }
      }
    }
  }

  /// What number [b] says about the cells only number [a] counts.
  bool _pair(
    List<int> st,
    int a,
    int b,
    void Function(int, int, NinesRule, List<int>, List<int>) set,
    ExplainTrace? t,
  ) {
    final (needA, openA) = _left(st, a);
    final (needB, openB) = _left(st, b);
    var shared = 0;
    for (final i in blocks[a]) {
      if (st[i] == -1 && _inBlock(i, b)) shared++;
    }
    if (shared == 0) return true;
    final onlyA = openA - shared, onlyB = openB - shared;
    // Fewest shaded cells [b] needs among the shared ones.
    final least = needB - onlyB;
    List<int> premises() => t == null
        ? const []
        : [
            for (final i in {...blocks[a], ...blocks[b]})
              if (st[i] != -1) i,
          ];
    if (least > needA) {
      t?.fail(NinesRule.failPair.index, premises: premises(), args: [a, b]);
      return false;
    }
    if (onlyA == 0) return true;
    final NinesRule rule;
    if (needA - needB == onlyA) {
      rule = NinesRule.pairShade;
    } else if (least == needA) {
      rule = NinesRule.pairKeep;
    } else {
      return true;
    }
    final from = premises();
    final args = [a, b, needA, rule == NinesRule.pairShade ? needB : least];
    for (final i in blocks[a]) {
      if (!_inBlock(i, b)) set(i, rule == NinesRule.pairShade ? ninesShade : ninesKeep, rule, from, args);
    }
    return true;
  }

  /// Solves in place with logic up to [tier]; false on a contradiction.
  bool solve(List<int> st, int tier) {
    if (!propagate(st, tier: tier.clamp(1, 2))) return false;
    if (tier < 3) return true;
    var progress = true;
    while (progress && st.contains(-1)) {
      progress = false;
      for (var i = 0; i < st.length; i++) {
        if (st[i] != -1) continue;
        for (final v in const [ninesShade, ninesKeep]) {
          if (propagate(List.of(st)..[i] = v, from: i)) continue;
          st[i] = 1 - v;
          if (!propagate(st, from: i)) return false;
          progress = true;
          break;
        }
      }
    }
    return true;
  }

  /// Cells logic up to [tier] leaves open (all cells + 1 on a contradiction).
  int slack(int tier) {
    final st = start();
    if (!solve(st, tier)) return st.length + 1;
    return st.where((x) => x == -1).length;
  }

  /// Lowest tier (1..3) that solves the board, or 4.
  int grade() {
    for (var t = 1; t <= 3; t++) {
      if (slack(t) == 0) return t;
    }
    return 4;
  }

  /// Number of solutions (up to [limit]), or -1 if the search gets too big.
  int countSolutions({int limit = 2, int budget = 100000}) {
    var nodes = 0, total = 0;
    void rec(List<int> st, int? from) {
      if (total >= limit || ++nodes > budget) return;
      if (!propagate(st, from: from)) return;
      final i = st.indexOf(-1);
      if (i < 0) {
        total++;
        return;
      }
      for (final v in const [ninesShade, ninesKeep]) {
        rec(List.of(st)..[i] = v, i);
      }
    }

    rec(start(), null);
    return nodes > budget ? -1 : total;
  }
}
