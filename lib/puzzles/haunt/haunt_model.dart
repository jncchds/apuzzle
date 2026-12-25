import '../../core/grid.dart';
import '../../core/value_grid.dart';

/// Cell values: the three monsters, and a mirror (given, never chosen).
const int hauntGhost = 0;
const int hauntVampire = 1;
const int hauntZombie = 2;
const int hauntMirror = 3;

/// How many kinds of monsters there are.
const int hauntKinds = 3;

/// Mirrors ([HauntPuzzle.mirrors]): none, `/` or `\`.
const int hauntOpen = 0;
const int hauntSlash = 1;
const int hauntBackslash = 2;

/// Whether a monster [kind] is seen in a cell looked at directly, or
/// ([mirrored]) after at least one mirror.
bool hauntVisible(int kind, {required bool mirrored}) =>
    kind == hauntZombie || kind == (mirrored ? hauntGhost : hauntVampire);

/// What one number at the edge looks at.
class HauntSight {
  const HauntSight(this.path, this.mirrored, this.cells, this.weights, this.exit);

  /// Every cell of the way through the grid in order, mirrors included.
  final List<int> path;

  /// Whether each cell of [path] is seen after a mirror (false for the first
  /// mirror itself).
  final List<bool> mirrored;

  /// The monster cells on the way, each once.
  final List<int> cells;

  /// Per entry of [cells], how often each kind of monster would be seen
  /// there (twice where the way crosses itself).
  final List<List<int>> weights;

  /// The slot where the way leaves the grid.
  final int exit;
}

/// The sight lines of a board. Edge slots are numbered like the sides of an
/// explain token: above the columns, below them, left of the rows, right of
/// them.
class HauntGeometry {
  HauntGeometry(this.rows, this.cols, this.mirrors) {
    sights = [for (var s = 0; s < slots; s++) _look(s)];
    through = List.generate(rows * cols, (_) => <int>[]);
    for (var s = 0; s < slots; s++) {
      for (final i in sights[s].cells) {
        through[i].add(s);
      }
    }
  }

  final int rows;
  final int cols;
  final List<int> mirrors;

  int get slots => 2 * (rows + cols);

  /// What each slot's number looks at.
  late final List<HauntSight> sights;

  /// The slots that look through each cell.
  late final List<List<int>> through;

  /// The side of a slot: 0 top, 1 bottom, 2 left, 3 right.
  int sideOf(int slot) => slot < cols
      ? 0
      : slot < 2 * cols
      ? 1
      : slot < 2 * cols + rows
      ? 2
      : 3;

  /// The edge cell next to a slot.
  int cellOf(int slot) => switch (sideOf(slot)) {
    0 => slot,
    1 => (rows - 1) * cols + slot - cols,
    2 => (slot - 2 * cols) * cols,
    _ => (slot - 2 * cols - rows + 1) * cols - 1,
  };

  HauntSight _look(int slot) {
    var r = cellOf(slot) ~/ cols, c = cellOf(slot) % cols;
    var (dr, dc) = const [(1, 0), (-1, 0), (0, 1), (0, -1)][sideOf(slot)];
    final path = <int>[], after = <bool>[], cells = <int>[], weights = <List<int>>[];
    var mirrored = false;
    // A way crosses each cell at most twice.
    for (var step = 0; step <= 2 * rows * cols && r >= 0 && r < rows && c >= 0 && c < cols; step++) {
      final i = r * cols + c;
      path.add(i);
      after.add(mirrored);
      switch (mirrors[i]) {
        case hauntOpen:
          var k = cells.indexOf(i);
          if (k < 0) {
            k = cells.length;
            cells.add(i);
            weights.add([0, 0, 0]);
          }
          for (var v = 0; v < hauntKinds; v++) {
            if (hauntVisible(v, mirrored: mirrored)) weights[k][v]++;
          }
        case hauntSlash:
          (dr, dc) = (-dc, -dr);
          mirrored = true;
        default:
          (dr, dc) = (dc, dr);
          mirrored = true;
      }
      r += dr;
      c += dc;
    }
    final exit = r < 0
        ? c
        : r >= rows
        ? cols + c
        : c < 0
        ? 2 * cols + r
        : 2 * cols + rows + r;
    return HauntSight(path, after, cells, weights, exit);
  }

  /// How many monsters the number at [slot] sees on a board of [values].
  int seen(int slot, List<int> values) {
    final s = sights[slot];
    var n = 0;
    for (var k = 0; k < s.cells.length; k++) {
      final v = values[s.cells[k]];
      if (v >= 0 && v < hauntKinds) n += s.weights[k][v];
    }
    return n;
  }
}

