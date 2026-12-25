import 'dart:math';

import '../../core/explain.dart';
import '../../core/grid_graph.dart';
import 'cavern_model.dart';

/// What a traced [CavernSolver.propagate] records ([Fact.rule]); [Fact.value]
/// is [cavernRock] or [cavernOpen]. Args name the number's cell and its
/// number (reach, close, ways and their fails) or the cells a rule is about.
enum CavernRule {
  reach,
  close,
  corner,
  exit,
  sealed,
  ways,
  cut,
  failMany,
  failFew,
  failCorner,
  failWays,
  failApart,
  failShut,
}

typedef _Set = void Function(int i, int v, CavernRule rule, List<int> premises, [List<int> args]);

/// Grotto logic on cell states: -1 undecided, [cavernRock], [cavernOpen].
/// Tier 1: a number that can't see enough in the other directions sees at
/// least that far in this one (`reach`), one that already sees all it may in
/// a direction has its view stopped there (`close`); open cells, or rocks,
/// never meet only at a corner (`corner`: the way round that joins them would
/// shut in one of the other two cells); an open group cut off but for one
/// cell takes it, and so does rock with one way left to the edge (`exit`);
/// cells rock cuts off from the open cells are rock, cells open cells cut off
/// from the edge are open (`sealed`). Tier 2: + every way to split a number's
/// view among the four directions, and cells that would cut the open cells
/// apart, or rock off from the edge (`cut`). Tier 3: + probing.
class CavernSolver {
  CavernSolver(this.p, {this.disabled = const {}})
    : n = p.n,
      cells = p.n * p.n,
      nb = orthNeighbors(p.n, p.n),
      rays = cavernRaysOf(p.n),
      blocks = cavernBlocks(p.n).toList() {
    numbers = [
      for (var i = 0; i < cells; i++)
        if (p.clues[i] != null) i,
    ];
    onEdge = [for (var i = 0; i < cells; i++) cavernOnEdge(n, i)];
    // The board's outside is one more cell of rock next to every edge cell.
    withOutside = [
      for (var i = 0; i < cells; i++) onEdge[i] ? [...nb[i], cells] : nb[i],
      [
        for (var i = 0; i < cells; i++)
          if (onEdge[i]) i,
      ],
    ];
  }

  final CavernPuzzle p;

  /// Rules left out (tests: whether a lesson's board needs its trick).
  final Set<CavernRule> disabled;
  final int n;
  final int cells;
  final List<List<int>> nb;
  final List<List<List<int>>> rays;
  final List<(int, int, int, int)> blocks;
  late final List<int> numbers;
  late final List<bool> onEdge;
  late final List<List<int>> withOutside;

  List<int> start() {
    final st = List<int>.filled(cells, -1);
    for (final i in numbers) {
      st[i] = cavernOpen;
    }
    return st;
  }

  /// Applies logic up to [tier] (1 or 2) in place; false on a contradiction.
  /// With [t], every deduction is recorded (see [CavernRule]).
  bool propagate(List<int> st, [int tier = 2, ExplainTrace? t]) {
    var changed = true;
    void set(int i, int v, CavernRule rule, List<int> premises, [List<int> args = const []]) {
      if (st[i] != -1 || disabled.contains(rule)) return;
      st[i] = v;
      changed = true;
      t?.fact(i, v, rule.index, premises: premises, args: args);
    }

    // Every pass but the last decides a cell.
    while (changed) {
      changed = false;
      for (final c in numbers) {
        if (!_bounds(st, c, set, t)) return false;
      }
      if (!_corners(st, set, t)) return false;
      if (changed) continue;
      _exits(st, set);
      if (changed) continue;
      if (!_connected(st, false, set, t)) return false;
      if (changed || tier < 2) continue;
      for (final c in numbers) {
        if (!_ways(st, c, set, t)) return false;
        if (changed) break;
      }
      if (changed) continue;
      if (!_connected(st, true, set, t)) return false;
    }
    return true;
  }

  /// How far along each ray of [c] the view surely reaches (leading open
  /// cells) and may reach (leading cells that aren't rock).
  (List<int>, List<int>) _reach(List<int> st, int c) {
    final lo = [0, 0, 0, 0], hi = [0, 0, 0, 0];
    for (var d = 0; d < 4; d++) {
      final ray = rays[c][d];
      var k = 0;
      while (k < ray.length && st[ray[k]] == cavernOpen) {
        k++;
      }
      lo[d] = k;
      while (k < ray.length && st[ray[k]] != cavernRock) {
        k++;
      }
      hi[d] = k;
    }
    return (lo, hi);
  }

  /// The cells a rule about [c] looks at: its view as far as it may reach,
  /// and the rock that stops it.
  List<int> _view(int c, List<int> hi) => [
    c,
    for (var d = 0; d < 4; d++) ...rays[c][d].take(hi[d] + 1),
  ];

