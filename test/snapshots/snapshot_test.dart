// Renders every puzzle's game screen at phone size to build/snapshots/*.png
// (real fonts), for visual review without a device.
//
//   flutter test test/snapshots --run-skipped --tags snapshot
//
// Types with explain mode also get explain_<id>_<brightness>.png.
// SNAPSHOT_LANG=uk (or pl, de) renders that language, with the code in the file names.
// SNAPSHOT_LANDSCAPE=1 renders a landscape phone, with _land in the file names.
@Tags(['snapshot'])
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:apuzzle/app.dart';
import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/persistence.dart';
import 'package:apuzzle/core/puzzle_type.dart';
import 'package:apuzzle/core/latin_square.dart';
import 'package:apuzzle/core/registry.dart';
import 'package:apuzzle/core/settings.dart';
import 'package:apuzzle/l10n/l10n.dart';
import 'package:apuzzle/core/value_grid.dart';
import 'package:apuzzle/puzzles/cages/cages_model.dart';
import 'package:apuzzle/puzzles/formula/formula_model.dart';
import 'package:apuzzle/puzzles/haunt/haunt_model.dart';
import 'package:apuzzle/puzzles/haunt/haunt_type.dart';
import 'package:apuzzle/puzzles/hues/hues_generator.dart';
import 'package:apuzzle/puzzles/hues/hues_model.dart';
import 'package:apuzzle/puzzles/pop/pop_model.dart';
import 'package:apuzzle/puzzles/rails/rails_model.dart';
import 'package:apuzzle/puzzles/dots/dots_model.dart';
import 'package:apuzzle/puzzles/signs/signs_model.dart';
import 'package:apuzzle/ui/app_router.dart';
import 'package:apuzzle/ui/explain_panel.dart';
import 'package:apuzzle/ui/game_screen.dart';
import 'package:apuzzle/ui/home_screen.dart';
import 'package:apuzzle/ui/tutorial_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// flutter_tester lives in <sdk>/bin/cache/artifacts/engine/<platform>/.
final _fontsDir = '${File(Platform.resolvedExecutable).parent.parent.parent.path}/material_fonts';

