import 'dart:math';

import '../../core/difficulty.dart';
import 'haunt_model.dart';
import 'haunt_solver.dart';

/// Random mirrors with every other cell on some sight line, and few lines
/// that hold only mirrors.
List<int> _mirrors(int rows, int cols, Random rng) {
  final n = rows * cols;
  for (var attempt = 0; ; attempt++) {
    final want = (n * (0.24 + rng.nextDouble() * 0.12)).round();
    final cells = [for (var i = 0; i < n; i++) i]..shuffle(rng);
    final out = List.filled(n, hauntOpen);
    for (final i in cells.take(want)) {
      out[i] = rng.nextBool() ? hauntSlash : hauntBackslash;
    }
    if (_fine(rows, cols, out) || attempt >= 200) return out;
  }
}

bool _fine(int rows, int cols, List<int> mirrors) {
  final geo = HauntGeometry(rows, cols, mirrors);
  for (var i = 0; i < mirrors.length; i++) {
    if (mirrors[i] == hauntOpen && geo.through[i].isEmpty) return false;
  }
  return geo.sights.where((s) => s.cells.isEmpty).length <= 2;
}

/// Whether no kind of monster is rare on a board of [values].
bool _mixed(List<int> values) {
  final monsters = values.where((v) => v != hauntMirror).length;
  return [0, 1, 2].every((k) => values.where((v) => v == k).length >= monsters ~/ 6);
}

/// Random mirrors and monsters, then a local search: where the difficulty's
/// tier gets stuck, a monster there changes or a mirror comes, goes or turns,
/// kept when the logic gets no further behind. Medium and hard keep the best
/// of several boards by how much the tier below leaves open. Cells still open
/// at the end are shown from the start.
HauntPuzzle generateHaunt(GenParams params) {
  final rows = params.size.rows, cols = params.size.cols, n = rows * cols;
  final rng = Random(params.seed);
  final tier = hauntTier(params.difficulty);
  final tries = switch (tier) {
    1 => 1,
    2 => 8,
    _ => n <= 36 ? 12 : 4,
  };
  HauntPuzzle? best;
  var bestScore = 0;

  for (var attempt = 0; attempt < tries * 5; attempt++) {
    var mirrors = _mirrors(rows, cols, rng);
    List<int> draw() => [for (final m in mirrors) m == hauntOpen ? rng.nextInt(hauntKinds) : hauntMirror];
    var values = draw();
    for (var k = 0; k < 50 && !_mixed(values); k++) {
      values = draw();
    }
    final shown = <int>[];
    HauntPuzzle board() =>
        HauntPuzzle(rows: rows, cols: cols, solution: values, mirrors: mirrors, shown: List.of(shown)..sort());

    var open = HauntSolver(board()).stuck(tier);
    for (var step = 0; step < n * 4 && open.isNotEmpty; step++) {
      final (keepMirrors, keepValues) = (mirrors, values);
      mirrors = List.of(mirrors);
      values = List.of(values);
      final i = open[rng.nextInt(open.length)];
      if (rng.nextInt(4) == 0) {
        // A mirror near the stuck cell: add, turn or take one.
        final geo = board().geo;
        final sight = geo.sights[geo.through[i][rng.nextInt(geo.through[i].length)]];
        final j = sight.path[rng.nextInt(sight.path.length)];
        mirrors[j] = (mirrors[j] + 1 + rng.nextInt(2)) % 3;
        values[j] = mirrors[j] == hauntOpen ? rng.nextInt(hauntKinds) : hauntMirror;
        final count = mirrors.where((m) => m != hauntOpen).length;
        if (count > n * 0.4 || count < n * 0.2 || !_fine(rows, cols, mirrors)) {
          (mirrors, values) = (keepMirrors, keepValues);
          continue;
        }
      } else {
        values[i] = (values[i] + 1 + rng.nextInt(2)) % hauntKinds;
      }
      if (!_mixed(values)) {
        (mirrors, values) = (keepMirrors, keepValues);
        continue;
      }
      final next = HauntSolver(board()).stuck(tier);
      if (next.length <= open.length) {
        open = next;
      } else {
        (mirrors, values) = (keepMirrors, keepValues);
      }
    }
    while (open.isNotEmpty) {
      shown.add(open[rng.nextInt(open.length)]);
      open = HauntSolver(board()).stuck(tier);
    }
    final puzzle = board();
    // The tier below should get stuck, the further behind the better, and
    // shown monsters are a last resort.
    final below = tier == 1 ? 1 : HauntSolver(puzzle).stuck(tier - 1).length;
    final score = (below > 0 ? 1000 : 0) + min(below, n ~/ 2) * 4 - shown.length * 40;
    if (best == null || score > bestScore) (best, bestScore) = (puzzle, score);
    if (attempt >= tries - 1 && bestScore > 900) break;
  }
  return best!;
}
