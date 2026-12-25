import '../../core/grid.dart';
import '../../core/value_grid.dart';

const int ninesShade = 0;
const int ninesKeep = 1;

/// Moss: shade some cells so that every number counts the shaded cells in
/// the 3×3 block around it, itself included. A number can sit on a shaded or
/// an unshaded cell, so it says nothing about its own cell.
class NinesPuzzle implements ValueGridPuzzle {
  const NinesPuzzle({required this.n, required this.clues, required this.shaded});

  final int n;

  /// The number in each cell, null where there is none.
  final List<int?> clues;

  /// Solution.
  final List<bool> shaded;

  int get shadedCount => shaded.where((s) => s).length;

  @override
  GridSize get size => GridSize.square(n);
  @override
  int? givenAt(int index) => null;
  @override
  int solutionAt(int index) => shaded[index] ? ninesShade : ninesKeep;

  Map<String, dynamic> toJson() => {
    'n': n,
    'clues': {
      for (var i = 0; i < clues.length; i++)
        if (clues[i] != null) '$i': clues[i],
    },
    'shaded': [
      for (var i = 0; i < shaded.length; i++)
        if (shaded[i]) i,
    ],
  };

  factory NinesPuzzle.fromJson(Map<String, dynamic> j) {
    final n = j['n'] as int;
    final shaded = List<bool>.filled(n * n, false);
    for (final i in (j['shaded'] as List).cast<int>()) {
      shaded[i] = true;
    }
    final clues = List<int?>.filled(n * n, null);
    for (final e in (j['clues'] as Map).entries) {
      clues[int.parse(e.key as String)] = e.value as int;
    }
    return NinesPuzzle(n: n, clues: clues, shaded: shaded);
  }
}

final _blocks = <int, List<List<int>>>{};

/// The up to 9 cells of the block around each cell, itself included, in
/// reading order (cached per size).
List<List<int>> ninesBlocksOf(int n) => _blocks[n] ??= [
  for (var i = 0; i < n * n; i++)
    [
      for (var y = i ~/ n - 1; y <= i ~/ n + 1; y++)
        for (var x = i % n - 1; x <= i % n + 1; x++)
          if (y >= 0 && y < n && x >= 0 && x < n) y * n + x,
    ],
];

/// How many cells of [block] are [shaded].
int ninesCount(List<int> block, List<bool> shaded) {
  var count = 0;
  for (final j in block) {
    if (shaded[j]) count++;
  }
  return count;
}

/// Numbers that can't come out right when [shaded] cells are shaded and
/// [kept] ones stay (by default every cell not shaded): too many shaded cells
/// in the block already, or too few cells left for the rest.
Set<int> ninesConflicts(NinesPuzzle p, List<bool> shaded, {List<bool>? kept}) {
  final blocks = ninesBlocksOf(p.n);
  final bad = <int>{};
  for (var i = 0; i < p.clues.length; i++) {
    final want = p.clues[i];
    if (want == null) continue;
    final least = ninesCount(blocks[i], shaded);
    final most = kept == null ? least : blocks[i].length - ninesCount(blocks[i], kept);
    if (least > want || most < want) bad.add(i);
  }
  return bad;
}
