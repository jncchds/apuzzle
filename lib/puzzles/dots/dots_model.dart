import '../../core/grid.dart';
import '../../core/latin_square.dart';

/// How two neighbouring numbers relate, which is what the board shows between
/// their cells: no dot, a hollow one (one apart) or a filled one (one is
/// double the other). 1 and 2 are both, so either dot can stand there.
enum DotKind { none, hollow, filled }

/// Whether digits [a] and [b] (0-based: digit d shows as d + 1) may stand on
/// the two sides of [kind]. Equal digits never do, since the cells share a
/// line.
bool dotsFit(DotKind kind, int a, int b) {
  final apart = (a - b).abs() == 1;
  final double = a + 1 == 2 * (b + 1) || b + 1 == 2 * (a + 1);
  return switch (kind) {
    DotKind.none => a != b && !apart && !double,
    DotKind.hollow => apart,
    DotKind.filled => double,
  };
}

/// Two neighbouring cells ([a] before [b]) and what is shown between them.
typedef DotEdge = ({int a, int b, DotKind kind});

/// The pairs of neighbouring cells of an [n]×[n] grid, each with its right
/// neighbour, then the one below, in reading order.
List<(int, int)> dotsEdges(int n) => [
  for (var i = 0; i < n * n; i++) ...[if (i % n < n - 1) (i, i + 1), if (i ~/ n < n - 1) (i, i + n)],
];

/// A Latin square of 1..n (digits 0..n-1) with every pair of neighbours that
/// are one apart or double marked, and a few given digits.
class DotsPuzzle implements LatinPuzzle {
  DotsPuzzle({required this.n, required this.kinds, required this.givens, required this.solution});

  @override
  final int n;

  /// What is shown between each pair of [dotsEdges].
  final List<DotKind> kinds;
  final List<int?> givens;
  final List<int> solution;

  late final List<DotEdge> edges = [
    for (final (k, (a, b)) in dotsEdges(n).indexed) (a: a, b: b, kind: kinds[k]),
  ];

  @override
  GridSize get size => GridSize.square(n);
  @override
  int? givenAt(int index) => givens[index];
  @override
  int solutionAt(int index) => solution[index];

  Map<String, dynamic> toJson() => {
    'n': n,
    'dots': [for (final k in kinds) k.index].join(),
    'givens': givens,
    'solution': solution,
  };

  factory DotsPuzzle.fromJson(Map<String, dynamic> j) => DotsPuzzle(
    n: j['n'] as int,
    kinds: [for (final ch in (j['dots'] as String).split('')) DotKind.values[int.parse(ch)]],
    givens: (j['givens'] as List).cast<int?>(),
    solution: (j['solution'] as List).cast<int>(),
  );
}

/// Cells breaking a rule in [g] (-1 = empty): a digit twice in a line, or two
/// filled neighbours that don't match their dot, or its absence.
Set<int> dotsConflicts(DotsPuzzle p, List<int> g) {
  final bad = <int>{};
  for (final line in LatinSquare.of(p.n).lines) {
    final seen = <int, int>{};
    for (final i in line) {
      if (g[i] < 0) continue;
      final j = seen[g[i]];
      if (j != null) bad.addAll([i, j]);
      seen[g[i]] = i;
    }
  }
  for (final e in p.edges) {
    if (g[e.a] >= 0 && g[e.b] >= 0 && !dotsFit(e.kind, g[e.a], g[e.b])) bad.addAll([e.a, e.b]);
  }
  return bad;
}
