import 'dart:math';

import '../../core/difficulty.dart';
import 'nines_model.dart';
import 'nines_solver.dart';

int ninesTier(Difficulty d) => switch (d) {
  Difficulty.easy => 1,
  Difficulty.medium => 2,
  _ => 3,
};

/// Random patches of shaded cells, a number on every cell, then numbers taken
/// away in random order while the difficulty's tier still solves the board
/// (easy keeps two in five). Medium and hard keep the best of several boards
/// by how far the tier below gets.
NinesPuzzle generateNines(GenParams params) {
  final n = params.size.rows, cells = n * n;
  final rng = Random(params.seed);
  final tier = ninesTier(params.difficulty);
  final blocks = ninesBlocksOf(n);
  final tries = switch (tier) {
    1 => 1,
    2 => 12,
    // Small boards seldom need probing, so there it takes more looking.
    _ => n <= 6 ? 400 : 40,
  };
  final fewest = tier == 1 ? (cells * 0.4).round() : 0;

  NinesPuzzle? best;
  var bestBelow = 0;
  for (var attempt = 0; attempt < tries; attempt++) {
    final shaded = _solvableLayout(n, tier, rng);
    final clues = <int?>[for (var i = 0; i < cells; i++) ninesCount(blocks[i], shaded)];
    var left = cells;
    final order = [for (var i = 0; i < cells; i++) i]..shuffle(rng);
    for (final i in order) {
      if (left <= fewest) break;
      final clue = clues[i];
      clues[i] = null;
      if (NinesSolver(NinesPuzzle(n: n, clues: clues, shaded: shaded)).slack(tier) == 0) {
        left--;
      } else {
        clues[i] = clue;
      }
    }
    final puzzle = NinesPuzzle(n: n, clues: clues, shaded: shaded);
    if (tier == 1) return puzzle;
    // The tier below should get stuck, the earlier the better.
    final below = NinesSolver(puzzle).slack(tier - 1);
    if (best == null || below > bestBelow) (best, bestBelow) = (puzzle, below);
    if (attempt >= 40 && bestBelow > 0) break;
    if (below >= (tier == 2 ? cells ~/ 2 : cells ~/ 4)) break;
  }
  return best!;
}

/// A layout [tier] solves with every number shown. Not all are: on boards
/// 5 or 8 cells wide even all the numbers can leave two answers.
List<bool> _solvableLayout(int n, int tier, Random rng) {
  final blocks = ninesBlocksOf(n);
  for (var attempt = 0; attempt < 500; attempt++) {
    final shaded = ninesLayout(n, rng);
    final clues = [for (final block in blocks) ninesCount(block, shaded)];
    if (NinesSolver(NinesPuzzle(n: n, clues: clues, shaded: shaded)).slack(tier) == 0) return shaded;
  }
  // Never seen: a full board, which tier 1 always solves.
  return List.filled(n * n, true);
}

/// Patches with ragged edges: random cells, then most cells take the side of
/// the majority of their block, until 35 to 65 % of the board is shaded.
List<bool> ninesLayout(int n, Random rng) {
  final blocks = ninesBlocksOf(n);
  final cells = n * n;
  var shaded = const <bool>[];
  for (var attempt = 0; attempt < 30; attempt++) {
    shaded = [for (var i = 0; i < cells; i++) rng.nextDouble() < 0.5];
    for (var pass = 0; pass < 2; pass++) {
      final before = List.of(shaded);
      for (var i = 0; i < cells; i++) {
        if (rng.nextDouble() < 0.3) continue;
        final twice = 2 * ninesCount(blocks[i], before);
        if (twice != blocks[i].length) shaded[i] = twice > blocks[i].length;
      }
    }
    final count = shaded.where((s) => s).length;
    if (count >= cells * 0.35 && count <= cells * 0.65) break;
  }
  return shaded;
}