/// Haunt: every cell without a mirror gets a ghost, a vampire or a zombie.
/// The number at each end of a sight line counts the monsters seen along it,
/// round the mirrors: vampires only before the first mirror, ghosts only
/// after it, zombies always. The totals of each kind are given.
class HauntPuzzle implements ValueGridPuzzle {
  HauntPuzzle({
    required this.rows,
    required this.cols,
    required this.solution,
    required this.mirrors,
    this.shown = const [],
  }) : geo = HauntGeometry(rows, cols, mirrors) {
    counts = [for (var s = 0; s < geo.slots; s++) geo.seen(s, solution)];
    totals = [for (var v = 0; v < hauntKinds; v++) solution.where((x) => x == v).length];
  }

  final int rows;
  final int cols;

  /// A monster or [hauntMirror] per cell.
  final List<int> solution;

  /// [hauntOpen], [hauntSlash] or [hauntBackslash] per cell.
  final List<int> mirrors;

  /// Monsters shown from the start.
  final List<int> shown;

  final HauntGeometry geo;

  /// The number at each slot ([HauntGeometry]).
  late final List<int> counts;

  /// How many ghosts, vampires and zombies there are.
  late final List<int> totals;

  bool isMirror(int i) => mirrors[i] != hauntOpen;

  @override
  GridSize get size => GridSize(rows, cols);
  @override
  int? givenAt(int index) => isMirror(index) || shown.contains(index) ? solution[index] : null;
  @override
  int solutionAt(int index) => solution[index];

  static const _letters = 'GVZ';

  Map<String, dynamic> toJson() => {
    'rows': rows,
    'cols': cols,
    'cells': [
      for (var i = 0; i < solution.length; i++)
        isMirror(i) ? (mirrors[i] == hauntSlash ? '/' : r'\') : _letters[solution[i]],
    ].join(),
    if (shown.isNotEmpty) 'shown': shown,
  };

  factory HauntPuzzle.fromJson(Map<String, dynamic> j) => HauntPuzzle.parse(
    j['rows'] as int,
    j['cols'] as int,
    j['cells'] as String,
    shown: ((j['shown'] as List?) ?? const []).cast<int>(),
  );

  /// From one character per cell: a mirror (`/`, `\`) or G, V, Z.
  factory HauntPuzzle.parse(int rows, int cols, String cells, {List<int> shown = const []}) => HauntPuzzle(
    rows: rows,
    cols: cols,
    solution: [for (final ch in cells.split('')) _letters.contains(ch) ? _letters.indexOf(ch) : hauntMirror],
    mirrors: [
      for (final ch in cells.split(''))
        ch == '/'
            ? hauntSlash
            : ch == r'\'
            ? hauntBackslash
            : hauntOpen,
    ],
    shown: shown,
  );
}

/// Cells breaking a rule on a board of values (-1 empty): monsters on a
/// sight line whose number is passed or can't be reached any more, and every
/// monster of a kind that has too many. On a full board that is all there is.
Set<int> hauntConflicts(HauntPuzzle p, List<int> v) {
  final bad = <int>{};
  for (var s = 0; s < p.geo.slots; s++) {
    final sight = p.geo.sights[s];
    var least = 0, most = 0;
    final seen = <int>[], unseen = <int>[];
    for (var k = 0; k < sight.cells.length; k++) {
      final i = sight.cells[k], w = sight.weights[k];
      final top = w[hauntZombie];
      if (v[i] < 0) {
        most += top;
        continue;
      }
      least += w[v[i]];
      most += w[v[i]];
      if (w[v[i]] > 0) seen.add(i);
      if (w[v[i]] < top) unseen.add(i);
    }
    if (least > p.counts[s]) bad.addAll(seen);
    if (most < p.counts[s]) bad.addAll(unseen);
  }
  for (var kind = 0; kind < hauntKinds; kind++) {
    final cells = [
      for (var i = 0; i < v.length; i++)
        if (v[i] == kind) i,
    ];
    if (cells.length > p.totals[kind]) bad.addAll(cells);
  }
  return bad;
}

/// The monsters each empty cell of a board of values (-1 empty) can still
/// hold, going by one number or total at a time and the monsters placed.
List<Set<int>> hauntAllowed(HauntPuzzle p, List<int> v) {
  final out = [
    for (final x in v) x < 0 ? {hauntGhost, hauntVampire, hauntZombie} : <int>{},
  ];
  for (var kind = 0; kind < hauntKinds; kind++) {
    if (v.where((x) => x == kind).length < p.totals[kind]) continue;
    for (final s in out) {
      s.remove(kind);
    }
  }
  for (var s = 0; s < p.geo.slots; s++) {
    final sight = p.geo.sights[s];
    var least = 0, most = 0;
    for (var k = 0; k < sight.cells.length; k++) {
      final x = v[sight.cells[k]], w = sight.weights[k];
      least += x < 0 ? 0 : w[x];
      most += x < 0 ? w[hauntZombie] : w[x];
    }
    for (var k = 0; k < sight.cells.length; k++) {
      final i = sight.cells[k], w = sight.weights[k];
      if (v[i] >= 0) continue;
      out[i].removeWhere((x) => least + w[x] > p.counts[s] || most - w[hauntZombie] + w[x] < p.counts[s]);
    }
  }
  return out;
}