  bool _bounds(List<int> st, int c, _Set set, ExplainTrace? t) {
    final want = p.clues[c]! - 1;
    final (lo, hi) = _reach(st, c);
    final sumLo = lo.reduce((a, b) => a + b), sumHi = hi.reduce((a, b) => a + b);
    List<int> view() => t == null ? const [] : _view(c, hi);
    if (sumLo > want) {
      t?.fail(CavernRule.failMany.index, premises: view(), args: [c, want + 1]);
      return false;
    }
    if (sumHi < want) {
      t?.fail(CavernRule.failFew.index, premises: view(), args: [c, want + 1]);
      return false;
    }
    for (var d = 0; d < 4; d++) {
      final ray = rays[c][d];
      final need = want - (sumHi - hi[d]);
      if (need > lo[d]) {
        final premises = view();
        for (var k = lo[d]; k < need; k++) {
          set(ray[k], cavernOpen, CavernRule.reach, premises, [c, want + 1]);
        }
      }
      final cap = want - (sumLo - lo[d]);
      if (cap == lo[d] && lo[d] < ray.length && st[ray[lo[d]]] == -1) {
        set(ray[lo[d]], cavernRock, CavernRule.close, view(), [c, want + 1]);
      }
    }
    return true;
  }

  /// Two cells of a kind across a block's diagonal need a third one between them.
  bool _corners(List<int> st, _Set set, ExplainTrace? t) {
    for (final (a, b, c, d) in blocks) {
      for (final (x, y, u, v) in [(a, d, b, c), (b, c, a, d)]) {
        final kind = st[x];
        if (kind == -1 || st[y] != kind) continue;
        final other = 1 - kind;
        if (st[u] == other && st[v] == other) {
          t?.fail(CavernRule.failCorner.index, premises: [a, b, c, d], args: [x, y, u, v]);
          return false;
        }
        if (st[u] == other) set(v, kind, CavernRule.corner, [x, y, u], [x, y, u]);
        if (st[v] == other) set(u, kind, CavernRule.corner, [x, y, v], [x, y, v]);
      }
    }
    return true;
  }

  /// Groups of decided cells with one way on take it: open cells while there
  /// are others, rock that isn't on the edge.
  void _exits(List<int> st, _Set set) {
    final opens = st.where((v) => v == cavernOpen).length;
    final seen = List<bool>.filled(cells, false);
    for (var i = 0; i < cells; i++) {
      if (st[i] == -1 || seen[i]) continue;
      final kind = st[i];
      final group = [i], walls = <int>{}, exits = <int>{};
      seen[i] = true;
      var edge = onEdge[i];
      for (var h = 0; h < group.length; h++) {
        for (final j in nb[group[h]]) {
          if (st[j] == kind) {
            if (seen[j]) continue;
            seen[j] = true;
            edge = edge || onEdge[j];
            group.add(j);
          } else {
            (st[j] == -1 ? exits : walls).add(j);
          }
        }
      }
      if (exits.length != 1 || (kind == cavernOpen ? group.length == opens : edge)) continue;
      set(exits.single, kind, CavernRule.exit, [...group, ...walls], [i]);
      // The groups have changed: one at a time.
      return;
    }
  }

  /// Checks that the open cells can still meet and all rock can still reach
  /// the edge, and settles cells that no longer can; with [force], also the
  /// cells that would come between them.
  bool _connected(List<int> st, bool force, _Set set, ExplainTrace? t) {
    final root = st.indexOf(cavernOpen);
    final outside = [...st, cavernRock];
    for (final kind in const [cavernOpen, cavernRock]) {
      final from = kind == cavernOpen ? root : cells;
      if (from < 0) continue;
      final graph = kind == cavernOpen ? nb : withOutside;
      final (disc, forced) = _scan(outside, graph, from, kind);
      for (var i = 0; i < cells; i++) {
        if (disc[i] >= 0 || st[i] == 1 - kind) continue;
        final walls = t == null ? const <int>[] : _part(st, i, kind, -1).$2;
        if (st[i] == kind) {
          if (kind == cavernOpen) {
            t?.fail(CavernRule.failApart.index, premises: [...walls, i, root], args: [root, i]);
          } else {
            t?.fail(CavernRule.failShut.index, premises: [...walls, i], args: [i]);
          }
          return false;
        }
        set(i, 1 - kind, CavernRule.sealed, walls);
      }
      if (!force) continue;
      for (final u in forced) {
        if (st[u] != -1) continue;
        set(u, kind, CavernRule.cut, t == null ? const [] : _cutReason(st, u, kind, root));
      }
    }
    return true;
  }

