import '../../core/grid.dart';
import '../../core/grid_graph.dart';
import '../../core/value_grid.dart';

const int cavernRock = 0;
const int cavernOpen = 1;

/// Grotto: fill cells with rock so that every number sees that many open
/// cells in its row and column, itself included, up to the rock or the edge.
/// Numbered cells stay open, the open cells form one area, and every rock
/// reaches the edge of the board through other rock, side by side. (So the
/// outline of the open cells is one loop that never touches itself.)
class CavernPuzzle implements ValueGridPuzzle {
  const CavernPuzzle({required this.n, required this.clues, required this.rock});

  final int n;

  /// The number in each cell, null where there is none.
  final List<int?> clues;

  /// Solution.
  final List<bool> rock;

  int get rockCount => rock.where((r) => r).length;

  @override
  GridSize get size => GridSize.square(n);
  @override
  int? givenAt(int index) => clues[index] != null ? cavernOpen : null;
  @override
  int solutionAt(int index) => rock[index] ? cavernRock : cavernOpen;

  Map<String, dynamic> toJson() => {
    'n': n,
    'clues': {
      for (var i = 0; i < clues.length; i++)
        if (clues[i] != null) '$i': clues[i],
    },
    'rock': [
      for (var i = 0; i < rock.length; i++)
        if (rock[i]) i,
    ],
  };

  factory CavernPuzzle.fromJson(Map<String, dynamic> j) {
    final n = j['n'] as int;
    final rock = List<bool>.filled(n * n, false);
    for (final i in (j['rock'] as List).cast<int>()) {
      rock[i] = true;
    }
    final clues = List<int?>.filled(n * n, null);
    for (final e in (j['clues'] as Map).entries) {
      clues[int.parse(e.key as String)] = e.value as int;
    }
    return CavernPuzzle(n: n, clues: clues, rock: rock);
  }
}

final _rays = <int, List<List<List<int>>>>{};

/// The cells each cell looks along, nearest first: up, right, down, left
/// (cached per size).
List<List<List<int>>> cavernRaysOf(int n) => _rays[n] ??= [
  for (var i = 0; i < n * n; i++)
    [
      [for (var y = i ~/ n - 1; y >= 0; y--) y * n + i % n],
      [for (var x = i % n + 1; x < n; x++) i ~/ n * n + x],
      [for (var y = i ~/ n + 1; y < n; y++) y * n + i % n],
      [for (var x = i % n - 1; x >= 0; x--) i ~/ n * n + x],
    ],
];

/// The cells [i] sees, itself included, when [open] says which cells let the view through.
int cavernSeen(int n, int i, bool Function(int) open) {
  var seen = 1;
  for (final ray in cavernRaysOf(n)[i]) {
    for (final j in ray) {
      if (!open(j)) break;
      seen++;
    }
  }
  return seen;
}

/// Whether cell [i] lies on the edge of the board.
bool cavernOnEdge(int n, int i) => i < n || i >= n * (n - 1) || i % n == 0 || i % n == n - 1;

/// The 2×2 blocks as (top-left, top-right, bottom-left, bottom-right).
Iterable<(int, int, int, int)> cavernBlocks(int n) sync* {
  for (var r = 0; r + 1 < n; r++) {
    for (var c = 0; c + 1 < n; c++) {
      final i = r * n + c;
      yield (i, i + 1, i + n, i + n + 1);
    }
  }
}

/// Cells breaking a rule for sure when [rock] cells are rock and [open] ones
/// stay open (by default every cell that isn't rock; numbers always are):
/// numbers that see too many cells or can't see enough, open cells cut off
/// from the rest, rock shut in by open cells, and blocks where rock and open
/// cells meet only at a corner. With every cell decided, no conflict means
/// the board is solved.
Set<int> cavernConflicts(CavernPuzzle p, List<bool> rock, {List<bool>? open}) {
  final n = p.n;
  final stays = [
    for (var i = 0; i < n * n; i++) !rock[i] && (p.clues[i] != null || open == null || open[i]),
  ];
  final bad = <int>{
    for (var i = 0; i < n * n; i++)
      if (rock[i] && p.clues[i] != null) i,
  };
  for (var i = 0; i < n * n; i++) {
    final want = p.clues[i];
    if (want == null) continue;
    if (cavernSeen(n, i, (j) => stays[j]) > want || cavernSeen(n, i, (j) => !rock[j]) < want) bad.add(i);
  }
  for (final (a, b, c, d) in cavernBlocks(n)) {
    if (rock[a] && rock[d] && stays[b] && stays[c] || rock[b] && rock[c] && stays[a] && stays[d]) {
      bad.addAll([a, b, c, d]);
    }
  }
  final nb = orthNeighbors(n, n);
  final parts = [
    for (final part in components(nb, (i) => !rock[i]))
      [
        for (final i in part)
          if (stays[i]) i,
      ],
  ]..sort((a, b) => a.length.compareTo(b.length));
  if (parts.isNotEmpty) parts.removeLast();
  parts.forEach(bad.addAll);
  for (final part in components(nb, (i) => !stays[i])) {
    if (!part.any((i) => cavernOnEdge(n, i))) bad.addAll(part.where((i) => rock[i]));
  }
  return bad;
}