Future<void> _loadFont(String family, List<String> files) async {
  final loader = FontLoader(family);
  for (final f in files) {
    final bytes = File('$_fontsDir/$f').readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

/// How many hint steps to apply so the board shows some progress.
int _progressSteps(PuzzleType t) => switch (t.id) {
  'mosaic' => 3,
  'nightfall' => 2,
  'blend' => 2,
  'pop' => 12,
  'merge' => 120,
  'snake' => 40,
  'junction' => 30,
  'turnabout' => 22,
  'glimpse' => 4,
  'vanish' => 3,
  'rebound' => 3,
  'formula' => 3,
  'trail' => 8,
  'labyrinth' => 3,
  'orbits' => 3,
  'inlay' => 3,
  _ => 6,
};

/// Language to render (SNAPSHOT_LANG), or null for English.
final _lang = Platform.environment['SNAPSHOT_LANG'];
final _landscape = Platform.environment['SNAPSHOT_LANDSCAPE'] == '1';
final _suffix = '${_lang == null ? '' : '_$_lang'}${_landscape ? '_land' : ''}';
final _phone = _landscape ? const Size(2280, 1080) : const Size(1080, 2280);

void main() {
  setUpAll(() async {
    await _loadFont('Roboto', ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf']);
    await _loadFont('MaterialIcons', ['MaterialIcons-Regular.otf']);
  });

  final outDir = Directory('build/snapshots')..createSync(recursive: true);

  for (final brightness in [Brightness.dark, Brightness.light]) {
    for (final type in puzzleTypes) {
      testWidgets('snapshot ${type.id} ${brightness.name}', (tester) async {
        tester.view.physicalSize = _phone;
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);

        SharedPreferences.setMockInitialValues({
          'set.theme': brightness == Brightness.dark ? 'dark' : 'light',
          'set.language': ?_lang,
        });
        final store = await GameStore.open();
        final settings = Settings(store.prefs);
        final params = GenParams(size: type.defaultSize, difficulty: Difficulty.medium, seed: 7);
        final puzzle = await tester.runAsync(() async => type.generate(params) as Object);
        var state = type.initialState(puzzle) as Object;
        // Two guesses on Formula, so the marks show.
        if (puzzle is FormulaPuzzle) {
          for (final guess in ['9*8-7=65', '12/4+5=8']) {
            state = FormulaState(guesses: (state as FormulaState).guesses, row: guess, cursor: 0).enter();
          }
        }
        for (var i = 0; i < _progressSteps(type); i++) {
          final h = type.hint(puzzle, state);
          if (h == null) break;
          state = h.state as Object;
          // Pointer-only hints (Pop): play the pointed-at group.
          if (puzzle is PopPuzzle) state = popAt(puzzle, state as PopState, puzzle.size.index(h.cells.first))!;
        }
        // Some cell notes on Rails: two "track here", three "no track".
        if (puzzle is RailsPuzzle && state is RailsState) {
          final track = railsUsed(puzzle, puzzle.lines), laid = railsUsed(puzzle, state.lines);
          final cells = state.notes(track.length);
          var t = 0, d = 0;
          for (var i = 0; i < cells.length; i++) {
            if (track[i] && !laid[i] && !puzzle.given[i] && t < 2) {
              cells[i] = railsNoteTrack;
              t++;
            }
            if (!track[i] && d < 3) {
              cells[i] = railsNoteDot;
              d++;
            }
          }
          state = RailsState(state.marks, cells);
        }
        // Some pencil marks on Hues: two or three candidate colors in a few empty cells.
        if (puzzle is HuesPuzzle && state is ValueGrid) {
          var grid = state;
          var n = 0;
          for (var i = 0; i < puzzle.clues.length && n < 4; i++) {
            if (puzzle.clues[i] != null || grid.cells[i].value != null) continue;
            final marks = {puzzle.solution[i], (puzzle.solution[i] + 1) % huesColorCount};
            if (n.isOdd) marks.add((puzzle.solution[i] + 2) % huesColorCount);
            grid = grid.set(puzzle.size.pos(i), CellValue(marks: marks));
            n++;
          }
          state = grid;
        }

        // Some pencil marks on Cages, Signs and Buttons: two to four candidates in a few empty cells.
        if ((puzzle is CagesPuzzle || puzzle is SignsPuzzle || puzzle is DotsPuzzle) && state is ValueGrid) {
          final p = puzzle as LatinPuzzle;
          var grid = state;
          var n = 0;
          for (var i = 0; i < p.n * p.n && n < 3; i++) {
            if (grid.cells[i].value != null) continue;
            final marks = {for (var k = 0; k < 2 + n; k++) (p.solutionAt(i) + 2 * k) % p.n};
            grid = grid.set(p.size.pos(i), CellValue(marks: marks));
            n++;
          }
          state = grid;
        }

        // The long press's pencil marks on Haunt.
        if (puzzle is HauntPuzzle && state is ValueGrid) state = const HauntType().markForbidden(puzzle, state);

        final key = GlobalKey();
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider.value(value: store),
              ChangeNotifierProvider.value(value: settings),
            ],
            child: RepaintBoundary(
              key: key,
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                themeMode: settings.themeMode,
                locale: Locale(_lang ?? 'en'),
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                theme: ThemeData(
                  useMaterial3: true,
                  fontFamily: 'Roboto',
                  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B6CFF)),
                ),
                darkTheme: ThemeData(
                  useMaterial3: true,
                  fontFamily: 'Roboto',
                  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B6CFF), brightness: Brightness.dark),
                ),
                home: GameScreen(type: type, params: params, presetPuzzle: puzzle, presetState: state),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(seconds: 1));
        await tester.pump(const Duration(seconds: 1));

        Future<void> capture(String name) => tester.runAsync(() async {
          final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 1);
          final png = await image.toByteData(format: ui.ImageByteFormat.png);
          File('${outDir.path}/$name${brightness.name}$_suffix.png').writeAsBytesSync(png!.buffer.asUint8List());
        });
        await capture('${type.id}_');

        // Explain mode with its reasons open, as explain_<id>_<brightness>.png.
        if (type.canExplain) {
          await tester.tap(find.byIcon(Icons.psychology_alt_outlined));
          await tester.pump(const Duration(seconds: 1));
          final why = find.byIcon(Icons.expand_more_rounded);
          if (why.evaluate().isNotEmpty) await tester.tap(why);
          await tester.pump(const Duration(seconds: 1));
          await capture('explain_${type.id}_');
        }
        // Leave the screen so its timers are cancelled.
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 2));
      });
    }
  }

  // Every tutorial step as tutorial_<id>_<step>.png (dark), ..._light.png, and
  // ..._show.png (dark, the "Show me" panel open on the first step),
  // ..._trick.png (strategy lessons: the first step that uses its trick), and
  // ..._done.png (dark, after "Show me" and "Do it" until the step is done); strategy
  // lessons as tutorial_<id>_s<step>*.png.
  for (final type in puzzleTypes) {
    for (final strategies in [false, true]) {
      final steps = strategies ? type.strategies() : type.tutorial();
      for (var k = 0; k < steps.length; k++) {
        final name = '${type.id}_${strategies ? 's' : ''}${k + 1}';
        for (final (mode, tag) in [
          (ThemeMode.dark, ''),
          (ThemeMode.light, '_light'),
          (ThemeMode.dark, '_show'),
          if (strategies && steps[k].teaches.isNotEmpty) (ThemeMode.dark, '_trick'),
          (ThemeMode.dark, '_done'),
        ]) {
          testWidgets('snapshot tutorial $name$tag', (tester) async {
            tester.view.physicalSize = _phone;
            tester.view.devicePixelRatio = 3;
            addTearDown(tester.view.reset);
            SharedPreferences.setMockInitialValues({
              'set.theme': mode == ThemeMode.dark ? 'dark' : 'light',
              'set.language': ?_lang,
            });
            final store = await GameStore.open();
            final settings = Settings(store.prefs);
            // Generated boards are built outside the fake-async zone.
            await tester.runAsync(() async => steps[k].puzzle);
            final key = GlobalKey();
            ThemeData theme(Brightness b) => ThemeData(
              useMaterial3: true,
              fontFamily: 'Roboto',
              colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B6CFF), brightness: b),
            );
            await tester.pumpWidget(
              MultiProvider(
                providers: [
                  Provider.value(value: store),
                  ChangeNotifierProvider.value(value: settings),
                ],
                child: RepaintBoundary(
                  key: key,
                  child: MaterialApp(
                    debugShowCheckedModeBanner: false,
                    themeMode: mode,
                    locale: Locale(_lang ?? 'en'),
                    supportedLocales: AppLocalizations.supportedLocales,
                    localizationsDelegates: AppLocalizations.localizationsDelegates,
                    theme: theme(Brightness.light),
                    darkTheme: theme(Brightness.dark),
                    home: TutorialScreen(type: type, strategies: strategies, firstStep: k),
                  ),
                ),
              ),
            );
            await tester.pump(const Duration(seconds: 1));
            final showMe = find.byIcon(Icons.lightbulb_outline_rounded);
            final doIt = find.descendant(of: find.byType(ExplainPanel), matching: find.byType(FilledButton));
            if (tag == '_show' && showMe.evaluate().isNotEmpty) {
              await tester.tap(showMe);
              // The coordinate band starts easing in on the next frame.
              await tester.pump();
              await tester.pump(const Duration(seconds: 1));
            }
            if (tag == '_trick') {
              // Plays on until "Show me" names the lesson's trick.
              final badge = find.descendant(
                of: find.byType(ExplainPanel),
                matching: find.byIcon(Icons.psychology_alt_rounded),
              );
              for (var i = 0; i < 400 && showMe.evaluate().isNotEmpty; i++) {
                await tester.tap(showMe);
                await tester.pump(const Duration(milliseconds: 50));
                if (badge.evaluate().isNotEmpty) break;
                await tester.tap(doIt);
                await tester.pump(const Duration(milliseconds: 50));
              }
              // The panel scrolls the trick's line into view from the next frame.
              await tester.pump(const Duration(milliseconds: 50));
              await tester.pump(const Duration(seconds: 2));
            }
            if (tag == '_done') {
              for (var i = 0; i < 400 && showMe.evaluate().isNotEmpty; i++) {
                await tester.tap(showMe);
                await tester.pump(const Duration(milliseconds: 50));
                if (doIt.evaluate().isEmpty || tester.widget<FilledButton>(doIt).onPressed == null) break;
                await tester.tap(doIt);
                await tester.pump(const Duration(milliseconds: 50));
              }
              await tester.pump(const Duration(seconds: 3));
            }
            await tester.runAsync(() async {
              final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
              final image = await boundary.toImage(pixelRatio: 1);
              final png = await image.toByteData(format: ui.ImageByteFormat.png);
              File('${outDir.path}/tutorial_$name$tag$_suffix.png').writeAsBytesSync(png!.buffer.asUint8List());
            });
            await tester.pumpWidget(const SizedBox());
            await tester.pump(const Duration(seconds: 2));
          });
        }
      }
    }
  }

  Future<GlobalKey> pumpApp(WidgetTester tester, String theme) async {
    tester.view.physicalSize = _phone;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'set.theme': theme,
      'set.language': ?_lang,
      'games.recent': ['orbits', 'sudoku', 'fence', 'kings', 'trail'],
      'games.pinned': ['mambo'],
    });
    final store = await GameStore.open();
    final key = GlobalKey();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider.value(value: store),
          ChangeNotifierProvider(create: (_) => Settings(store.prefs)),
        ],
        child: RepaintBoundary(key: key, child: const APuzzleApp()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    return key;
  }

  Future<void> capture(WidgetTester tester, GlobalKey key, String name) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(() async {
      final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 1);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File('${outDir.path}/$name$_suffix.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }

  for (final theme in ['dark', 'light']) {
    final tag = theme == 'dark' ? '' : '_light';
    testWidgets('snapshot home $theme', (tester) async {
      final key = await pumpApp(tester, theme);
      await capture(tester, key, 'home$tag');
    });
  }

  testWidgets('snapshot browse', (tester) async {
    final key = await pumpApp(tester, 'dark');
    final delegate = AppRouterDelegate.of(tester.element(find.byType(HomeScreen)));
    delegate.openCategory(categoryById('grids')!);
    await capture(tester, key, 'browse_category');
    delegate.openFamily(familyById('flood')!);
    await capture(tester, key, 'browse_family');
    delegate.setNewRoutePath(AppRoute.parse(Uri.parse('/?q=loop')));
    await capture(tester, key, 'browse_search');
    delegate.setNewRoutePath(AppRoute.parse(Uri.parse('/?q=Nurikabe')));
    await capture(tester, key, 'browse_alias');
  });
}
