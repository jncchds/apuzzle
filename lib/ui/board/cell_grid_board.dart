import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../core/grid.dart';
import 'explain_overlay.dart';

/// Geometry of a laid-out board. Optional sections (e.g. Sudoku boxes) add an
/// extra gap every [sectionCols] columns / [sectionRows] rows. Optional
/// bands hold edge clues: [ox] wide on the left, [oy] tall on top, [ex] wide
/// on the right and [ey] tall below.
class BoardMetrics {
  const BoardMetrics({
    required this.rows,
    required this.cols,
    required this.cell,
    required this.gap,
    this.sectionRows = 0,
    this.sectionCols = 0,
    this.sectionGap = 0,
    this.ox = 0,
    this.oy = 0,
    this.ex = 0,
    this.ey = 0,
  });

  final int rows;
  final int cols;
  final double cell;
  final double gap;
  final int sectionRows;
  final int sectionCols;
  final double sectionGap;
  final double ox;
  final double oy;
  final double ex;
  final double ey;

  static int _sections(int n, int k) => k <= 0 ? 0 : (n - 1) ~/ k;

  double x(int c) => ox + c * (cell + gap) + (sectionCols > 0 ? (c ~/ sectionCols) * sectionGap : 0);
  double y(int r) => oy + r * (cell + gap) + (sectionRows > 0 ? (r ~/ sectionRows) * sectionGap : 0);

  double get width => x(cols - 1) + cell;
  double get height => y(rows - 1) + cell;

  /// The board with the bands right and below.
  double get outerWidth => width + ex;
  double get outerHeight => height + ey;
  Offset topLeft(Pos p) => Offset(x(p.c), y(p.r));
  Offset center(Pos p) => topLeft(p) + Offset(cell / 2, cell / 2);
  Rect rectOf(Pos p) => topLeft(p) & Size(cell, cell);

  /// Cell containing [o] (gaps count as the nearest cell), or null if outside.
  Pos? cellAt(Offset o) {
    if (o.dx < ox || o.dy < oy || o.dx > width || o.dy > height) return null;
    int find(double v, int n, double Function(int) start) {
      for (var i = n - 1; i >= 0; i--) {
        if (v >= start(i) - gap / 2 - (i > 0 ? 0 : 1)) return i;
      }
      return 0;
    }

    return Pos(find(o.dy, rows, y), find(o.dx, cols, x));
  }

  /// Midpoint of the shared edge between two orthogonal neighbours.
  Offset edgeCenter(Pos a, Pos b) {
    final ra = rectOf(a), rb = rectOf(b);
    if (a.r == b.r) {
      final left = a.c < b.c ? ra : rb, right = a.c < b.c ? rb : ra;
      return Offset((left.right + right.left) / 2, left.center.dy);
    }
    final top = a.r < b.r ? ra : rb, bottom = a.r < b.r ? rb : ra;
    return Offset(top.center.dx, (top.bottom + bottom.top) / 2);
  }

  /// Computes the largest cell size that fits [space].
  static BoardMetrics fit({
    required Size space,
    required int rows,
    required int cols,
    double gapRatio = 0.08,
    int sectionRows = 0,
    int sectionCols = 0,
    double sectionGapRatio = 0.12,
    double maxCell = 88,
    double headerCols = 0,
    double headerRows = 0,
    double footerCols = 0,
    double footerRows = 0,
  }) {
    final wUnits =
        headerCols + footerCols + cols + gapRatio * (cols - 1) + sectionGapRatio * _sections(cols, sectionCols);
    final hUnits =
        headerRows + footerRows + rows + gapRatio * (rows - 1) + sectionGapRatio * _sections(rows, sectionRows);
    final cell = min(min(space.width / wUnits, space.height / hUnits), maxCell).floorToDouble();
    return BoardMetrics(
      rows: rows,
      cols: cols,
      cell: cell,
      gap: cell * gapRatio,
      sectionRows: sectionRows,
      sectionCols: sectionCols,
      sectionGap: cell * sectionGapRatio,
      ox: (cell * headerCols).roundToDouble(),
      oy: (cell * headerRows).roundToDouble(),
      ex: (cell * footerCols).roundToDouble(),
      ey: (cell * footerRows).roundToDouble(),
    );
  }
}

typedef CellWidgetBuilder = Widget Function(BuildContext context, Pos pos, BoardMetrics m);

/// Fit-to-screen grid of tappable cells (no zoom).
class CellGridBoard extends StatelessWidget {
  const CellGridBoard({
    super.key,
    required this.rows,
    required this.cols,
    required this.cellBuilder,
    this.onTap,
    this.onSecondary,
    this.onLongPress,
    this.overlayBuilder,
    this.underlayBuilder,
    this.frontBuilder,
    this.win,
    this.onDragStart,
    this.onDragUpdate,
    this.onDragEnd,
    this.gapRatio = 0.08,
    this.sectionRows = 0,
    this.sectionCols = 0,
    this.sectionGapRatio = 0.12,
    this.maxCell = 88,
    this.headerCols = 0,
    this.headerRows = 0,
    this.footerCols = 0,
    this.footerRows = 0,
    this.explain,
  });

  final int rows;
  final int cols;
  final CellWidgetBuilder cellBuilder;
  final void Function(Pos)? onTap;

  /// Right-click on desktop; a long press too, unless [onLongPress] is set.
  final void Function(Pos)? onSecondary;

