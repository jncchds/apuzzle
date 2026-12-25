import 'dart:math';

import '../../core/difficulty.dart';
import '../../core/grid_graph.dart';
import 'cavern_model.dart';
import 'cavern_solver.dart';

int cavernTier(Difficulty d) => switch (d) {
  Difficulty.easy => 1,
  Difficulty.medium => 2,
  _ => 3,
};

/// Rock grown in from the edge (see [cavernLayout]), a number on every open
/// cell, which tier 1 always solves, then numbers taken away in random order
/// while the difficulty's tier still solves the board (on hard first with
/// tier 2, then with probing). Medium and hard keep the best of several
/// boards by how far the tier below gets.
CavernPuzzle generateCavern(GenParams params) {
  final n = params.size.rows, cells = n * n;
  final rng = Random(params.seed);
  final tier = cavernTier(params.difficulty);
  final tries = switch (params.difficulty) {
    Difficulty.easy => 1,
    Difficulty.medium => 8,
    _ => 10,
  };
  CavernPuzzle? best;
  var bestScore = 0;

  // Small boards sometimes need a few more tries to stump the tier below.
  for (var attempt = 0; attempt < tries * 6; attempt++) {
    final rock = cavernLayout(n, rng);
    final clues = <int?>[for (var i = 0; i < cells; i++) rock[i] ? null : cavernSeen(n, i, (j) => !rock[j])];
    CavernPuzzle board() => CavernPuzzle(n: n, clues: List.of(clues), rock: rock);
    final order = [
      for (var i = 0; i < cells; i++)
        if (clues[i] != null) i,
    ]..shuffle(rng);
    for (final t in {min(tier, 2), tier}) {
      for (final i in order) {
        final keep = clues[i];
        if (keep == null) continue;
        clues[i] = null;
        if (CavernSolver(board()).slack(t) != 0) clues[i] = keep;
      }
    }
    final puzzle = board();
    if (tier == 1) return puzzle;
    // Score: the tier below should get stuck, the further behind the better.
    final below = CavernSolver(puzzle).slack(tier - 1);
    final score = (below > 0 ? 1000 : 0) + min(below, cells ~/ 3) * 4;
    if (best == null || score > bestScore) (best, bestScore) = (puzzle, score);
    if (below >= cells ~/ 3 || attempt >= tries - 1 && bestScore > 1000) break;
  }
  return best!;
}

/// Rock eating into the board from its edge, a cell at a time, while the open
/// cells stay in one piece: about half of the board. Of a few random cells
/// the one that makes the longest, thinnest rock is taken; boards differ in
/// how eagerly rock breaks up open blocks, so some wind around in narrow
/// passages and some keep a few wide spots.
List<bool> cavernLayout(int n, Random rng) {
  final cells = n * n;
  final nb = orthNeighbors(n, n);
  final blocks = cavernBlocks(n).toList();
  final rock = List<bool>.filled(cells, false);
  final target = (cells * (0.4 + rng.nextDouble() * 0.12)).round();
  final narrow = rng.nextInt(3);
  // Cells that would cut the open cells: they never stop doing so.
  final dead = List<bool>.filled(cells, false);
  for (var count = 0; count < target;) {
    final front = [
      for (var i = 0; i < cells; i++)
        if (!rock[i] && !dead[i] && (cavernOnEdge(n, i) || nb[i].any((j) => rock[j]))) i,
    ];
    if (front.isEmpty) break;
    int rate(int i) {
      var score = rng.nextInt(3) - 2 * nb[i].where((j) => rock[j]).length;
      for (final (a, b, c, d) in blocks) {
        if ((i == a || i == b || i == c || i == d) && !rock[a] && !rock[b] && !rock[c] && !rock[d]) score += narrow;
      }
      return score;
    }

    var pick = -1, best = 0;
    for (var k = 0; k < 3; k++) {
      final i = front[rng.nextInt(front.length)];
      final score = rate(i);
      if (pick < 0 || score > best) (pick, best) = (i, score);
    }
    rock[pick] = true;
    if (components(nb, (j) => !rock[j]).length == 1) {
      count++;
    } else {
      rock[pick] = false;
      dead[pick] = true;
    }
  }
  return rock;
}