  /// Depth-first over the cells of [st] that are or may be [kind], from
  /// [root]: when each was found (-1: never), and the undecided cells without
  /// which some [kind] cell can't be reached.
  (List<int>, List<int>) _scan(List<int> st, List<List<int>> graph, int root, int kind) {
    final disc = List<int>.filled(st.length, -1), low = List<int>.filled(st.length, 0);
    final sub = List<int>.filled(st.length, 0);
    final forced = <int>[];
    var time = 0;
    void dfs(int u, int parent) {
      disc[u] = low[u] = time++;
      sub[u] = st[u] == kind ? 1 : 0;
      var cuts = false;
      for (final v in graph[u]) {
        if (v == st.length || st[v] == 1 - kind) continue;
        if (disc[v] < 0) {
          dfs(v, u);
          sub[u] += sub[v];
          low[u] = min(low[u], low[v]);
          if (low[v] >= disc[u] && sub[v] > 0) cuts = true;
        } else if (v != parent) {
          low[u] = min(low[u], disc[v]);
        }
      }
      if (cuts && st[u] == -1) forced.add(u);
    }

    dfs(root, -1);
    return (disc, forced);
  }

  /// The cells that are or may be [kind] joined to [from] without [skip],
  /// and the cells of the other kind around them.
  (List<int>, List<int>) _part(List<int> st, int from, int kind, int skip) {
    final part = [from], seen = {from, skip}, walls = <int>[];
    for (var h = 0; h < part.length; h++) {
      for (final j in nb[part[h]]) {
        if (!seen.add(j)) continue;
        (st[j] == 1 - kind ? walls : part).add(j);
      }
    }
    return (part, walls);
  }

  /// Why [u] has to be [kind]: without it, a part with a [kind] cell in it is
  /// walled off. The part with the shortest wall, and its cell.
  List<int> _cutReason(List<int> st, int u, int kind, int root) {
    List<int>? best;
    for (final from in nb[u]) {
      if (st[from] == 1 - kind) continue;
      final (part, walls) = _part(st, from, kind, u);
      final own = part.where((i) => st[i] == kind).firstOrNull;
      if (own == null || kind == cavernRock && part.any((i) => onEdge[i])) continue;
      final reason = [...walls, own];
      if (best == null || reason.length < best.length) best = reason;
    }
    return best ?? const [];
  }

  /// Every way to split the view of [c] among its four directions, each
  /// ending at the edge or at a cell that can still be rock; cells every way
  /// sees stay open, cells every way stops at are rock.
  bool _ways(List<int> st, int c, _Set set, ExplainTrace? t) {
    final want = p.clues[c]! - 1;
    final (lo, hi) = _reach(st, c);
    final lengths = [
      for (var d = 0; d < 4; d++)
        [
          for (var k = lo[d]; k <= hi[d]; k++)
            if (k == rays[c][d].length || st[rays[c][d][k]] != cavernOpen) k,
        ],
    ];
    final least = [n, n, n, n], most = [-1, -1, -1, -1];
    void use(int d, int k) {
      least[d] = min(least[d], k);
      most[d] = max(most[d], k);
    }

    for (final a in lengths[0]) {
      for (final b in lengths[1]) {
        for (final e in lengths[2]) {
          final f = want - a - b - e;
          if (!lengths[3].contains(f)) continue;
          use(0, a);
          use(1, b);
          use(2, e);
          use(3, f);
        }
      }
    }
    final premises = t == null ? const <int>[] : _view(c, hi);
    if (most[0] < 0) {
      t?.fail(CavernRule.failWays.index, premises: premises, args: [c, want + 1]);
      return false;
    }
    for (var d = 0; d < 4; d++) {
      final ray = rays[c][d];
      for (var k = lo[d]; k < least[d]; k++) {
        set(ray[k], cavernOpen, CavernRule.ways, premises, [c, want + 1]);
      }
      if (least[d] == most[d] && least[d] < ray.length) {
        set(ray[least[d]], cavernRock, CavernRule.ways, premises, [c, want + 1]);
      }
    }
    return true;
  }

  /// Solves in place with logic up to [tier]; false on a contradiction.
  bool solve(List<int> st, int tier) {
    if (!propagate(st, tier.clamp(1, 2))) return false;
    if (tier < 3) return true;
    var progress = true;
    while (progress && st.contains(-1)) {
      progress = false;
      for (var i = 0; i < cells; i++) {
        if (st[i] != -1) continue;
        for (final v in const [cavernRock, cavernOpen]) {
          if (propagate(List.of(st)..[i] = v)) continue;
          st[i] = 1 - v;
          if (!propagate(st)) return false;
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
    if (!solve(st, tier)) return cells + 1;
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
    void rec(List<int> st) {
      if (total >= limit || ++nodes > budget) return;
      if (!propagate(st)) return;
      final i = st.indexOf(-1);
      if (i < 0) {
        total++;
        return;
      }
      for (final v in const [cavernRock, cavernOpen]) {
        rec(List.of(st)..[i] = v);
      }
    }

    rec(start());
    return nodes > budget ? -1 : total;
  }
}
