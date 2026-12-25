import 'package:apuzzle/core/difficulty.dart';
import 'package:apuzzle/core/explain.dart';
import 'package:apuzzle/core/grid.dart';
import 'package:apuzzle/l10n/app_localizations_en.dart';
import 'package:apuzzle/puzzles/chambers/chambers_explain.dart';
import 'package:apuzzle/puzzles/chambers/chambers_generator.dart';
import 'package:apuzzle/puzzles/chambers/chambers_model.dart';
import 'package:apuzzle/puzzles/lookout/lookout_explain.dart';
import 'package:apuzzle/puzzles/lookout/lookout_generator.dart';
import 'package:apuzzle/puzzles/lookout/lookout_model.dart';
import 'package:apuzzle/puzzles/nines/nines_explain.dart';
import 'package:apuzzle/puzzles/nines/nines_generator.dart';
import 'package:apuzzle/puzzles/nines/nines_model.dart';
import 'package:apuzzle/puzzles/rampart/rampart_explain.dart';
import 'package:apuzzle/puzzles/rampart/rampart_generator.dart';
import 'package:apuzzle/puzzles/rampart/rampart_model.dart';
import 'package:apuzzle/puzzles/solo/solo_explain.dart';
import 'package:apuzzle/puzzles/solo/solo_generator.dart';
import 'package:apuzzle/puzzles/solo/solo_model.dart';
import 'package:flutter_test/flutter_test.dart';

/// A refuted fact carries the value that was ruled out, so ruling out
/// "stays" must read "is shaded", and the other way round.
void main() {
  const params = GenParams(size: GridSize.square(5), difficulty: Difficulty.easy, seed: 1);
  final l = AppLocalizationsEn();
  Fact refuted(int value) => Fact(0, 0, value, ruleRefuted, const [], const [], const []);

  void check(String id, int keep, int shade, ExplainLine? Function(Fact f) describe) {
    test('$id tells what a refuted choice leaves', () {
      expect(describe(refuted(keep))!.text(l), contains('is shaded'));
      expect(describe(refuted(shade))!.text(l), contains('stays'));
    });
  }

  final solo = generateSolo(params);
  check('solo', soloKeep, soloShade, (f) => const SoloExplainer().describe(solo, f));
  final rampart = generateRampart(params);
  check('rampart', rampartKeep, rampartShade, (f) => const RampartExplainer().describe(rampart, f));
  final lookout = generateLookout(params);
  check('lookout', lookoutKeep, lookoutShade, (f) => const LookoutExplainer().describe(lookout, f));
  final chambers = generateChambers(params);
  check('chambers', chambersKeep, chambersShade, (f) => const ChambersExplainer().describe(chambers, f));
  final nines = generateNines(params);
  check('nines', ninesKeep, ninesShade, (f) => const NinesExplainer().describe(nines, f));
}
