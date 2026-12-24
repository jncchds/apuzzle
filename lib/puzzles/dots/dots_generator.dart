import 'dart:math';

import '../../core/difficulty.dart';
import '../../core/latin_square.dart';
import 'dots_model.dart';
import 'dots_solver.dart';

/// Logic tier of a difficulty: dots and singles, + runs of dots, missing dots
/// next to open cells and pairs, + probing.
int dotsTier(Difficulty d) => switch (d) {
  Difficulty.easy => 1,
  Difficulty.medium => 2,
  _ => 3,
};

/// Random Latin square → every dot it needs → digits given where the tier's
/// logic stalls → givens taken away while the tier still solves it. Every dot
/// is always shown, so only the square and the givens make a board harder:
/// medium and hard look for one the tier below can't finish (rare for hard on
/// tiny boards, hence the many tries there). Easy boards then get givens back
/// until they have about one per line.
DotsPuzzle generateDots(GenParams params) {
  final n = params.size.rows;
  final rng = Random(params.seed);
  final tier = dotsTier(params.difficulty);
  final sq = LatinSquare.of(n);
  DotsPuzzle? fallback;
  var fallbackHolds = false;

  for (var attempt = 0; attempt < (n <= 5 ? 400 : 60); attempt++) {
    final solution = sq.random(rng);
    final givens = List<int?>.filled(n * n, null);
    final kinds = [
      for (final (a, b) in dotsEdges(n)) _kindOf(solution[a], solution[b], rng),
    ];
    final puzzle = DotsPuzzle(n: n, kinds: kinds, givens: givens, solution: solution);
    final solver = DotsSolver.of(puzzle);
    bool solves(int tier) => solver.solve(solver.start(givens), tier);

    // Hard boards are filled up without probing first (much cheaper), then
    // stripped with it.
    while (true) {
      final c = solver.start(givens);
      if (solver.solve(c, min(tier, 2))) break;
      final open = [
        for (var i = 0; i < c.length; i++)
          if (!LatinSquare.single(c[i])) i,
      ];
      final i = open[rng.nextInt(open.length)];
      givens[i] = solution[i];
    }
    for (final i in [for (var i = 0; i < n * n; i++) i]..shuffle(rng)) {
      if (givens[i] == null) continue;
      givens[i] = null;
      if (!solves(tier)) givens[i] = solution[i];
    }
    if (tier == 1) {
      final blank = [
        for (var i = 0; i < n * n; i++)
          if (givens[i] == null) i,
      ]..shuffle(rng);
      final missing = n - (n * n - blank.length);
      for (final i in blank.take(max(0, missing))) {
        givens[i] = solution[i];
      }
      return puzzle;
    }
    if (!solves(tier - 1)) return puzzle;
    // Next best: at least tier 1 is stuck.
    final holds = !solves(1);
    if (fallback == null || holds && !fallbackHolds) {
      fallback = puzzle;
      fallbackHolds = holds;
    }
  }
  return fallback!;
}

DotKind _kindOf(int a, int b, Random rng) {
  final fits = [
    for (final kind in [DotKind.hollow, DotKind.filled])
      if (dotsFit(kind, a, b)) kind,
  ];
  if (fits.isEmpty) return DotKind.none;
  return fits.length == 1 ? fits.first : fits[rng.nextInt(2)];
}