  /// A long press (finger or left mouse button), when it differs from [onSecondary].
  final void Function(Pos)? onLongPress;

  /// Drawn above cells, ignores pointer (edge clues, borders...).
  final List<Widget> Function(BuildContext context, BoardMetrics m)? overlayBuilder;

  /// Drag gestures over the board (cell under the finger; null when outside).
  final void Function(Pos pos, Offset local)? onDragStart;
  final void Function(Pos? pos, Offset local)? onDragUpdate;
  final VoidCallback? onDragEnd;

  /// Drawn below cells (region backgrounds...).
  final List<Widget> Function(BuildContext context, BoardMetrics m)? underlayBuilder;

  /// Drawn above everything and open to taps (edge clues to pick).
  final List<Widget> Function(BuildContext context, BoardMetrics m)? frontBuilder;
  final Animation<double>? win;
  final double gapRatio;
  final int sectionRows;
  final int sectionCols;
  final double sectionGapRatio;
  final double maxCell;

  /// Room for edge clues left of / above the grid, in cells (see [BoardMetrics.ox]).
  final double headerCols;
  final double headerRows;

  /// Room for edge clues right of / below the grid, in cells (see [BoardMetrics.ex]).
  final double footerCols;
  final double footerRows;

  /// Explain mode: highlights plus coordinate labels around the board.
  final ExplainView? explain;

  @override
  Widget build(BuildContext context) {
    // Explain mode opens a band for coordinates: the board eases aside.
    return TweenAnimationBuilder<double>(
      tween: Tween(end: explain == null ? 0 : 1),
      duration: CoordinateLabels.duration,
      curve: Curves.easeOutCubic,
      builder: (context, shown, _) => _build(context, shown),
    );
  }

  Widget _build(BuildContext context, double shown) {
    return LayoutBuilder(
      builder: (context, cons) {
        final fullBand = CoordinateLabels.bandFor(cons.biggest, rows, cols);
        final band = (fullBand * shown).roundToDouble();
        final m = BoardMetrics.fit(
          space: Size(cons.maxWidth - band, cons.maxHeight - band),
          rows: rows,
          cols: cols,
          gapRatio: gapRatio,
          sectionRows: sectionRows,
          sectionCols: sectionCols,
          sectionGapRatio: sectionGapRatio,
          maxCell: maxCell,
          headerCols: headerCols,
          headerRows: headerRows,
          footerCols: footerCols,
          footerRows: footerRows,
        );

        final onHold = onLongPress ?? onSecondary;
        final children = <Widget>[
          if (underlayBuilder != null) ...underlayBuilder!(context, m),
        ];
        for (var r = 0; r < rows; r++) {
          for (var c = 0; c < cols; c++) {
            final pos = Pos(r, c);
            final o = m.topLeft(pos);
            Widget child = GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap == null ? null : () => onTap!(pos),
              onLongPress: onHold == null ? null : () => onHold(pos),
              onSecondaryTap: onSecondary == null ? null : () => onSecondary!(pos),
              child: cellBuilder(context, pos, m),
            );
            if (win != null) child = _WinBump(win: win!, pos: pos, rows: rows, cols: cols, child: child);
            children.add(Positioned(left: o.dx, top: o.dy, width: m.cell, height: m.cell, child: child));
          }
        }
        if (overlayBuilder != null || explain != null) {
          children.add(
            Positioned.fill(
              child: IgnorePointer(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ...?overlayBuilder?.call(context, m),
                    if (explain != null) ...explainHighlights(context, m, explain!),
                  ],
                ),
              ),
            ),
          );
        }
        if (frontBuilder != null) children.addAll(frontBuilder!(context, m));
        Widget board = SizedBox(
          width: m.outerWidth,
          height: m.outerHeight,
          child: Stack(clipBehavior: Clip.none, children: children),
        );
        if (onDragStart != null) {
          board = GestureDetector(
            behavior: HitTestBehavior.opaque,
            // Start drags where the finger went down, not after the slop.
            dragStartBehavior: DragStartBehavior.down,
            onPanStart: (d) {
              final p = m.cellAt(d.localPosition);
              if (p != null) onDragStart!(p, d.localPosition);
            },
            onPanUpdate: (d) => onDragUpdate?.call(m.cellAt(d.localPosition), d.localPosition),
            onPanEnd: (_) => onDragEnd?.call(),
            onPanCancel: () => onDragEnd?.call(),
            child: board,
          );
        }
        board = CoordinateLabels(m: m, band: band, fullBand: fullBand, shown: shown, child: board);
        return Center(child: board);
      },
    );
  }
}

/// Diagonal ripple wave played when the puzzle is solved.
class _WinBump extends StatelessWidget {
  const _WinBump({required this.win, required this.pos, required this.rows, required this.cols, required this.child});

  final Animation<double> win;
  final Pos pos;
  final int rows;
  final int cols;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final span = max(1, rows + cols - 2);
    final d = (pos.r + pos.c) / span;
    return AnimatedBuilder(
      animation: win,
      child: child,
      builder: (context, child) {
        final t = win.value;
        if (t == 0 || t == 1) return child!;
        final local = ((t * 1.6 - d) / 0.6).clamp(0.0, 1.0);
        final s = 1 + 0.16 * sin(pi * local);
        return Transform.scale(scale: s, child: child);
      },
    );
  }
}
