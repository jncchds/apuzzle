import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('de'), Locale('en'), Locale('pl'), Locale('uk')];

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @dailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily challenges'**
  String get dailyTitle;

  /// No description provided for @dailyCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get dailyCalendar;

  /// No description provided for @dailyProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} solved'**
  String dailyProgress(int done, int total);

  /// No description provided for @dailyDayComplete.
  ///
  /// In en, this message translates to:
  /// **'Day complete!'**
  String get dailyDayComplete;

  /// No description provided for @dailyNext.
  ///
  /// In en, this message translates to:
  /// **'Next puzzle'**
  String get dailyNext;

  /// No description provided for @dailyToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dailyToday;

  /// No description provided for @dailyChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose games'**
  String get dailyChoose;

  /// No description provided for @dailyChooseHint.
  ///
  /// In en, this message translates to:
  /// **'Each day draws {count} of the chosen games. A change counts from today; earlier days keep their games.'**
  String dailyChooseHint(int count);

  /// No description provided for @dailyChooseMin.
  ///
  /// In en, this message translates to:
  /// **'Choose at least {count} games'**
  String dailyChooseMin(int count);

  /// No description provided for @dailyChooseAll.
  ///
  /// In en, this message translates to:
  /// **'All games'**
  String get dailyChooseAll;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @playCode.
  ///
  /// In en, this message translates to:
  /// **'Play a puzzle code'**
  String get playCode;

  /// No description provided for @playCodeMenu.
  ///
  /// In en, this message translates to:
  /// **'Play a puzzle code…'**
  String get playCodeMenu;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgress;

  /// No description provided for @catNumbers.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get catNumbers;

  /// No description provided for @catGrids.
  ///
  /// In en, this message translates to:
  /// **'Logic grids'**
  String get catGrids;

  /// No description provided for @catPaths.
  ///
  /// In en, this message translates to:
  /// **'Paths & loops'**
  String get catPaths;

  /// No description provided for @catCasual.
  ///
  /// In en, this message translates to:
  /// **'Casual'**
  String get catCasual;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search games'**
  String get searchHint;

  /// No description provided for @searchNone.
  ///
  /// In en, this message translates to:
  /// **'No games found. Browse the categories:'**
  String get searchNone;

  /// No description provided for @searchAlternatives.
  ///
  /// In en, this message translates to:
  /// **'We don’t have “{query}”, but you might like:'**
  String searchAlternatives(String query);

  /// No description provided for @yourGames.
  ///
  /// In en, this message translates to:
  /// **'Your games'**
  String get yourGames;

  /// No description provided for @gamesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} game} other{{count} games}}'**
  String gamesCount(int count);

  /// No description provided for @pinGame.
  ///
  /// In en, this message translates to:
  /// **'Pin to your games'**
  String get pinGame;

  /// No description provided for @unpinGame.
  ///
  /// In en, this message translates to:
  /// **'Unpin from your games'**
  String get unpinGame;

  /// No description provided for @pinnedToast.
  ///
  /// In en, this message translates to:
  /// **'{name} is pinned to your games'**
  String pinnedToast(String name);

  /// No description provided for @unpinnedToast.
  ///
  /// In en, this message translates to:
  /// **'{name} is unpinned'**
  String unpinnedToast(String name);

  /// No description provided for @famFlood.
  ///
  /// In en, this message translates to:
  /// **'Flood'**
  String get famFlood;

  /// No description provided for @famFloodAbout.
  ///
  /// In en, this message translates to:
  /// **'Paint the board until it is one color, in as few moves as you can'**
  String get famFloodAbout;

  /// No description provided for @tagShade.
  ///
  /// In en, this message translates to:
  /// **'shade cells, black out'**
  String get tagShade;

  /// No description provided for @tagLoop.
  ///
  /// In en, this message translates to:
  /// **'draw a loop, cycle'**
  String get tagLoop;

  /// No description provided for @tagPath.
  ///
  /// In en, this message translates to:
  /// **'draw a path, line, route'**
  String get tagPath;

  /// No description provided for @tagNumbers.
  ///
  /// In en, this message translates to:
  /// **'place numbers, digits'**
  String get tagNumbers;

  /// No description provided for @tagRegions.
  ///
  /// In en, this message translates to:
  /// **'split into regions, areas, divide'**
  String get tagRegions;

  /// No description provided for @tagSums.
  ///
  /// In en, this message translates to:
  /// **'sums, add up, arithmetic, math, maths'**
  String get tagSums;

  /// No description provided for @tagLatin.
  ///
  /// In en, this message translates to:
  /// **'Latin square'**
  String get tagLatin;

  /// No description provided for @tagCompare.
  ///
  /// In en, this message translates to:
  /// **'compare, greater, less, bigger, smaller, more, fewer, inequality, signs'**
  String get tagCompare;

  /// No description provided for @tagDots.
  ///
  /// In en, this message translates to:
  /// **'dots, circles, double, half, twice, consecutive'**
  String get tagDots;

  /// No description provided for @tagPlace.
  ///
  /// In en, this message translates to:
  /// **'place objects'**
  String get tagPlace;

  /// No description provided for @tagPieces.
  ///
  /// In en, this message translates to:
  /// **'pieces, shapes, tiles, blocks, fit, pack, jigsaw'**
  String get tagPieces;

  /// No description provided for @tagConnect.
  ///
  /// In en, this message translates to:
  /// **'connect, join, link, bridges'**
  String get tagConnect;

  /// No description provided for @tagColors.
  ///
  /// In en, this message translates to:
  /// **'colors, colours, paint'**
  String get tagColors;

  /// No description provided for @tagGuess.
  ///
  /// In en, this message translates to:
  /// **'guess, word game'**
  String get tagGuess;

  /// No description provided for @tagSlide.
  ///
  /// In en, this message translates to:
  /// **'slide tiles, merge'**
  String get tagSlide;

  /// No description provided for @tagArcade.
  ///
  /// In en, this message translates to:
  /// **'arcade, action, reflexes'**
  String get tagArcade;

  /// No description provided for @tagSymmetry.
  ///
  /// In en, this message translates to:
  /// **'symmetry, symmetric'**
  String get tagSymmetry;

  /// No description provided for @tagBinary.
  ///
  /// In en, this message translates to:
  /// **'two symbols, binary'**
  String get tagBinary;

  /// No description provided for @tagMaze.
  ///
  /// In en, this message translates to:
  /// **'maze'**
  String get tagMaze;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @difficultyExpert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get difficultyExpert;

  /// No description provided for @notSolvedYet.
  ///
  /// In en, this message translates to:
  /// **'Not solved yet on {difficulty}'**
  String notSolvedYet(Object difficulty);

  /// No description provided for @statsScore.
  ///
  /// In en, this message translates to:
  /// **'Finished {count}× · best score {score} · best time {time}'**
  String statsScore(Object count, Object score, Object time);

  /// No description provided for @statsTime.
  ///
  /// In en, this message translates to:
  /// **'Solved {count}× · best {best} · avg {average}'**
  String statsTime(Object average, Object best, Object count);

  /// No description provided for @continueGame.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueGame;

  /// No description provided for @newPuzzle.
  ///
  /// In en, this message translates to:
  /// **'New puzzle'**
  String get newPuzzle;

  /// No description provided for @highlightErrors.
  ///
  /// In en, this message translates to:
  /// **'Highlight errors while playing'**
  String get highlightErrors;

  /// No description provided for @highlightErrorsHint.
  ///
  /// In en, this message translates to:
  /// **'Off: mistakes are only shown when you press Submit'**
  String get highlightErrorsHint;

  /// No description provided for @autoClearMarks.
  ///
  /// In en, this message translates to:
  /// **'Auto-remove pencil marks'**
  String get autoClearMarks;

  /// No description provided for @autoClearMarksHint.
  ///
  /// In en, this message translates to:
  /// **'Placing a number clears that note from its row, column and box'**
  String get autoClearMarksHint;

  /// No description provided for @haptics.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get haptics;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @aboutLicenses.
  ///
  /// In en, this message translates to:
  /// **'About & licenses'**
  String get aboutLicenses;

  /// No description provided for @releaseNotes.
  ///
  /// In en, this message translates to:
  /// **'Release notes'**
  String get releaseNotes;

  /// No description provided for @aboutCredits.
  ///
  /// In en, this message translates to:
  /// **'Written with Claude Code, using Claude Opus 5.5'**
  String get aboutCredits;

  /// No description provided for @linksTitle.
  ///
  /// In en, this message translates to:
  /// **'Open puzzle links in the app'**
  String get linksTitle;

  /// No description provided for @linksOn.
  ///
  /// In en, this message translates to:
  /// **'Shared puzzle links open in APuzzle'**
  String get linksOn;

  /// No description provided for @linksOff.
  ///
  /// In en, this message translates to:
  /// **'Off: tap, then add {host} under \"Open supported links\"'**
  String linksOff(Object host);

  /// No description provided for @linksUnknown.
  ///
  /// In en, this message translates to:
  /// **'Choose APuzzle for {host} links'**
  String linksUnknown(Object host);

  /// No description provided for @couldNotOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not open the system settings'**
  String get couldNotOpenSettings;

  /// No description provided for @transferTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to another device'**
  String get transferTitle;

  /// No description provided for @transferHint.
  ///
  /// In en, this message translates to:
  /// **'Export here, import on the other device. Importing merges: wins, best times and daily results of both devices are kept, and the newer saved game wins.'**
  String get transferHint;

  /// No description provided for @transferExportFile.
  ///
  /// In en, this message translates to:
  /// **'Export to a file'**
  String get transferExportFile;

  /// No description provided for @transferImportFile.
  ///
  /// In en, this message translates to:
  /// **'Import from a file'**
  String get transferImportFile;

  /// No description provided for @transferCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy as text'**
  String get transferCopy;

  /// No description provided for @transferPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste text'**
  String get transferPaste;

  /// No description provided for @transferCopied.
  ///
  /// In en, this message translates to:
  /// **'Progress copied. Paste it on the other device.'**
  String get transferCopied;

  /// No description provided for @transferSaved.
  ///
  /// In en, this message translates to:
  /// **'Progress saved to a file'**
  String get transferSaved;

  /// No description provided for @transferImported.
  ///
  /// In en, this message translates to:
  /// **'Progress merged. Updated records: {count}'**
  String transferImported(int count);

  /// No description provided for @transferNothingNew.
  ///
  /// In en, this message translates to:
  /// **'Nothing new: this device already has it all'**
  String get transferNothingNew;

  /// No description provided for @transferBadData.
  ///
  /// In en, this message translates to:
  /// **'This is not APuzzle progress, or it is damaged'**
  String get transferBadData;

  /// No description provided for @transferSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the file'**
  String get transferSaveFailed;

  /// No description provided for @transferCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy to the clipboard'**
  String get transferCopyFailed;

  /// No description provided for @installApp.
  ///
  /// In en, this message translates to:
  /// **'Install app'**
  String get installApp;

  /// No description provided for @installAppHint.
  ///
  /// In en, this message translates to:
  /// **'Add APuzzle to your home screen; it opens in its own window'**
  String get installAppHint;

  /// No description provided for @installAppIos.
  ///
  /// In en, this message translates to:
  /// **'Tap Share in the browser, then “Add to Home Screen”.'**
  String get installAppIos;

  /// No description provided for @submitConflicts.
  ///
  /// In en, this message translates to:
  /// **'Some cells break the rules'**
  String get submitConflicts;

  /// No description provided for @submitIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Not finished yet'**
  String get submitIncomplete;

  /// No description provided for @submitWrong.
  ///
  /// In en, this message translates to:
  /// **'Not quite right'**
  String get submitWrong;

  /// No description provided for @restartTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart puzzle?'**
  String get restartTitle;

  /// No description provided for @restartBody.
  ///
  /// In en, this message translates to:
  /// **'All your entries will be cleared. You can still undo.'**
  String get restartBody;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get rules;

  /// No description provided for @copyShareLink.
  ///
  /// In en, this message translates to:
  /// **'Copy share link'**
  String get copyShareLink;

  /// No description provided for @shareLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Share link copied'**
  String get shareLinkCopied;

  /// No description provided for @couldNotGenerate.
  ///
  /// In en, this message translates to:
  /// **'Could not generate a puzzle'**
  String get couldNotGenerate;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @generating.
  ///
  /// In en, this message translates to:
  /// **'Generating puzzle…'**
  String get generating;

  /// No description provided for @generatingSlow.
  ///
  /// In en, this message translates to:
  /// **'Good boards can take a few seconds to find.'**
  String get generatingSlow;

  /// No description provided for @tapToCycle.
  ///
  /// In en, this message translates to:
  /// **'Tap to cycle'**
  String get tapToCycle;

  /// No description provided for @palette.
  ///
  /// In en, this message translates to:
  /// **'Palette'**
  String get palette;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @redo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get redo;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @erase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get erase;

  /// No description provided for @pencilMarks.
  ///
  /// In en, this message translates to:
  /// **'Pencil marks'**
  String get pencilMarks;

  /// No description provided for @solved.
  ///
  /// In en, this message translates to:
  /// **'Solved!'**
  String get solved;

  /// No description provided for @scoreValue.
  ///
  /// In en, this message translates to:
  /// **'Score {score}'**
  String scoreValue(Object score);

  /// No description provided for @newBest.
  ///
  /// In en, this message translates to:
  /// **'new best!'**
  String get newBest;

  /// No description provided for @bestValue.
  ///
  /// In en, this message translates to:
  /// **'best {value}'**
  String bestValue(Object value);

  /// No description provided for @hintsUsed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hint} other{{count} hints}}'**
  String hintsUsed(int count);

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @copyResult.
  ///
  /// In en, this message translates to:
  /// **'Copy result to share'**
  String get copyResult;

  /// No description provided for @resultCopied.
  ///
  /// In en, this message translates to:
  /// **'Result copied, paste it to a friend'**
  String get resultCopied;

  /// No description provided for @shareSolved.
  ///
  /// In en, this message translates to:
  /// **'{hints, plural, =0{I solved this {name} in {time}.} one{I solved this {name} in {time} with 1 hint.} other{I solved this {name} in {time} with {hints} hints.}}'**
  String shareSolved(int hints, Object name, Object time);

  /// No description provided for @shareScored.
  ///
  /// In en, this message translates to:
  /// **'{hints, plural, =0{I scored {score} in this {name} in {time}.} one{I scored {score} in this {name} in {time} with 1 hint.} other{I scored {score} in this {name} in {time} with {hints} hints.}}'**
  String shareScored(int hints, Object score, Object name, Object time);

  /// No description provided for @shareChallenge.
  ///
  /// In en, this message translates to:
  /// **'Can you beat it?'**
  String get shareChallenge;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link: {error}'**
  String couldNotOpenLink(Object error);

  /// No description provided for @codeExpected.
  ///
  /// In en, this message translates to:
  /// **'Expected a code like {example}'**
  String codeExpected(Object example);

  /// No description provided for @codeUnknownPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Unknown puzzle \"{id}\"'**
  String codeUnknownPuzzle(Object id);

  /// No description provided for @codeNoSize.
  ///
  /// In en, this message translates to:
  /// **'{name} has no {size} size'**
  String codeNoSize(Object name, Object size);

  /// No description provided for @codeNoDifficulty.
  ///
  /// In en, this message translates to:
  /// **'{name} has no \"{level}\" difficulty'**
  String codeNoDifficulty(Object level, Object name);

  /// No description provided for @codeBadSeed.
  ///
  /// In en, this message translates to:
  /// **'Bad seed \"{seed}\"'**
  String codeBadSeed(Object seed);

  /// No description provided for @codeBadVersion.
  ///
  /// In en, this message translates to:
  /// **'Bad version \"{version}\"'**
  String codeBadVersion(Object version);

  /// No description provided for @codeOtherVersion.
  ///
  /// In en, this message translates to:
  /// **'This code comes from a different app version, so the puzzle would not match'**
  String get codeOtherVersion;

  /// No description provided for @codeNoOption.
  ///
  /// In en, this message translates to:
  /// **'{name} has no option \"{choice}\"'**
  String codeNoOption(Object choice, Object name);

  /// No description provided for @codeNoChoice.
  ///
  /// In en, this message translates to:
  /// **'{name}: {option} has no choice \"{choice}\"'**
  String codeNoChoice(Object choice, Object name, Object option);

  /// No description provided for @valueSun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get valueSun;

  /// No description provided for @valueMoon.
  ///
  /// In en, this message translates to:
  /// **'Moon'**
  String get valueMoon;

  /// No description provided for @valueDot.
  ///
  /// In en, this message translates to:
  /// **'Dot'**
  String get valueDot;

  /// No description provided for @valueCrown.
  ///
  /// In en, this message translates to:
  /// **'Crown'**
  String get valueCrown;

  /// No description provided for @valueShade.
  ///
  /// In en, this message translates to:
  /// **'Shade'**
  String get valueShade;

  /// No description provided for @valueGrass.
  ///
  /// In en, this message translates to:
  /// **'Grass'**
  String get valueGrass;

  /// No description provided for @valueTent.
  ///
  /// In en, this message translates to:
  /// **'Tent'**
  String get valueTent;

  /// No description provided for @valueSea.
  ///
  /// In en, this message translates to:
  /// **'Sea'**
  String get valueSea;

  /// No description provided for @valueLamp.
  ///
  /// In en, this message translates to:
  /// **'Lamp'**
  String get valueLamp;

  /// No description provided for @valueGhost.
  ///
  /// In en, this message translates to:
  /// **'Ghost'**
  String get valueGhost;

  /// No description provided for @valueVampire.
  ///
  /// In en, this message translates to:
  /// **'Vampire'**
  String get valueVampire;

  /// No description provided for @valueZombie.
  ///
  /// In en, this message translates to:
  /// **'Zombie'**
  String get valueZombie;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get colorPink;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @outOfMoves.
  ///
  /// In en, this message translates to:
  /// **'Out of moves: undo or restart'**
  String get outOfMoves;

  /// No description provided for @movesOfLimit.
  ///
  /// In en, this message translates to:
  /// **'{moves} / {limit, plural, one{{limit} move} other{{limit} moves}}'**
  String movesOfLimit(Object moves, int limit);

  /// No description provided for @bondsCantCross.
  ///
  /// In en, this message translates to:
  /// **'Bonds can\'t cross'**
  String get bondsCantCross;

  /// No description provided for @mamboName.
  ///
  /// In en, this message translates to:
  /// **'Sun & Moon'**
  String get mamboName;

  /// No description provided for @mamboTagline.
  ///
  /// In en, this message translates to:
  /// **'Balance suns and moons'**
  String get mamboTagline;

  /// No description provided for @mamboRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill every cell with a sun or a moon.\n• No more than 2 identical symbols next to each other in a row or column.\n• Each row and column has the same number of suns and moons.\n• \"=\" between two cells: they hold the same symbol.\n• \"×\" between two cells: they hold different symbols.\n• Locked cells are given.\n\nTap a cell to cycle empty → sun → moon. Long-press / right-click cycles back.'**
  String get mamboRules;

  /// No description provided for @sudokuName.
  ///
  /// In en, this message translates to:
  /// **'Sudoku'**
  String get sudokuName;

  /// No description provided for @sudokuTagline.
  ///
  /// In en, this message translates to:
  /// **'Every number once per row, column and box'**
  String get sudokuTagline;

  /// No description provided for @sudokuRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill every cell with a number from 1 to N (N = grid size).\n• Each number appears exactly once in every row, every column and every box.\n• Given numbers are fixed.\n\nPick a number in the palette and tap cells to place it, or tap a cell first and then a number. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get sudokuRules;

  /// No description provided for @kingsName.
  ///
  /// In en, this message translates to:
  /// **'Crowns'**
  String get kingsName;

  /// No description provided for @kingsTagline.
  ///
  /// In en, this message translates to:
  /// **'One crown per row, column and region'**
  String get kingsTagline;

  /// No description provided for @kingsRules.
  ///
  /// In en, this message translates to:
  /// **'• Place exactly one crown in every row, every column and every colored region.\n• Crowns may not touch each other, not even diagonally.\n\nTap a cell to cycle empty → dot (your \"no crown here\" note) → crown. Right-click cycles back. Slide across cells to mark them all in one go. A long press puts a dot on every cell the placed crowns rule out.'**
  String get kingsRules;

  /// No description provided for @huesName.
  ///
  /// In en, this message translates to:
  /// **'Hues'**
  String get huesName;

  /// No description provided for @huesTagline.
  ///
  /// In en, this message translates to:
  /// **'Count the matching colors around each number'**
  String get huesTagline;

  /// No description provided for @huesRules.
  ///
  /// In en, this message translates to:
  /// **'• Color every blank cell using the palette colors.\n• Each numbered cell shows how many of the blank cells around it (all 8 neighbours, including diagonals) end up in the same color as the numbered cell.\n• The number counts down as you paint matching neighbours, so it shows how many are still missing.\n• Numbered cells themselves never count.\n\nPick a color in the palette and tap cells to paint them (tap again to clear), or tap a cell to cycle through the colors.'**
  String get huesRules;

  /// No description provided for @mosaicName.
  ///
  /// In en, this message translates to:
  /// **'Mosaic'**
  String get mosaicName;

  /// No description provided for @mosaicTagline.
  ///
  /// In en, this message translates to:
  /// **'Flood the board with one color'**
  String get mosaicTagline;

  /// No description provided for @mosaicRules.
  ///
  /// In en, this message translates to:
  /// **'• The colored area in the top-left corner is yours.\n• Pick a color: your area takes that color and absorbs every touching cell of the same color.\n• Paint the whole board in one color within the move limit.\n\nTap a palette color, or tap any cell to use its color.'**
  String get mosaicRules;

  /// No description provided for @mosaicHintWhy.
  ///
  /// In en, this message translates to:
  /// **'Your area grows from the highlighted corner. The color this move picks starts the shortest way found to make the whole board one color.'**
  String get mosaicHintWhy;

  /// No description provided for @blendName.
  ///
  /// In en, this message translates to:
  /// **'Blend'**
  String get blendName;

  /// No description provided for @blendTagline.
  ///
  /// In en, this message translates to:
  /// **'Repaint any patch until one color remains'**
  String get blendTagline;

  /// No description provided for @blendRules.
  ///
  /// In en, this message translates to:
  /// **'• The board is made of colored patches (touching cells of the same color).\n• Pick a color, then tap any patch to repaint it. It merges with every touching patch of that color.\n• Make the whole board one color within the move limit.\n\nThe palette color stays selected, so you can paint several patches in a row.'**
  String get blendRules;

  /// No description provided for @blendHintWhy.
  ///
  /// In en, this message translates to:
  /// **'This move repaints the highlighted patch: it starts the shortest way found to make the whole board one color.'**
  String get blendHintWhy;

  /// No description provided for @popName.
  ///
  /// In en, this message translates to:
  /// **'Pop'**
  String get popName;

  /// No description provided for @popTagline.
  ///
  /// In en, this message translates to:
  /// **'Pop big bubble groups for big points'**
  String get popTagline;

  /// No description provided for @popRules.
  ///
  /// In en, this message translates to:
  /// **'• Tap a group of 2 or more touching bubbles of one color to select it; tap it again to pop it.\n• A group of n bubbles scores n × (n − 1), so saving up for big groups pays off.\n• Bubbles above fall down, and empty columns close up to the right.\n\nModes\n• Standard: just that.\n• Shifter: every row also slides right to close its gaps.\n• Continuous: new columns roll in from the left as space frees up.\n• Mega: Shifter and Continuous together.\n\nGoals\n• Clear the board: pop every bubble (Standard only; there is always a way).\n• Target score: reach the score before no moves are left.\n• Free play: no target, just beat your best score.\n\nThe game ends when no group of 2 is left.'**
  String get popRules;

  /// No description provided for @popHintWhy.
  ///
  /// In en, this message translates to:
  /// **'Pop the highlighted group: of the ways to play on that were tried, it starts the one with the best score.'**
  String get popHintWhy;

  /// No description provided for @popMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get popMode;

  /// No description provided for @popModeStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get popModeStandard;

  /// No description provided for @popModeStandardHint.
  ///
  /// In en, this message translates to:
  /// **'Bubbles fall down; empty columns close up to the right.'**
  String get popModeStandardHint;

  /// No description provided for @popModeShifter.
  ///
  /// In en, this message translates to:
  /// **'Shifter'**
  String get popModeShifter;

  /// No description provided for @popModeShifterHint.
  ///
  /// In en, this message translates to:
  /// **'Rows also slide right to close every gap.'**
  String get popModeShifterHint;

  /// No description provided for @popModeContinuous.
  ///
  /// In en, this message translates to:
  /// **'Continuous'**
  String get popModeContinuous;

  /// No description provided for @popModeContinuousHint.
  ///
  /// In en, this message translates to:
  /// **'New columns roll in from the left as space frees up.'**
  String get popModeContinuousHint;

  /// No description provided for @popModeMega.
  ///
  /// In en, this message translates to:
  /// **'Mega'**
  String get popModeMega;

  /// No description provided for @popModeMegaHint.
  ///
  /// In en, this message translates to:
  /// **'Shifter and Continuous together.'**
  String get popModeMegaHint;

  /// No description provided for @popGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get popGoal;

  /// No description provided for @popGoalClear.
  ///
  /// In en, this message translates to:
  /// **'Clear board'**
  String get popGoalClear;

  /// No description provided for @popGoalClearHint.
  ///
  /// In en, this message translates to:
  /// **'Pop every bubble. There is always a way.'**
  String get popGoalClearHint;

  /// No description provided for @popGoalTarget.
  ///
  /// In en, this message translates to:
  /// **'Target score'**
  String get popGoalTarget;

  /// No description provided for @popGoalTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Reach the target before no moves are left.'**
  String get popGoalTargetHint;

  /// No description provided for @popGoalFree.
  ///
  /// In en, this message translates to:
  /// **'Free play'**
  String get popGoalFree;

  /// No description provided for @popGoalFreeHint.
  ///
  /// In en, this message translates to:
  /// **'No target: play it out and beat your best score.'**
  String get popGoalFreeHint;

  /// No description provided for @popCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared!'**
  String get popCleared;

  /// No description provided for @popTargetReached.
  ///
  /// In en, this message translates to:
  /// **'Target reached!'**
  String get popTargetReached;

  /// No description provided for @popGameOver.
  ///
  /// In en, this message translates to:
  /// **'Game over'**
  String get popGameOver;

  /// No description provided for @popStuckBubbles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{No moves left with {count} bubble on the board: undo or restart} other{No moves left with {count} bubbles on the board: undo or restart}}'**
  String popStuckBubbles(int count);

  /// No description provided for @popStuckPoints.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{No moves left, {count} point short: undo or restart} other{No moves left, {count} points short: undo or restart}}'**
  String popStuckPoints(int count);

  /// No description provided for @popPoints.
  ///
  /// In en, this message translates to:
  /// **'{score} pts'**
  String popPoints(Object score);

  /// No description provided for @popLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String popLeft(Object count);

  /// No description provided for @popColumns.
  ///
  /// In en, this message translates to:
  /// **'+{count} cols'**
  String popColumns(Object count);

  /// No description provided for @mergeName.
  ///
  /// In en, this message translates to:
  /// **'2048'**
  String get mergeName;

  /// No description provided for @mergeTagline.
  ///
  /// In en, this message translates to:
  /// **'Slide the tiles, merge the twins, build the big one'**
  String get mergeTagline;

  /// No description provided for @mergeRules.
  ///
  /// In en, this message translates to:
  /// **'• Swipe (or press an arrow key) to slide every tile as far as it goes that way.\n• Two tiles with the same number that run into each other merge into one with their sum. A tile merges only once per move.\n• After every move a new 2 (sometimes a 4) appears on an empty cell.\n• Each merge scores the new tile\'s value.\n\nGoals\n• Build the tile: reach the target tile (it depends on the board size and difficulty).\n• Free play: keep going until the board locks up, and beat your best score.\n\nThe game ends when the board is full and no two neighbours match.'**
  String get mergeRules;

  /// No description provided for @mergeHintWhy.
  ///
  /// In en, this message translates to:
  /// **'Looking two moves ahead, this slide keeps the most room for merges. The highlighted tiles merge on the way.'**
  String get mergeHintWhy;

  /// No description provided for @mergeGoalTarget.
  ///
  /// In en, this message translates to:
  /// **'Build the tile'**
  String get mergeGoalTarget;

  /// No description provided for @mergeGoalTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Reach the target tile before the board locks up.'**
  String get mergeGoalTargetHint;

  /// No description provided for @mergeGoalFreeHint.
  ///
  /// In en, this message translates to:
  /// **'No target: play until the board locks up and beat your best score.'**
  String get mergeGoalFreeHint;

  /// No description provided for @mergeReached.
  ///
  /// In en, this message translates to:
  /// **'{tile}!'**
  String mergeReached(int tile);

  /// No description provided for @mergeStuck.
  ///
  /// In en, this message translates to:
  /// **'No moves left: undo or restart'**
  String get mergeStuck;

  /// No description provided for @mergeBest.
  ///
  /// In en, this message translates to:
  /// **'Best {tile}'**
  String mergeBest(int tile);

  /// No description provided for @snakeName.
  ///
  /// In en, this message translates to:
  /// **'Snake'**
  String get snakeName;

  /// No description provided for @snakeTagline.
  ///
  /// In en, this message translates to:
  /// **'Eat the apples, grow longer, don\'t bite your tail'**
  String get snakeTagline;

  /// No description provided for @snakeRules.
  ///
  /// In en, this message translates to:
  /// **'• The snake moves on its own. Swipe (or press an arrow key) to turn it.\n• Each apple makes it one cell longer and scores a point. It gets a little faster as it grows.\n• Running into a wall or into itself ends the run.\n• Tap the board (or press space) to pause, and swipe to go on.\n\nGoals\n• Free play: eat as many apples as you can, and beat your best score.\n• Apple target: eat the set number of apples (more on bigger boards and harder levels) without crashing.\n\nThe difficulty sets the speed.'**
  String get snakeRules;

  /// No description provided for @snakeGoalTarget.
  ///
  /// In en, this message translates to:
  /// **'Apple target'**
  String get snakeGoalTarget;

  /// No description provided for @snakeGoalTargetHint.
  ///
  /// In en, this message translates to:
  /// **'Eat a set number of apples without crashing.'**
  String get snakeGoalTargetHint;

  /// No description provided for @snakeGoalFreeHint.
  ///
  /// In en, this message translates to:
  /// **'No target: eat as many apples as you can before you crash.'**
  String get snakeGoalFreeHint;

  /// No description provided for @snakeFed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 apple!} other{{count} apples!}}'**
  String snakeFed(int count);

  /// No description provided for @snakeFull.
  ///
  /// In en, this message translates to:
  /// **'The board is full!'**
  String get snakeFull;

  /// No description provided for @snakeApples.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 apple} other{{count} apples}}'**
  String snakeApples(int count);

  /// No description provided for @snakeLength.
  ///
  /// In en, this message translates to:
  /// **'Length {count}'**
  String snakeLength(int count);

  /// No description provided for @snakeStart.
  ///
  /// In en, this message translates to:
  /// **'Swipe to start'**
  String get snakeStart;

  /// No description provided for @snakePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused: swipe to go on'**
  String get snakePaused;

  /// No description provided for @snakeCrashed.
  ///
  /// In en, this message translates to:
  /// **'Crashed! Tap to try again'**
  String get snakeCrashed;

  /// No description provided for @junctionName.
  ///
  /// In en, this message translates to:
  /// **'Junction'**
  String get junctionName;

  /// No description provided for @junctionTagline.
  ///
  /// In en, this message translates to:
  /// **'Flip the switches and send every train to its own station'**
  String get junctionTagline;

  /// No description provided for @junctionRules.
  ///
  /// In en, this message translates to:
  /// **'• Trains come out of the tunnel one by one and run along the track on their own.\n• Every train carries a symbol, and its station has the same one.\n• At a switch the track splits in two. Tap a switch to flip it: the lever points at the branch the next train takes. A train takes the branch the switch is set to as it passes.\n• A train that reaches its own station scores; one that reaches another station is a miss.\n• Tap anywhere else on the board (or press space) to pause, and tap to go on.\n\nGoals\n• 20 trains: route a set number of trains and get as many as you can to their stations.\n• Timed: get as many trains to their stations as you can in two minutes.\n\nThe difficulty sets the speed, how often trains leave and how many stations there are; bigger boards have more switches.'**
  String get junctionRules;

  /// No description provided for @junctionGoalTrains.
  ///
  /// In en, this message translates to:
  /// **'{count} trains'**
  String junctionGoalTrains(int count);

  /// No description provided for @junctionGoalTrainsHint.
  ///
  /// In en, this message translates to:
  /// **'Route a set number of trains and get as many as you can to their stations.'**
  String get junctionGoalTrainsHint;

  /// No description provided for @junctionGoalTimed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 minute} other{{count} minutes}}'**
  String junctionGoalTimed(int count);

  /// No description provided for @junctionGoalTimedHint.
  ///
  /// In en, this message translates to:
  /// **'Get as many trains to their stations as you can before the time runs out.'**
  String get junctionGoalTimedHint;

  /// No description provided for @junctionFinished.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} trains made it'**
  String junctionFinished(int count, int total);

  /// No description provided for @junctionTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up!'**
  String get junctionTimeUp;

  /// No description provided for @junctionArrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived: {count}'**
  String junctionArrived(int count);

  /// No description provided for @junctionMisses.
  ///
  /// In en, this message translates to:
  /// **'Missed: {count}'**
  String junctionMisses(int count);

  /// No description provided for @junctionStart.
  ///
  /// In en, this message translates to:
  /// **'Tap to start'**
  String get junctionStart;

  /// No description provided for @junctionPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused: tap to go on'**
  String get junctionPaused;

  /// No description provided for @junctionWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong station! Tap to try again'**
  String get junctionWrong;

  /// No description provided for @turnaboutName.
  ///
  /// In en, this message translates to:
  /// **'Turnabout'**
  String get turnaboutName;

  /// No description provided for @turnaboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Race a rival to the star through a maze that keeps turning'**
  String get turnaboutTagline;

  /// No description provided for @turnaboutRules.
  ///
  /// In en, this message translates to:
  /// **'• You and a rival start in opposite corners of a maze, with a star between you, just as far from both.\n• Swipe (or press an arrow key) to move one cell; keep the swipe going to move on. The rival runs the shortest way at its own pace.\n• Every few seconds the whole maze makes a quarter turn (on hard sometimes a half turn). An arrow warns you just before. Your moves stay on screen: up is always up on the screen.\n• Whoever reaches the star first wins the round. Every round is a new maze.\n• Tap the board (or press space) to pause.\n\nGoals\n• 5 rounds: win as many rounds as you can.\n• 3 lives: play on until the rival has won three rounds; it gets a little faster as you win.\n\nThe difficulty sets the rival\'s pace, the mazes and how often they turn.'**
  String get turnaboutRules;

  /// No description provided for @turnaboutGoalRoundsHint.
  ///
  /// In en, this message translates to:
  /// **'Race a set number of rounds and win as many as you can.'**
  String get turnaboutGoalRoundsHint;

  /// No description provided for @turnaboutGoalLivesHint.
  ///
  /// In en, this message translates to:
  /// **'Race on until the rival has won {count, plural, one{a round} other{{count} rounds}}; it gets faster as you win. Beat your best score.'**
  String turnaboutGoalLivesHint(int count);

  /// No description provided for @turnaboutFinished.
  ///
  /// In en, this message translates to:
  /// **'You won {count} of {total} rounds'**
  String turnaboutFinished(int count, int total);

  /// No description provided for @turnaboutStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No rounds won} one{1 round won} other{{count} rounds won}}'**
  String turnaboutStreak(int count);

  /// No description provided for @turnaboutRound.
  ///
  /// In en, this message translates to:
  /// **'Round {round}'**
  String turnaboutRound(int round);

  /// No description provided for @turnaboutScore.
  ///
  /// In en, this message translates to:
  /// **'You {wins} : {losses} Rival'**
  String turnaboutScore(int wins, int losses);

  /// No description provided for @turnaboutStart.
  ///
  /// In en, this message translates to:
  /// **'Swipe to start'**
  String get turnaboutStart;

  /// No description provided for @turnaboutPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused: swipe to go on'**
  String get turnaboutPaused;

  /// No description provided for @turnaboutWon.
  ///
  /// In en, this message translates to:
  /// **'The star is yours! Swipe for the next round'**
  String get turnaboutWon;

  /// No description provided for @turnaboutLost.
  ///
  /// In en, this message translates to:
  /// **'The rival got there first. Swipe for the next round'**
  String get turnaboutLost;

  /// No description provided for @turnaboutLostPractice.
  ///
  /// In en, this message translates to:
  /// **'The rival got there first! Tap to try again'**
  String get turnaboutLostPractice;

  /// No description provided for @pipesName.
  ///
  /// In en, this message translates to:
  /// **'Pipes'**
  String get pipesName;

  /// No description provided for @pipesTagline.
  ///
  /// In en, this message translates to:
  /// **'Connect every pipe to the source'**
  String get pipesTagline;

  /// No description provided for @pipesRules.
  ///
  /// In en, this message translates to:
  /// **'• Rotate the tiles so that every pipe connects back to the source (the ringed tile).\n• No pipe end may be left open, and the network may not contain loops.\n• Water flows through everything already connected to the source.\n• Tiles with a dot in the corner are fixed and already in place.\n\nTap a tile to rotate it clockwise; long-press / right-click rotates it back.'**
  String get pipesRules;

  /// No description provided for @pipesHintWhy.
  ///
  /// In en, this message translates to:
  /// **'This move turns the highlighted tile the way it lies in a network that joins every pipe.'**
  String get pipesHintWhy;

  /// No description provided for @famPlumbing.
  ///
  /// In en, this message translates to:
  /// **'Plumbing'**
  String get famPlumbing;

  /// No description provided for @famPlumbingAbout.
  ///
  /// In en, this message translates to:
  /// **'Turn the pipe tiles until the water flows where it should'**
  String get famPlumbingAbout;

  /// No description provided for @channelName.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get channelName;

  /// No description provided for @channelTagline.
  ///
  /// In en, this message translates to:
  /// **'Lead the water from the source to the drain'**
  String get channelTagline;

  /// No description provided for @channelRules.
  ///
  /// In en, this message translates to:
  /// **'• Turn the tiles so that one pipe carries the water from the source (the ringed tile) to the drain (the tile with the square).\n• The other tiles don\'t matter, and pipe ends may stay open.\n• Water leaves a tile by all its other ends, but it goes straight across a bridge (a crossing), so the pipe can pass a bridge twice.\n• Tiles with a dot in the corner are fixed and already in place.\n\nTap a tile to rotate it clockwise; long-press / right-click rotates it back.'**
  String get channelRules;

  /// No description provided for @channelHintWhy.
  ///
  /// In en, this message translates to:
  /// **'This move turns the highlighted tile so the water gets one tile further, along the pipe that needs the fewest tiles turned.'**
  String get channelHintWhy;

  /// No description provided for @shikakuName.
  ///
  /// In en, this message translates to:
  /// **'Shikaku'**
  String get shikakuName;

  /// No description provided for @shikakuTagline.
  ///
  /// In en, this message translates to:
  /// **'Split the grid into numbered rectangles'**
  String get shikakuTagline;

  /// No description provided for @shikakuRules.
  ///
  /// In en, this message translates to:
  /// **'• Divide the whole grid into rectangles (squares count too).\n• Every rectangle contains exactly one number.\n• That number equals the rectangle\'s area in cells.\n\nDrag from one corner to the opposite corner to draw a rectangle. Tap a rectangle to remove it.'**
  String get shikakuRules;

  /// No description provided for @trailName.
  ///
  /// In en, this message translates to:
  /// **'Trail'**
  String get trailName;

  /// No description provided for @trailTagline.
  ///
  /// In en, this message translates to:
  /// **'One path through every cell, numbers in order'**
  String get trailTagline;

  /// No description provided for @trailRules.
  ///
  /// In en, this message translates to:
  /// **'• Draw a single path that starts at 1 and visits every cell exactly once.\n• The path moves up, down, left or right (no diagonals).\n• It must pass the numbers in order (1 → 2 → 3 → …) and finish on the last number.\n\nDrag to draw. Drag back over the path to undo steps, or tap a cell of the path to cut it there.'**
  String get trailRules;

  /// No description provided for @atomsName.
  ///
  /// In en, this message translates to:
  /// **'Atoms'**
  String get atomsName;

  /// No description provided for @atomsTagline.
  ///
  /// In en, this message translates to:
  /// **'Bond every atom to match its number'**
  String get atomsTagline;

  /// No description provided for @atomsRules.
  ///
  /// In en, this message translates to:
  /// **'• Connect the atoms with horizontal or vertical bonds.\n• Each atom needs exactly as many bonds as its number.\n• Two atoms can share one or two bonds.\n• Bonds can\'t cross each other or pass through atoms.\n• All atoms must end up connected into one molecule.\n\nDrag from an atom towards a neighbour to add a bond (1 → 2 → none). You can also tap the space between two atoms.'**
  String get atomsRules;

  /// No description provided for @litsName.
  ///
  /// In en, this message translates to:
  /// **'Tetra'**
  String get litsName;

  /// No description provided for @litsTagline.
  ///
  /// In en, this message translates to:
  /// **'One tetromino in every region'**
  String get litsTagline;

  /// No description provided for @litsRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade exactly 4 connected cells in every outlined region, forming an L, I, T or S shape (rotations and mirror images allowed).\n• All shaded cells together form one connected area.\n• No 2×2 block may be fully shaded.\n• Two identical shapes may not touch each other across a region border.\n\nTap a cell to cycle empty → shaded → dot (your \"not shaded\" note).'**
  String get litsRules;

  /// No description provided for @labyrinthName.
  ///
  /// In en, this message translates to:
  /// **'Labyrinth'**
  String get labyrinthName;

  /// No description provided for @labyrinthTagline.
  ///
  /// In en, this message translates to:
  /// **'Find the way from corner to corner'**
  String get labyrinthTagline;

  /// No description provided for @labyrinthRules.
  ///
  /// In en, this message translates to:
  /// **'• Find the way through the maze from the entrance in the top-left corner to the exit in the bottom-right corner.\n• You can\'t pass through walls.\n\nDrag from the end of your path to walk on. Drag back to retrace your steps, or tap a cell of the path to go back there.'**
  String get labyrinthRules;

  /// No description provided for @labyrinthHintWhy.
  ///
  /// In en, this message translates to:
  /// **'This move draws the path along the highlighted cells, on the way out, up to the next junction.'**
  String get labyrinthHintWhy;

  /// No description provided for @labyrinthHintBack.
  ///
  /// In en, this message translates to:
  /// **'The path has left the way out: this move cuts it back to where it did and goes on along the highlighted cells to the next junction.'**
  String get labyrinthHintBack;

  /// No description provided for @tagDrive.
  ///
  /// In en, this message translates to:
  /// **'drive, car, taxi, pick up, deliver, pets, animals, fuel, route planning'**
  String get tagDrive;

  /// No description provided for @homewardName.
  ///
  /// In en, this message translates to:
  /// **'Homeward'**
  String get homewardName;

  /// No description provided for @homewardTagline.
  ///
  /// In en, this message translates to:
  /// **'Drive every pet home before the fuel runs out'**
  String get homewardTagline;

  /// No description provided for @homewardRules.
  ///
  /// In en, this message translates to:
  /// **'• Drive the car along the roads. Every road between two crossings takes one unit of fuel.\n• Drive to a pet to pick it up, then drive to the home with the same symbol to drop it off. Both happen by themselves.\n• The car has only so many seats: a pet you reach while every seat is taken keeps waiting. With a seat free, it always gets in.\n• Bring every pet home before the fuel runs out.\n\nTap a crossing next to the car, or one further along a straight road, to drive there. Or drag along the roads. If the fuel runs out, undo or restart.'**
  String get homewardRules;

  /// No description provided for @homewardHintWhy.
  ///
  /// In en, this message translates to:
  /// **'Drive to the highlighted crossing: it is the first road of a shortest plan that brings every pet home with the fuel left.'**
  String get homewardHintWhy;

  /// No description provided for @homewardHintBack.
  ///
  /// In en, this message translates to:
  /// **'From here the fuel left isn\'t enough, so this move takes the route back to where it still is, then drives to the highlighted crossing.'**
  String get homewardHintBack;

  /// No description provided for @homewardFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel {left} / {limit}'**
  String homewardFuel(int left, int limit);

  /// No description provided for @homewardOutOfFuel.
  ///
  /// In en, this message translates to:
  /// **'Out of fuel: undo or restart'**
  String get homewardOutOfFuel;

  /// No description provided for @tutHomeward1.
  ///
  /// In en, this message translates to:
  /// **'Tap a crossing next to the car to drive there. Every road costs one unit of fuel. Drive to the pet to pick it up, then bring it to the home with the same symbol.'**
  String get tutHomeward1;

  /// No description provided for @tutHomeward2.
  ///
  /// In en, this message translates to:
  /// **'This car has one seat. A pet you reach while the seat is taken keeps waiting, so take one pet home before you fetch the next. Bring both home.'**
  String get tutHomeward2;

  /// No description provided for @tutHomeward3.
  ///
  /// In en, this message translates to:
  /// **'Now there\'s no fuel to spare, and the car has two seats. Rushing to the nearest pet isn\'t always best: plan a drive that picks up both pets and then passes both homes.'**
  String get tutHomeward3;

  /// No description provided for @tutHomeward4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Before you set off, look where each pet lives, and plan a drive that passes pets and homes on the way.'**
  String get tutHomeward4;

  /// No description provided for @tutHomewardS1.
  ///
  /// In en, this message translates to:
  /// **'Chain the trips: plan so that each drop-off lies on the way to the next pet, and pick up a pet early when its home lies along a road you will drive anyway. This board has no fuel to spare.'**
  String get tutHomewardS1;

  /// No description provided for @tutHomewardS2.
  ///
  /// In en, this message translates to:
  /// **'Hard boards leave no fuel to spare and give the car only two seats. Plan the whole drive before the first road: a seat taken too early makes you drive past a pet you need, so sometimes take another road around a pet.'**
  String get tutHomewardS2;

  /// No description provided for @blockadeName.
  ///
  /// In en, this message translates to:
  /// **'Blockade'**
  String get blockadeName;

  /// No description provided for @blockadeTagline.
  ///
  /// In en, this message translates to:
  /// **'Slip past the patrol ships into the harbour'**
  String get blockadeTagline;

  /// No description provided for @blockadeRules.
  ///
  /// In en, this message translates to:
  /// **'• Sail the boat to the harbour. Each turn the boat moves one cell (up, down, left or right) or waits where it is. Rocks block the way.\n• After every turn, each patrol ship sails one cell along its beat: back and forth along a line, or round and round a loop. Its beat is drawn on the board, and a ring shows where the ship will be after your next turn.\n• Don\'t get caught: never end a turn on a ship\'s cell, and never swap places with a ship. No ship ever enters the start or the harbour.\n• Reach the harbour within the turns you have.\n\nTap a cell next to the boat to sail there, or drag. Tap the boat or Wait to stay put for a turn. On a keyboard, use the arrow keys and the space bar. If you\'re caught or out of turns, undo or restart.'**
  String get blockadeRules;

  /// No description provided for @blockadeHintWhy.
  ///
  /// In en, this message translates to:
  /// **'Take the boat to the highlighted cell (or wait there): it is the first turn of a fastest passage that no patrol ship catches.'**
  String get blockadeHintWhy;

  /// No description provided for @blockadeHintBack.
  ///
  /// In en, this message translates to:
  /// **'From here the harbour can\'t be reached safely in the turns left, so this move takes turns back to where it still can, then goes to the highlighted cell.'**
  String get blockadeHintBack;

  /// No description provided for @blockadeTurn.
  ///
  /// In en, this message translates to:
  /// **'Turn {turn} / {limit}'**
  String blockadeTurn(int turn, int limit);

  /// No description provided for @blockadeWait.
  ///
  /// In en, this message translates to:
  /// **'Wait'**
  String get blockadeWait;

  /// No description provided for @blockadeCaught.
  ///
  /// In en, this message translates to:
  /// **'Caught by a patrol ship: undo or restart'**
  String get blockadeCaught;

  /// No description provided for @blockadeOutOfTurns.
  ///
  /// In en, this message translates to:
  /// **'Out of turns: undo or restart'**
  String get blockadeOutOfTurns;

  /// No description provided for @tutBlockade1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell next to the boat to sail there, one cell per turn. Rocks block the way. Sail to the harbour.'**
  String get tutBlockade1;

  /// No description provided for @tutBlockade2.
  ///
  /// In en, this message translates to:
  /// **'After each of your turns, every patrol ship sails one cell along its beat, and the ring shows where it goes next. Don\'t end a turn where a ship will be, and don\'t swap places with one. Tap the boat or Wait to stay put for a turn.'**
  String get tutBlockade2;

  /// No description provided for @tutBlockade3.
  ///
  /// In en, this message translates to:
  /// **'This ship sails round and round the island, and there are no turns to spare: the counter shows how many you have. The short way runs head-on into the ship, and there\'s no time to wait. Go round the island the other way, right behind the ship.'**
  String get tutBlockade3;

  /// No description provided for @tutBlockade4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Before you set off, watch where each ship goes and plan when to pass each one.'**
  String get tutBlockade4;

  /// No description provided for @tutBlockadeS1.
  ///
  /// In en, this message translates to:
  /// **'A ship never surprises you: its dots show its whole beat, and the ring shows where it will be after your turn. You may sail into a cell a ship is just leaving, as long as it isn\'t coming to the cell you leave. Here there are no turns to spare: count the ships\' beats and slip through the gaps.'**
  String get tutBlockadeS1;

  /// No description provided for @tutBlockadeS2.
  ///
  /// In en, this message translates to:
  /// **'Hard boards leave no turns to spare. Plan the whole passage before the first turn: if you must wait, wait where no ship comes, and a detour right behind a ship often beats waiting for it.'**
  String get tutBlockadeS2;

  /// No description provided for @campName.
  ///
  /// In en, this message translates to:
  /// **'Campsite'**
  String get campName;

  /// No description provided for @campTagline.
  ///
  /// In en, this message translates to:
  /// **'Pitch a tent next to every tree'**
  String get campTagline;

  /// No description provided for @campRules.
  ///
  /// In en, this message translates to:
  /// **'• Pitch one tent for every tree, right next to it (up, down, left or right).\n• Every tree gets its own tent, and every tent belongs to one tree next to it.\n• Tents never touch each other, not even diagonally.\n• The numbers outside the grid tell how many tents are in each row and column.\n\nTap a cell to cycle empty → grass (your \"no tent here\" note) → tent. Right-click cycles back. Slide across cells to mark them all in one go. A long press puts grass on every cell where the placed tents leave no room for another.'**
  String get campRules;

  /// No description provided for @islandsName.
  ///
  /// In en, this message translates to:
  /// **'Islands'**
  String get islandsName;

  /// No description provided for @islandsTagline.
  ///
  /// In en, this message translates to:
  /// **'Flood the sea around the numbered islands'**
  String get islandsTagline;

  /// No description provided for @islandsRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade the sea so that the unshaded cells form islands.\n• Every island contains exactly one number, which equals its size in cells.\n• Islands only touch the sea, never each other (diagonal corners are fine).\n• The whole sea is connected, and it has no 2×2 pools.\n\nTap a cell to cycle empty → sea → dot (your \"land\" note). Long-press / right-click cycles back.'**
  String get islandsRules;

  /// No description provided for @minesName.
  ///
  /// In en, this message translates to:
  /// **'Mines'**
  String get minesName;

  /// No description provided for @minesTagline.
  ///
  /// In en, this message translates to:
  /// **'Find every mine, logic only'**
  String get minesTagline;

  /// No description provided for @minesRules.
  ///
  /// In en, this message translates to:
  /// **'• Open every cell that has no mine.\n• A number tells how many mines are in the 8 cells around it.\n• You never need to guess: every board can be cleared by logic.\n• Opening a cell with no mines around it opens its neighbours too.\n\nTap a cell to dig, long-press / right-click to flag it (or switch to Flag below). Tap a number whose flags are all placed to dig the rest around it. Digging a mine flags it with a bang, and the game goes on.'**
  String get minesRules;

  /// No description provided for @minesDig.
  ///
  /// In en, this message translates to:
  /// **'Dig'**
  String get minesDig;

  /// No description provided for @minesFlag.
  ///
  /// In en, this message translates to:
  /// **'Flag'**
  String get minesFlag;

  /// No description provided for @minesBoom.
  ///
  /// In en, this message translates to:
  /// **'Boom! That was a mine, so it\'s flagged now'**
  String get minesBoom;

  /// No description provided for @lampsName.
  ///
  /// In en, this message translates to:
  /// **'Lamps'**
  String get lampsName;

  /// No description provided for @lampsTagline.
  ///
  /// In en, this message translates to:
  /// **'Light up every cell, lamps never face each other'**
  String get lampsTagline;

  /// No description provided for @lampsRules.
  ///
  /// In en, this message translates to:
  /// **'• Place lamps in the empty cells (not on walls). A lamp lights its own cell and its row and column until a wall.\n• Every empty cell must be lit.\n• No lamp may shine on another lamp.\n• A number on a wall tells how many lamps are right next to it (up, down, left or right).\n\nTap a cell to cycle empty → dot (your \"no lamp\" note) → lamp. Long-press / right-click cycles back.'**
  String get lampsRules;

  /// No description provided for @fenceName.
  ///
  /// In en, this message translates to:
  /// **'Fence'**
  String get fenceName;

  /// No description provided for @fenceTagline.
  ///
  /// In en, this message translates to:
  /// **'One loop that fits around the numbers'**
  String get fenceTagline;

  /// No description provided for @fenceRules.
  ///
  /// In en, this message translates to:
  /// **'• Draw one closed loop along the dotted lines.\n• The loop never crosses or touches itself.\n• A number tells how many of its cell\'s four sides the loop uses. Cells without a number can have any count.\n\nTap between two dots to draw a line, tap again to mark it with a cross, and once more to clear it. Drag from dot to dot to draw several lines, or to erase them if you start on a line.'**
  String get fenceRules;

  /// No description provided for @pearlsName.
  ///
  /// In en, this message translates to:
  /// **'Pearls'**
  String get pearlsName;

  /// No description provided for @pearlsTagline.
  ///
  /// In en, this message translates to:
  /// **'Thread one loop through all the pearls'**
  String get pearlsTagline;

  /// No description provided for @pearlsRules.
  ///
  /// In en, this message translates to:
  /// **'• Draw one closed loop through the centers of the cells. It never crosses or touches itself, and it doesn\'t have to visit every cell.\n• The loop passes through every pearl.\n• At a black pearl it turns, and it goes straight on through the cells before and after.\n• At a white pearl it goes straight, and it turns in the cell before or after (or both).\n\nDrag through cells to draw the loop, or drag along it to erase. Tap between two cells to cycle line → cross → empty.'**
  String get pearlsRules;

  /// No description provided for @railsName.
  ///
  /// In en, this message translates to:
  /// **'Rails'**
  String get railsName;

  /// No description provided for @railsTagline.
  ///
  /// In en, this message translates to:
  /// **'Lay one track from the entry to the exit'**
  String get railsTagline;

  /// No description provided for @railsRules.
  ///
  /// In en, this message translates to:
  /// **'• Lay one track through the centers of the cells, from the entry on the left edge to the exit on the bottom edge.\n• The track never branches, crosses itself or closes into a loop, and it doesn\'t have to visit every cell.\n• The numbers above and to the right of the grid tell how many cells of each column and row the track passes through.\n• Pieces already on the board are fixed: the track runs through them exactly as shown.\n\nDrag through cells to lay track, or drag along it to erase. Tap the center of a cell to cycle empty → track note → dot (your \"no track here\" note), or tap between two cells to cycle track → cross → empty.'**
  String get railsRules;

  /// No description provided for @blocksName.
  ///
  /// In en, this message translates to:
  /// **'Blocks'**
  String get blocksName;

  /// No description provided for @blocksTagline.
  ///
  /// In en, this message translates to:
  /// **'Numbers 1 to k in every region of k cells'**
  String get blocksTagline;

  /// No description provided for @blocksRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill every cell with a number.\n• A region of k cells holds each number from 1 to k exactly once (a region of one cell holds a 1).\n• Equal numbers never touch, not even diagonally.\n• Given numbers are fixed.\n\nPick a number in the palette and tap cells to place it, or tap a cell first and then a number. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get blocksRules;

  /// No description provided for @pairsName.
  ///
  /// In en, this message translates to:
  /// **'Pairs'**
  String get pairsName;

  /// No description provided for @pairsTagline.
  ///
  /// In en, this message translates to:
  /// **'Two shaded cells in every region, side by side'**
  String get pairsTagline;

  /// No description provided for @pairsRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade exactly two cells in every outlined region.\n• Every shaded cell touches exactly one other shaded cell side by side, so the shading is all pairs.\n• Pairs never touch each other side by side (corners are fine).\n\nTap a cell to cycle empty → shaded → dot (your \"not shaded\" note). Right-click cycles back. Slide across cells to mark them all in one go. A long press puts a dot on every cell the finished pairs rule out.'**
  String get pairsRules;

  /// No description provided for @plotsName.
  ///
  /// In en, this message translates to:
  /// **'Plots'**
  String get plotsName;

  /// No description provided for @plotsTagline.
  ///
  /// In en, this message translates to:
  /// **'Split the grid into plots as big as their numbers'**
  String get plotsTagline;

  /// No description provided for @plotsRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill every cell with a number.\n• Equal numbers that touch side by side form a plot, and a plot has exactly as many cells as its number: a 3 lies in a plot of three cells.\n• Two plots of the same size never touch side by side (they would be one plot).\n• Some plots show no number at all.\n\nPick a number in the palette and tap cells to fill them, or tap a cell first and then a number. Lines appear between different numbers, so you can see the plots take shape.'**
  String get plotsRules;

  /// No description provided for @linksName.
  ///
  /// In en, this message translates to:
  /// **'Links'**
  String get linksName;

  /// No description provided for @linksTagline.
  ///
  /// In en, this message translates to:
  /// **'Join the pairs and fill the grid'**
  String get linksTagline;

  /// No description provided for @linksRules.
  ///
  /// In en, this message translates to:
  /// **'• Join each pair of equal dots with a path through neighbouring cells (no diagonals).\n• Paths never cross, branch or share a cell.\n• Together the paths fill every cell of the grid.\n\nDrag from a dot to draw its path; drawing across another path cuts it. Tap a dot to clear its path, or a cell of a path to cut the path there.'**
  String get linksRules;

  /// No description provided for @arrowsName.
  ///
  /// In en, this message translates to:
  /// **'Arrows'**
  String get arrowsName;

  /// No description provided for @arrowsTagline.
  ///
  /// In en, this message translates to:
  /// **'Shade what the arrows count, loop through the rest'**
  String get arrowsTagline;

  /// No description provided for @arrowsRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade some cells. Shaded cells never touch side by side.\n• Draw one closed loop through the centers of all the other cells. It never branches or crosses itself.\n• Clue cells (a number and an arrow) are neither shaded nor on the loop. A clue\'s number counts the shaded cells in its arrow\'s direction, all the way to the edge.\n\nDrag through cells to draw the loop, or along it to erase. Tap the center of a cell to cycle empty → shaded → dot (your \"on the loop\" note), or tap between two cells to cycle line → cross → empty.'**
  String get arrowsRules;

  /// No description provided for @learnTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get learnTitle;

  /// No description provided for @learnIntro.
  ///
  /// In en, this message translates to:
  /// **'Short interactive lessons: every step is a tiny board that shows one rule or trick.'**
  String get learnIntro;

  /// No description provided for @learnSteps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 step} other{{count} steps}}'**
  String learnSteps(int count);

  /// No description provided for @learnDone.
  ///
  /// In en, this message translates to:
  /// **'Learned'**
  String get learnDone;

  /// No description provided for @tutorialOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'New to {name}?'**
  String tutorialOfferTitle(String name);

  /// No description provided for @tutorialOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Take a quick interactive lesson first? A few tiny boards show you every rule.'**
  String get tutorialOfferBody;

  /// No description provided for @tutorialOfferNo.
  ///
  /// In en, this message translates to:
  /// **'No, thanks'**
  String get tutorialOfferNo;

  /// No description provided for @tutorialOfferYes.
  ///
  /// In en, this message translates to:
  /// **'Show me how'**
  String get tutorialOfferYes;

  /// No description provided for @tutorialTitle.
  ///
  /// In en, this message translates to:
  /// **'How to play {name}'**
  String tutorialTitle(String name);

  /// No description provided for @tutorialStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String tutorialStep(int step, int total);

  /// No description provided for @tutorialNice.
  ///
  /// In en, this message translates to:
  /// **'Nice!'**
  String get tutorialNice;

  /// No description provided for @tutorialNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tutorialNext;

  /// No description provided for @tutorialFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get tutorialFinish;

  /// No description provided for @tutorialShowMe.
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get tutorialShowMe;

  /// Badge in the Show me panel of a strategy lesson when the shown step uses the technique the lesson teaches.
  ///
  /// In en, this message translates to:
  /// **'The trick from this lesson'**
  String get tutorialLessonTrick;

  /// Show me panel text for a hint without its own reason.
  ///
  /// In en, this message translates to:
  /// **'Here is a good move: look at the highlighted cells.'**
  String get tutorialHintMove;

  /// No description provided for @tutorialPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous step'**
  String get tutorialPrevious;

  /// No description provided for @tutorialReset.
  ///
  /// In en, this message translates to:
  /// **'Start this step over'**
  String get tutorialReset;

  /// No description provided for @tutorialFinishedTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve got it!'**
  String get tutorialFinishedTitle;

  /// No description provided for @tutorialFinishedBody.
  ///
  /// In en, this message translates to:
  /// **'That\'s everything you need to play {name}.'**
  String tutorialFinishedBody(String name);

  /// No description provided for @tutorialPlay.
  ///
  /// In en, this message translates to:
  /// **'Play now'**
  String get tutorialPlay;

  /// No description provided for @tutorialAgain.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get tutorialAgain;

  /// No description provided for @tutorialClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get tutorialClose;

  /// No description provided for @tutorialStrategies.
  ///
  /// In en, this message translates to:
  /// **'Learn strategies'**
  String get tutorialStrategies;

  /// No description provided for @strategiesTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} strategies'**
  String strategiesTitle(String name);

  /// No description provided for @strategiesFinishedBody.
  ///
  /// In en, this message translates to:
  /// **'You know the main techniques for solving {name}.'**
  String strategiesFinishedBody(String name);

  /// No description provided for @learnBasicsTab.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get learnBasicsTab;

  /// No description provided for @learnStrategiesTab.
  ///
  /// In en, this message translates to:
  /// **'Strategies'**
  String get learnStrategiesTab;

  /// No description provided for @learnStrategiesIntro.
  ///
  /// In en, this message translates to:
  /// **'For when you know the rules: each lesson shows a technique that strong players use, on a board that needs it.'**
  String get learnStrategiesIntro;

  /// No description provided for @tutMambo1.
  ///
  /// In en, this message translates to:
  /// **'Fill every cell with a sun or a moon. Never three of the same in a row: after two suns side by side comes a moon. Tap a highlighted cell to cycle empty → sun → moon.'**
  String get tutMambo1;

  /// No description provided for @tutMambo2.
  ///
  /// In en, this message translates to:
  /// **'Every row and column holds as many suns as moons. The top row already has its two suns, so its other cells are moons. The right column works the same way.'**
  String get tutMambo2;

  /// No description provided for @tutMambo3.
  ///
  /// In en, this message translates to:
  /// **'An = between two cells means they hold the same symbol. Match the highlighted cells to their neighbours.'**
  String get tutMambo3;

  /// No description provided for @tutMambo4.
  ///
  /// In en, this message translates to:
  /// **'A × means the two cells are different: one sun, one moon.'**
  String get tutMambo4;

  /// No description provided for @tutMambo5.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board: use every rule together. Tip: the palette button at the top lets you stamp one symbol on many cells, and a long press (or right-click) cycles backwards.'**
  String get tutMambo5;

  /// No description provided for @tutMamboS1.
  ///
  /// In en, this message translates to:
  /// **'When no rule applies directly, ask “what if?”. The highlighted pair is joined by =, so both cells hold the same symbol. Two suns would give the top row three suns out of four, so both are moons.'**
  String get tutMamboS1;

  /// No description provided for @tutMamboS2.
  ///
  /// In en, this message translates to:
  /// **'A harder board, where you\'ll need that trick often: try a symbol in a cell and follow the rules a few steps. If something breaks, the other symbol is right. A × pair always holds one of each, so it counts as one sun and one moon in its row.'**
  String get tutMamboS2;

  /// No description provided for @tutSudoku1.
  ///
  /// In en, this message translates to:
  /// **'Each row, column and box (the thick outlines) holds every number from 1 to 4 once. This row is missing one number: pick it in the palette, then tap the empty cell.'**
  String get tutSudoku1;

  /// No description provided for @tutSudoku2.
  ///
  /// In en, this message translates to:
  /// **'By their row, these two cells could be 3 or 4. Their columns decide: each column is missing just one number.'**
  String get tutSudoku2;

  /// No description provided for @tutSudoku3.
  ///
  /// In en, this message translates to:
  /// **'The boxes count too: every box needs 1 to 4 once. Finish the last box.'**
  String get tutSudoku3;

  /// No description provided for @tutSudoku4.
  ///
  /// In en, this message translates to:
  /// **'Not sure yet? Take notes. Turn on the pencil next to the palette, select the highlighted cell and note every number it could still hold.'**
  String get tutSudoku4;

  /// No description provided for @tutSudoku4How.
  ///
  /// In en, this message translates to:
  /// **'Turn on the pencil, select the highlighted cell and tap 2 and 4: its row, column and box already hold every other number.'**
  String get tutSudoku4How;

  /// No description provided for @tutSudoku5.
  ///
  /// In en, this message translates to:
  /// **'Now a whole puzzle. Selecting a cell tints its row, column and box, and highlights the same number elsewhere. Settings can remove notes for you when you place a number.'**
  String get tutSudoku5;

  /// No description provided for @tutSudokuS1.
  ///
  /// In en, this message translates to:
  /// **'Look at one number instead of one cell. The highlighted box needs a 1: the 1s in its columns and in its second row rule out every cell but one. Then finish the board the same way.'**
  String get tutSudokuS1;

  /// No description provided for @tutSudokuS2.
  ///
  /// In en, this message translates to:
  /// **'Two more tricks. Pairs: two cells of a line or box that can only hold the same two numbers claim them. Pointing: if a box\'s spots for a number share a line, the rest of that line can\'t have it.'**
  String get tutSudokuS2;

  /// No description provided for @tutSudokuS3.
  ///
  /// In en, this message translates to:
  /// **'Hidden pairs: when two numbers fit only in the same two cells of a row, column or box, those cells belong to them, so every other note there can go. The same works for three numbers in three cells.'**
  String get tutSudokuS3;

  /// No description provided for @tutSudokuS4.
  ///
  /// In en, this message translates to:
  /// **'X-Wing: in two rows a number fits only in the same two columns. One row takes the left spot and the other the right one, so the rest of both columns can\'t have it. With three rows and columns it\'s a Swordfish.'**
  String get tutSudokuS4;

  /// No description provided for @tutSudokuS5.
  ///
  /// In en, this message translates to:
  /// **'Y-Wing: a cell that holds x or y sees one cell of x or z and one of y or z. Whatever the first one is, one of the others is z, so z is ruled out wherever both of them see.'**
  String get tutSudokuS5;

  /// No description provided for @tutSudokuS6.
  ///
  /// In en, this message translates to:
  /// **'Two links: when a number has only two spots in a row, one of them holds it. Take two such rows where one end of each shares a column: those two ends can\'t both hold it, so one of the other two ends does, and cells that see both of those can\'t. A row and a column whose ends share a box work the same way.'**
  String get tutSudokuS6;

  /// No description provided for @tutSudokuS7.
  ///
  /// In en, this message translates to:
  /// **'W-Wing: two cells far apart that can only be x or y. If x has only two spots in some line or box, one seeing each cell, the two cells can\'t both be x. So one of them is y, and y is ruled out wherever both of them see.'**
  String get tutSudokuS7;

  /// No description provided for @tutKings1.
  ///
  /// In en, this message translates to:
  /// **'Put exactly one crown in every row, every column and every colored region. Three are placed, and the last one has just one spot left. Tap it twice: first a dot, then a crown.'**
  String get tutKings1;

  /// No description provided for @tutKings2.
  ///
  /// In en, this message translates to:
  /// **'Crowns never touch, not even at the corners. Tap once to put a dot (your \"no crown here\" note) on each cell around this crown.'**
  String get tutKings2;

  /// No description provided for @tutKings2How.
  ///
  /// In en, this message translates to:
  /// **'Tap each highlighted cell once: they all touch the crown, so each gets a dot.'**
  String get tutKings2How;

  /// No description provided for @tutKings3.
  ///
  /// In en, this message translates to:
  /// **'The crowns\' rows and the touching rule leave just one cell of the highlighted region without a dot. Place its crown.'**
  String get tutKings3;

  /// No description provided for @tutKings3How.
  ///
  /// In en, this message translates to:
  /// **'Every other cell of the highlighted region touches a crown or shares a row with one, so the region\'s crown goes in the one cell left. Tap it until the crown shows.'**
  String get tutKings3How;

  /// No description provided for @tutKings4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Dot the cells you can rule out, and look for rows, columns or regions with a single free cell.'**
  String get tutKings4;

  /// No description provided for @tutKingsS1.
  ///
  /// In en, this message translates to:
  /// **'Look for a region that fits in one row or column. The highlighted region lies entirely in the bottom row, so that row\'s crown is in it: dot the other cells of the bottom row, then carry on.'**
  String get tutKingsS1;

  /// No description provided for @tutKingsS2.
  ///
  /// In en, this message translates to:
  /// **'Another trick: if a crown in a cell would rule out every cell of another region (by its row, its column or by touching), that cell can\'t hold a crown. Dot it. The same works for two regions squeezed into two rows.'**
  String get tutKingsS2;

  /// No description provided for @tutHues1.
  ///
  /// In en, this message translates to:
  /// **'Paint every blank cell. A number counts the blank cells around it (diagonals too) that end up in its own color. The blue 3 has exactly three blank neighbours, so all of them are blue. Pick a color in the palette and tap cells to paint them.'**
  String get tutHues1;

  /// No description provided for @tutHues2.
  ///
  /// In en, this message translates to:
  /// **'Numbers count down as you paint: they show how many matching cells are still missing. A 0 means no blank neighbour takes its color, and numbered cells never count. Start with the blue 3, then see what the pink 2 still needs.'**
  String get tutHues2;

  /// No description provided for @tutHues3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with numbers that need all of their blank neighbours, or none of them.'**
  String get tutHues3;

  /// No description provided for @tutHuesS1.
  ///
  /// In en, this message translates to:
  /// **'Rule out colors. Each highlighted cell touches the blue 0, so it can\'t be blue, and the pink 0, so it can\'t be pink. Only yellow is left.'**
  String get tutHuesS1;

  /// No description provided for @tutHuesS2.
  ///
  /// In en, this message translates to:
  /// **'A harder board. Compare numbers that share blank neighbors: what one still needs may already be used up by the other. When stuck, try a color in a cell and see whether some number breaks.'**
  String get tutHuesS2;

  /// No description provided for @tutMosaic1.
  ///
  /// In en, this message translates to:
  /// **'The patch in the top-left corner is yours. Pick a color below: your patch takes it and swallows every touching cell of that color. Turn the whole board one color.'**
  String get tutMosaic1;

  /// No description provided for @tutMosaic2.
  ///
  /// In en, this message translates to:
  /// **'Mind the move limit: pick the color that grows your patch the most. Tapping a cell on the board also picks its color.'**
  String get tutMosaic2;

  /// No description provided for @tutMosaic3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board, with a few moves to spare.'**
  String get tutMosaic3;

  /// No description provided for @tutMosaicS1.
  ///
  /// In en, this message translates to:
  /// **'Plan ahead. Reach the middle of the board early, since your patch then touches more colors, and whenever you can, pick a color that wipes that color off the board.'**
  String get tutMosaicS1;

  /// No description provided for @tutBlend1.
  ///
  /// In en, this message translates to:
  /// **'The board is made of patches: touching cells of one color. Pick a color below, then tap a patch to repaint it. It merges with the touching patches of that color. Repaint the middle patch.'**
  String get tutBlend1;

  /// No description provided for @tutBlend2.
  ///
  /// In en, this message translates to:
  /// **'One move can merge many patches. The middle patch touches four others: paint it to join them, then finish. You have only 2 moves.'**
  String get tutBlend2;

  /// No description provided for @tutBlend3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. The chosen color stays selected, so you can paint several patches in a row.'**
  String get tutBlend3;

  /// No description provided for @tutBlendS1.
  ///
  /// In en, this message translates to:
  /// **'Pick one patch in the middle and keep repainting it: each move then swallows every touching patch of the new color. Choose the color that most of its neighbors share.'**
  String get tutBlendS1;

  /// No description provided for @tutPop1.
  ///
  /// In en, this message translates to:
  /// **'Tap a group of two or more touching bubbles of one color to select it, then tap it again to pop it. Clear the board.'**
  String get tutPop1;

  /// No description provided for @tutPop2.
  ///
  /// In en, this message translates to:
  /// **'Bubbles above fall into the gaps, so new groups can form. Order matters: pop the highlighted group first.'**
  String get tutPop2;

  /// No description provided for @tutPop3.
  ///
  /// In en, this message translates to:
  /// **'When a column empties, the columns to its left slide right to close the gap. Pop the middle to bring the sides together.'**
  String get tutPop3;

  /// No description provided for @tutPop4.
  ///
  /// In en, this message translates to:
  /// **'A group of n bubbles scores n × (n − 1): 2 bubbles score 2, 5 score 20. Save up for a big group to reach 20 points.'**
  String get tutPop4;

  /// No description provided for @tutPop5.
  ///
  /// In en, this message translates to:
  /// **'Other modes: in Shifter every row also slides right to close its gaps, in Continuous new columns roll in from the left, and Mega does both. Goals: clear the board, reach a target score, or play freely for your best. The game ends when no group of 2 is left.'**
  String get tutPop5;

  /// No description provided for @tutPopS1.
  ///
  /// In en, this message translates to:
  /// **'Clearing a board takes planning. Before popping, ask what falls into the gap: pop groups that bring bubbles of one color together, and never leave a single bubble of a color on its own.'**
  String get tutPopS1;

  /// No description provided for @tutPopS2.
  ///
  /// In en, this message translates to:
  /// **'Chasing points: a group of n scores n × (n − 1), so one group of 8 (56) beats four groups of 2 (8). Pop the other colors first to merge a color into one big group.'**
  String get tutPopS2;

  /// No description provided for @tutMerge1.
  ///
  /// In en, this message translates to:
  /// **'Swipe (or press an arrow key) to slide every tile as far as it goes. Two equal tiles that meet merge into their sum. Make a 4.'**
  String get tutMerge1;

  /// No description provided for @tutMerge2.
  ///
  /// In en, this message translates to:
  /// **'A tile merges only once per move: 4, 4, 8 slides into 8, 8, not 16. After every move a new 2 (sometimes a 4) appears. Build a 16.'**
  String get tutMerge2;

  /// No description provided for @tutMerge3.
  ///
  /// In en, this message translates to:
  /// **'Keep your biggest tile in a corner and feed it step by step. Build a 32.'**
  String get tutMerge3;

  /// No description provided for @tutMergeS1.
  ///
  /// In en, this message translates to:
  /// **'Build a chain: keep your tiles in order along one row with the biggest in the corner, like 64, 32, 16, 8. Then one new 8 at the end rolls all the way up. Make 128.'**
  String get tutMergeS1;

  /// No description provided for @tutSnake1.
  ///
  /// In en, this message translates to:
  /// **'The snake moves on its own: swipe (or press an arrow key) to turn it. It can\'t turn right back. Lead it to the apple.'**
  String get tutSnake1;

  /// No description provided for @tutSnake2.
  ///
  /// In en, this message translates to:
  /// **'Every apple makes the snake one cell longer. Don\'t run into a wall or into your own body. Eat 3 apples.'**
  String get tutSnake2;

  /// No description provided for @tutSnake3.
  ///
  /// In en, this message translates to:
  /// **'A real board: eat 5 apples. Tap the board to pause, and swipe to go on.'**
  String get tutSnake3;

  /// No description provided for @tutSnakeS1.
  ///
  /// In en, this message translates to:
  /// **'A long snake needs room. Before you grab an apple, make sure you can get out again: the cells your tail leaves are always free, so following your tail is the safe way. Eat 3 apples.'**
  String get tutSnakeS1;

  /// No description provided for @tutJunction1.
  ///
  /// In en, this message translates to:
  /// **'Trains come out of the tunnel and run on their own. Tap the switch to flip it: the lever points where the next train goes. Send each train to the station with its symbol. Tap the board to start.'**
  String get tutJunction1;

  /// No description provided for @tutJunction2.
  ///
  /// In en, this message translates to:
  /// **'A train takes the branch a switch is set to as it passes, so set each switch before the train gets there, and flip it back for the next one if needed. Tap the board away from the switches to pause.'**
  String get tutJunction2;

  /// No description provided for @tutJunction3.
  ///
  /// In en, this message translates to:
  /// **'A real board: get 6 trains to their stations. Watch the trains coming out of the tunnel and set the switches ahead of them.'**
  String get tutJunction3;

  /// No description provided for @tutTurnabout1.
  ///
  /// In en, this message translates to:
  /// **'Swipe (or press an arrow key) to move your runner, the round piece, one cell. Keep the swipe going to move on. Walls block the way. Reach the star.'**
  String get tutTurnabout1;

  /// No description provided for @tutTurnabout2.
  ///
  /// In en, this message translates to:
  /// **'Every few seconds the whole maze turns, and a round arrow warns you just before. Your swipes stay on screen: up is always up, so the way to the star may now lie in another direction. Reach the star.'**
  String get tutTurnabout2;

  /// No description provided for @tutTurnabout3.
  ///
  /// In en, this message translates to:
  /// **'A race: the rival, the diamond, runs to the star the shortest way. Get there first! The round starts with your first move; tap the board to pause.'**
  String get tutTurnabout3;

  /// No description provided for @tutPipes1.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile to turn it clockwise (a long press or right-click turns it back). Connect every pipe to the source, the ringed tile. Water shows what\'s already connected.'**
  String get tutPipes1;

  /// No description provided for @tutPipes2.
  ///
  /// In en, this message translates to:
  /// **'No pipe end may stay open, so no pipe can point off the board. Tiles with a dot in the corner are fixed and already right. Start at the edges and corners, where tiles have the fewest ways to turn.'**
  String get tutPipes2;

  /// No description provided for @tutPipes3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. The network may not form loops.'**
  String get tutPipes3;

  /// No description provided for @tutPipesS1.
  ///
  /// In en, this message translates to:
  /// **'Work inward from the rim. A straight on the edge must run along it, a corner holds only an elbow pointing inward, and a T on the edge turns its flat side to the edge. Every tile you settle limits its neighbors.'**
  String get tutPipesS1;

  /// No description provided for @tutPipesS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. The network may not form a loop: if turning a tile would close one, it must point elsewhere. And two dead ends never face each other, or they\'d form a pair cut off from the rest.'**
  String get tutPipesS2;

  /// No description provided for @tutChannel1.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile to turn it clockwise (a long press or right-click turns it back). Lead the water from the source, the ringed tile, to the drain, the tile with the square.'**
  String get tutChannel1;

  /// No description provided for @tutChannel2.
  ///
  /// In en, this message translates to:
  /// **'Only the pipe from the source to the drain counts: other tiles may point anywhere, and ends may stay open. Water leaves a tile by all its other ends, so a T carries it on even if its third end leads nowhere.'**
  String get tutChannel2;

  /// No description provided for @tutChannel3.
  ///
  /// In en, this message translates to:
  /// **'A crossing is a bridge: water goes straight across it and never turns there, so the pipe can pass it twice, once along and once across.'**
  String get tutChannel3;

  /// No description provided for @tutChannel4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Many tiles are there only to lead you astray.'**
  String get tutChannel4;

  /// No description provided for @tutChannelS1.
  ///
  /// In en, this message translates to:
  /// **'Work from both ends. The drain is fixed too, so follow the pipe back from it as well: a straight must go on, a bend must turn, and the edge cuts off ways. Join the two stretches where they can meet.'**
  String get tutChannelS1;

  /// No description provided for @tutChannelS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board, with bridges. When a way runs into a dead end, off the board or into tiles that can\'t take the water, go back to the last tile where you had a choice and try another way.'**
  String get tutChannelS2;

  /// No description provided for @tutShikaku1.
  ///
  /// In en, this message translates to:
  /// **'Split the grid into rectangles. Each holds exactly one number, equal to its area in cells. Drag from one corner to the opposite one to draw a rectangle.'**
  String get tutShikaku1;

  /// No description provided for @tutShikaku2.
  ///
  /// In en, this message translates to:
  /// **'A 1 is a rectangle on its own: just tap it. Tap a drawn rectangle to remove it. Here the 6 fits only one way.'**
  String get tutShikaku2;

  /// No description provided for @tutShikaku3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Big numbers near the edges usually have the fewest ways to fit.'**
  String get tutShikaku3;

  /// No description provided for @tutShikakuS1.
  ///
  /// In en, this message translates to:
  /// **'Ask which numbers can reach a cell. The bottom-left corner is too far for the 4 and the 6 to cover with a rectangle of their size, so it belongs to the 2.'**
  String get tutShikakuS1;

  /// No description provided for @tutShikakuS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. List the few rectangles a big number could use: cells that all of them cover belong to it, and a cell only one number can reach belongs to that number.'**
  String get tutShikakuS2;

  /// No description provided for @tutTrail1.
  ///
  /// In en, this message translates to:
  /// **'Drag from 1 to draw one path through every cell, moving up, down, left or right. It ends on the last number.'**
  String get tutTrail1;

  /// No description provided for @tutTrail2.
  ///
  /// In en, this message translates to:
  /// **'The path must pass the numbers in order: 1 → 2 → 3 → 4. Drag back over your path to undo steps, or tap a cell of it to cut it there.'**
  String get tutTrail2;

  /// No description provided for @tutTrail3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Cells in corners have only two ways in and out, so the path must use both.'**
  String get tutTrail3;

  /// No description provided for @tutTrailS1.
  ///
  /// In en, this message translates to:
  /// **'Cells with only two free neighbors must be passed straight through: the path comes in one side and leaves by the other. Watch for cells your own path has just boxed in.'**
  String get tutTrailS1;

  /// No description provided for @tutTrailS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. Never cut the free cells into two parts: the path can\'t come back for the other part. And a cell with only one free neighbor is a dead end, allowed only for the last number.'**
  String get tutTrailS2;

  /// No description provided for @tutLabyrinth1.
  ///
  /// In en, this message translates to:
  /// **'Drag from the start in the top-left corner and walk to the flag in the bottom-right corner. Walls block the way.'**
  String get tutLabyrinth1;

  /// No description provided for @tutLabyrinth2.
  ///
  /// In en, this message translates to:
  /// **'A bigger maze. Hit a dead end? Drag back along your path, or tap any cell of it to return there. A quick drag follows straight corridors.'**
  String get tutLabyrinth2;

  /// No description provided for @tutLabyrinthS1.
  ///
  /// In en, this message translates to:
  /// **'Lost? Keep one hand on a wall: always take the rightmost opening. In a maze like this it always leads out, though not by the shortest way.'**
  String get tutLabyrinthS1;

  /// No description provided for @tutLabyrinthS2.
  ///
  /// In en, this message translates to:
  /// **'Or work backwards: trace the way from the flag toward the start, and look for where the two routes meet. Dead ends near the flag are ruled out fast that way.'**
  String get tutLabyrinthS2;

  /// No description provided for @tutAtoms1.
  ///
  /// In en, this message translates to:
  /// **'Connect the atoms with bonds. Each atom needs as many bonds as its number, and two atoms can share one or two. Drag from an atom toward a neighbour to add a bond (1 → 2 → none).'**
  String get tutAtoms1;

  /// No description provided for @tutAtoms2.
  ///
  /// In en, this message translates to:
  /// **'All atoms must join into one molecule, and bonds can\'t cross. Bonding the top-left 1 downwards would leave two separate pairs, so where does its bond go?'**
  String get tutAtoms2;

  /// No description provided for @tutAtoms3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with atoms that have only one way to get their bonds.'**
  String get tutAtoms3;

  /// No description provided for @tutAtomsS1.
  ///
  /// In en, this message translates to:
  /// **'Compare an atom\'s number with its neighbors. The 4 in the corner has just two neighbors, and a pair can share at most two bonds, so both bonds are double. Likewise a 3 with two neighbors gets at least one bond to each.'**
  String get tutAtomsS1;

  /// No description provided for @tutAtomsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. Keep the molecule in one piece: two 1s never bond to each other, and two 2s never share a double bond, unless they\'re the only atoms. When stuck, try a bond and see if part of the board gets cut off.'**
  String get tutAtomsS2;

  /// No description provided for @tutLits1.
  ///
  /// In en, this message translates to:
  /// **'Shade exactly 4 cells in every outlined region, forming an L, I, T or S. The top region has exactly 4 cells, so shade them all. Tap a cell to shade it.'**
  String get tutLits1;

  /// No description provided for @tutLits2.
  ///
  /// In en, this message translates to:
  /// **'No 2×2 block may be fully shaded, and two identical shapes may not touch across a border. Just one cell completes the left region. Which one?'**
  String get tutLits2;

  /// No description provided for @tutLits3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. All shaded cells must form one connected area. Tap twice for a dot, your note that a cell stays empty.'**
  String get tutLits3;

  /// No description provided for @tutLitsS1.
  ///
  /// In en, this message translates to:
  /// **'List the shapes each region can still hold. Cells that every possible shape covers are shaded, and cells that none covers stay empty. Small regions and regions squeezed by the 2×2 rule have the fewest options.'**
  String get tutLitsS1;

  /// No description provided for @tutLitsS2.
  ///
  /// In en, this message translates to:
  /// **'A harder board. When stuck, try one shape in a region: if it makes a 2×2 block, cuts the shaded area in two or puts two equal shapes side by side, it\'s wrong.'**
  String get tutLitsS2;

  /// No description provided for @tutCamp1.
  ///
  /// In en, this message translates to:
  /// **'Pitch one tent next to every tree: up, down, left or right, never diagonal. The numbers outside tell how many tents each row and column holds. Tap a cell twice: grass, then a tent.'**
  String get tutCamp1;

  /// No description provided for @tutCamp2.
  ///
  /// In en, this message translates to:
  /// **'Tents never touch each other, not even diagonally. One tent is pitched already. Where can the other tree\'s tent go?'**
  String get tutCamp2;

  /// No description provided for @tutCamp3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. A 0 means the whole row or column is grass, and every tree gets its own tent.'**
  String get tutCamp3;

  /// No description provided for @tutCampS1.
  ///
  /// In en, this message translates to:
  /// **'Count the gaps. The top row needs 2 tents, and only its three highlighted cells can hold one. Two tents in three cells that may not touch must take both ends.'**
  String get tutCampS1;

  /// No description provided for @tutCampS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board, and some counts are hidden. When stuck, try a tent on a spot: if some tree is left with no place for its own tent, that spot is grass.'**
  String get tutCampS2;

  /// No description provided for @tutIslands1.
  ///
  /// In en, this message translates to:
  /// **'Shade the sea so that the unshaded cells form islands. Each number is an island of exactly that many cells. Here the 1 is an island by itself: tap every other cell to make it sea.'**
  String get tutIslands1;

  /// No description provided for @tutIslands2.
  ///
  /// In en, this message translates to:
  /// **'Islands never touch each other. A cell between two numbers must be sea, or it would join them into one island.'**
  String get tutIslands2;

  /// No description provided for @tutIslands2How.
  ///
  /// In en, this message translates to:
  /// **'The highlighted cell touches two numbers. As land it would join their islands into one, so it is sea: mark it as sea.'**
  String get tutIslands2How;

  /// No description provided for @tutIslands3.
  ///
  /// In en, this message translates to:
  /// **'The sea must stay connected and may never form a 2×2 pool. Grow the 3 so that neither happens. Tap twice for a dot, your note for land.'**
  String get tutIslands3;

  /// No description provided for @tutIslands4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Every island holds exactly one number.'**
  String get tutIslands4;

  /// No description provided for @tutIslandsS1.
  ///
  /// In en, this message translates to:
  /// **'Find cells no island can reach. The 3 grows at most two steps from its number, the 2 one step and the 1 none. The highlighted cells are out of every island\'s reach, so they\'re sea.'**
  String get tutIslandsS1;

  /// No description provided for @tutIslandsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. Keep the sea in mind: it must stay connected, so a sea cell with one way out continues that way, and it may not form a 2×2 pool. When stuck, try a cell as land and see whether something breaks.'**
  String get tutIslandsS2;

  /// No description provided for @tutLamps1.
  ///
  /// In en, this message translates to:
  /// **'Put lamps in the empty cells: tap twice (a dot, then a lamp). The dark cells are walls. A lamp lights its own row and column up to the walls. Light up every empty cell.'**
  String get tutLamps1;

  /// No description provided for @tutLamps2.
  ///
  /// In en, this message translates to:
  /// **'A number on a wall tells how many lamps touch it (up, down, left or right). This 3 needs a lamp on each of its free sides.'**
  String get tutLamps2;

  /// No description provided for @tutLamps3.
  ///
  /// In en, this message translates to:
  /// **'Lamps may never shine on each other, and a 0 means no lamp right next to it. Where does the second lamp go?'**
  String get tutLamps3;

  /// No description provided for @tutLamps4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Dots help you mark cells that can\'t hold a lamp.'**
  String get tutLamps4;

  /// No description provided for @tutLampsS1.
  ///
  /// In en, this message translates to:
  /// **'Some cells have just one way to get light. The top-left corner can only be lit from itself or its two neighbors, and the 0 rules the neighbors out: the lamp goes in the corner. Then look at the 1.'**
  String get tutLampsS1;

  /// No description provided for @tutLampsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, try a lamp on a cell and follow what it forces: if some cell can no longer be lit, or a number can\'t be met, that cell gets a dot.'**
  String get tutLampsS2;

  /// No description provided for @tutFence1.
  ///
  /// In en, this message translates to:
  /// **'Draw one closed loop along the dotted lines. A number tells how many sides of its cell the loop uses. Tap between two dots to draw a line, or drag from dot to dot.'**
  String get tutFence1;

  /// No description provided for @tutFence2.
  ///
  /// In en, this message translates to:
  /// **'A 0 has no line around it. Tap a line again to turn it into a cross, your note that no line goes there. Cells without a number can have any count.'**
  String get tutFence2;

  /// No description provided for @tutFence3.
  ///
  /// In en, this message translates to:
  /// **'The loop never branches or crosses itself: every dot has either no line or two. Numbers next to the board\'s edge are a good place to start.'**
  String get tutFence3;

  /// No description provided for @tutFence4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with the 0s and 3s.'**
  String get tutFence4;

  /// No description provided for @tutFenceS1.
  ///
  /// In en, this message translates to:
  /// **'Learn a few patterns. Two 3s side by side always have a line between them and a line on each far side: any other way leaves one of them short. The 0 above helps too.'**
  String get tutFenceS1;

  /// No description provided for @tutFenceS2.
  ///
  /// In en, this message translates to:
  /// **'Corners are strong. A 1 in a corner never uses its two outer sides: the loop would have to turn right there and use both. A 3 in a corner always uses both.'**
  String get tutFenceS2;

  /// No description provided for @tutFenceS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, try a line on one edge and follow it: if it leads to a dead end, a number it can\'t satisfy, or a small loop that leaves others out, that edge gets a cross.'**
  String get tutFenceS3;

  /// No description provided for @tutPearls1.
  ///
  /// In en, this message translates to:
  /// **'Drag through the cells to draw one closed loop. At a black pearl the loop turns, then runs straight through the next cell on both sides.'**
  String get tutPearls1;

  /// No description provided for @tutPearls2.
  ///
  /// In en, this message translates to:
  /// **'At a white pearl the loop goes straight through, and it turns in the cell just before or after it (or both).'**
  String get tutPearls2;

  /// No description provided for @tutPearls3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. The loop doesn\'t have to visit every cell, and it never crosses or touches itself.'**
  String get tutPearls3;

  /// No description provided for @tutPearlsS1.
  ///
  /// In en, this message translates to:
  /// **'A black pearl can\'t turn toward an edge that\'s too close: the loop needs two straight cells on each side. Both black pearls here are too close to two edges, so their directions are fixed.'**
  String get tutPearlsS1;

  /// No description provided for @tutPearlsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. Three white pearls in a row can\'t all lie on one straight stretch (the middle one needs a turn next to it), so the loop crosses them. When stuck, try a line and see if some pearl breaks.'**
  String get tutPearlsS2;

  /// No description provided for @tutRails1.
  ///
  /// In en, this message translates to:
  /// **'Drag through the cells to lay one track from the entry on the left to the exit at the bottom. The numbers above and to the right count the track cells in each column and row.'**
  String get tutRails1;

  /// No description provided for @tutRails2.
  ///
  /// In en, this message translates to:
  /// **'Pieces already on the board are fixed: the track runs through them exactly as shown. A 0 means no track in that row or column at all.'**
  String get tutRails2;

  /// No description provided for @tutRails3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. The track never branches or crosses itself, and it doesn\'t have to visit every cell.'**
  String get tutRails3;

  /// No description provided for @tutRailsS1.
  ///
  /// In en, this message translates to:
  /// **'Start with lines whose count leaves no choice. The second row needs 4 track cells and has only 4, and so does the right column. Then join the ends.'**
  String get tutRailsS1;

  /// No description provided for @tutRailsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. A count that\'s already used up blocks the rest of its line, and a track cell always needs exactly two track neighbors. When stuck, try a piece and check that the counts still fit.'**
  String get tutRailsS2;

  /// No description provided for @tutBlocks1.
  ///
  /// In en, this message translates to:
  /// **'Every region of k cells holds the numbers 1 to k once each. Each highlighted cell is the last gap in its region: pick the missing number in the palette, then tap the cell.'**
  String get tutBlocks1;

  /// No description provided for @tutBlocks2.
  ///
  /// In en, this message translates to:
  /// **'Equal numbers never touch, not even at the corners. The top-left region needs a 1 and a 2, and one of its cells already touches a 2. Fill the bottom row the same way.'**
  String get tutBlocks2;

  /// No description provided for @tutBlocks3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with small regions and with cells whose neighbours rule out most numbers. Pencil notes help.'**
  String get tutBlocks3;

  /// No description provided for @tutBlocksS1.
  ///
  /// In en, this message translates to:
  /// **'Pointing: note where each region can still put a number. When all those cells touch the same outside cell, that cell can\'t hold the number, since it would touch it. Pencil notes help you see it.'**
  String get tutBlocksS1;

  /// No description provided for @tutBlocksS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When nothing else works, pick a cell with just two possible numbers and try one: if it soon leaves a region with no place for a number, the other one is right.'**
  String get tutBlocksS2;

  /// No description provided for @tutPairs1.
  ///
  /// In en, this message translates to:
  /// **'Shade exactly two cells in every region, so that each shaded cell touches exactly one other: the shading comes in pairs. The highlighted region has just two cells, so shade both.'**
  String get tutPairs1;

  /// No description provided for @tutPairs2.
  ///
  /// In en, this message translates to:
  /// **'Pairs never touch each other side by side. The top pair is finished, so the highlighted cells next to it stay unshaded: put a dot there (tap twice), then finish the board.'**
  String get tutPairs2;

  /// No description provided for @tutPairs3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Small regions and cells boxed in by dots are good places to start.'**
  String get tutPairs3;

  /// No description provided for @tutPairsS1.
  ///
  /// In en, this message translates to:
  /// **'Try every way to finish a small region: a cell shaded in all of them is shaded, and a cell shaded in none gets a dot. An L of three cells, for example, always shades its corner.'**
  String get tutPairsS1;

  /// No description provided for @tutPairsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a cell and follow the rules: if some region can no longer get its two cells, or two pairs would touch, that cell stays unshaded.'**
  String get tutPairsS2;

  /// No description provided for @tutPlots1.
  ///
  /// In en, this message translates to:
  /// **'Fill every cell with a number. Equal numbers that touch side by side form a plot with exactly that many cells. The highlighted 3 needs two more cells for its plot.'**
  String get tutPlots1;

  /// No description provided for @tutPlots2.
  ///
  /// In en, this message translates to:
  /// **'Two plots of the same size can\'t touch: they would join into one plot that is too big. The highlighted cell touches two plots of 2, so it can\'t be a 2.'**
  String get tutPlots2;

  /// No description provided for @tutPlots3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Some plots show no number at all: work out their size from the room that\'s left.'**
  String get tutPlots3;

  /// No description provided for @tutPlotsS1.
  ///
  /// In en, this message translates to:
  /// **'Look for pockets. The two highlighted cells are fenced in by finished plots, so they can only join each other. Two 1s may not touch, so together they are a plot of 2.'**
  String get tutPlotsS1;

  /// No description provided for @tutPlotsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When nothing is certain, pick a cell with only two or three possible numbers and test each one: a number that leaves some plot unable to reach its size is out.'**
  String get tutPlotsS2;

  /// No description provided for @tutLinks1.
  ///
  /// In en, this message translates to:
  /// **'Drag from a dot to its twin to join them. Paths go through neighbouring cells, never diagonally.'**
  String get tutLinks1;

  /// No description provided for @tutLinks2.
  ///
  /// In en, this message translates to:
  /// **'Paths never cross, and together they fill every cell, so some have to take the long way round.'**
  String get tutLinks2;

  /// No description provided for @tutLinks3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Corners and edges leave the fewest ways to go, so start there.'**
  String get tutLinks3;

  /// No description provided for @tutLinksS1.
  ///
  /// In en, this message translates to:
  /// **'Fill the tight spots first. An empty corner has only two neighbors, so the path through it uses both. The same goes for any cell squeezed down to two free neighbors.'**
  String get tutLinksS1;

  /// No description provided for @tutLinksS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. In a puzzle with one answer, a path never folds back beside itself (it could take a shortcut), so no 2×2 square belongs to a single path. And never leave an empty cell that no path can still reach.'**
  String get tutLinksS2;

  /// No description provided for @tutArrows1.
  ///
  /// In en, this message translates to:
  /// **'Draw one loop through the centers of all the empty cells: drag from cell to cell. The clue cell in the middle is never on the loop. Its 0 says no cell above it is shaded, so here nothing is.'**
  String get tutArrows1;

  /// No description provided for @tutArrows2.
  ///
  /// In en, this message translates to:
  /// **'Now two cells must be shaded. Each clue counts the shaded cells in its arrow\'s direction: find them and tap their centers to shade them. Shaded cells never touch side by side. Then draw the loop through all the other cells.'**
  String get tutArrows2;

  /// No description provided for @tutArrows3.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Cells next to a shaded cell are always on the loop, and a loop cell needs two ways out.'**
  String get tutArrows3;

  /// No description provided for @tutArrowsS1.
  ///
  /// In en, this message translates to:
  /// **'Look for tight clues. The 2 in the middle row has just three cells to its right, and its two shaded cells may not touch, so they take the first and the last. The 2 in the top row is even easier: it has only two free cells.'**
  String get tutArrowsS1;

  /// No description provided for @tutArrowsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. Every cell that isn\'t shaded or a clue is on the loop, so a cell with only two free neighbors has its path fixed. When stuck, try shading a cell and see if a loop cell is left with fewer than two ways out.'**
  String get tutArrowsS2;

  /// No description provided for @tutMines1.
  ///
  /// In en, this message translates to:
  /// **'A number counts the mines in the 8 cells around it. Each 1 here touches just one closed cell, so that cell is a mine. Flag it: long-press or right-click it, or switch to Flag below and tap it.'**
  String get tutMines1;

  /// No description provided for @tutMines1How.
  ///
  /// In en, this message translates to:
  /// **'The highlighted cell is the only closed cell next to the 1s, so it is the mine. Long-press or right-click it to put a flag on it.'**
  String get tutMines1How;

  /// No description provided for @tutMines2.
  ///
  /// In en, this message translates to:
  /// **'This 1 already has its mine flagged, so every other cell around it is safe. Dig them, or tap the 1 itself to dig them all at once.'**
  String get tutMines2;

  /// No description provided for @tutMines3.
  ///
  /// In en, this message translates to:
  /// **'A cell with no mines around it opens its neighbours for you. Dig the highlighted corner.'**
  String get tutMines3;

  /// No description provided for @tutMines4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. You never need to guess. If you dig a mine by mistake, it just gets flagged and the game goes on.'**
  String get tutMines4;

  /// No description provided for @tutMinesS1.
  ///
  /// In en, this message translates to:
  /// **'Compare neighboring numbers. The 2 sees three closed cells, the 1 on its left sees only the first two, so the third one is a mine. The same works from the right. Then the middle cell is safe.'**
  String get tutMinesS1;

  /// No description provided for @tutMinesS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. Keep comparing numbers that share closed cells. Near the end, count what\'s left: the mine counter can settle the last closed cells.'**
  String get tutMinesS2;

  /// No description provided for @explain.
  ///
  /// In en, this message translates to:
  /// **'Explain'**
  String get explain;

  /// No description provided for @explainTooltip.
  ///
  /// In en, this message translates to:
  /// **'Explain the next step'**
  String get explainTooltip;

  /// No description provided for @explainClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get explainClose;

  /// No description provided for @explainApply.
  ///
  /// In en, this message translates to:
  /// **'Do it'**
  String get explainApply;

  /// No description provided for @explainWhy.
  ///
  /// In en, this message translates to:
  /// **'Why?'**
  String get explainWhy;

  /// No description provided for @explainNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to explain.'**
  String get explainNone;

  /// No description provided for @exWrong.
  ///
  /// In en, this message translates to:
  /// **'{cell} doesn\'t match the solution. Clear it first.'**
  String exWrong(Object cell);

  /// No description provided for @exFallback.
  ///
  /// In en, this message translates to:
  /// **'No logical step found here, so {cell} is filled in from the solution.'**
  String exFallback(Object cell);

  /// No description provided for @exSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were {value}.'**
  String exSuppose(Object cell, Object value);

  /// No description provided for @exRefutedBinary.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: {other} there leads to a contradiction.'**
  String exRefutedBinary(Object cell, Object value, Object other);

  /// No description provided for @exRefuted.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: it leads to a contradiction.'**
  String exRefuted(Object cell, Object value);

  /// No description provided for @exMamboPair.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: otherwise {a}, {b} and {cell} would be three {other} in a row.'**
  String exMamboPair(Object cell, Object value, Object a, Object b, Object other);

  /// No description provided for @exMamboGap.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it sits between {a} and {b}, which are both {other}.'**
  String exMamboGap(Object cell, Object value, Object a, Object b, Object other);

  /// No description provided for @exMamboHalfRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: row {row} already has all its {count} {other}.'**
  String exMamboHalfRow(Object cell, Object value, Object row, Object count, Object other);

  /// No description provided for @exMamboHalfCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: column {col} already has all its {count} {other}.'**
  String exMamboHalfCol(Object cell, Object value, Object col, Object count, Object other);

  /// No description provided for @exMamboSame.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: the = sign links it to {a}, which is {value}.'**
  String exMamboSame(Object cell, Object value, Object a);

  /// No description provided for @exMamboDiff.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: the × sign links it to {a}, which is {other}.'**
  String exMamboDiff(Object cell, Object value, Object a, Object other);

  /// No description provided for @exMamboFailThree.
  ///
  /// In en, this message translates to:
  /// **'But then {a}, {b} and {c} are three {value} in a row.'**
  String exMamboFailThree(Object a, Object b, Object c, Object value);

  /// No description provided for @exMamboFailHalfRow.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} has more than {count} {value}.'**
  String exMamboFailHalfRow(Object row, Object count, Object value);

  /// No description provided for @exMamboFailHalfCol.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} has more than {count} {value}.'**
  String exMamboFailHalfCol(Object col, Object count, Object value);

  /// No description provided for @exMamboFailSame.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} differ, despite the = sign between them.'**
  String exMamboFailSame(Object a, Object b);

  /// No description provided for @exMamboFailDiff.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} match, despite the × sign between them.'**
  String exMamboFailDiff(Object a, Object b);

  /// No description provided for @exSudokuNaked.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every other digit is already in its row, column or box.'**
  String exSudokuNaked(Object cell, Object value);

  /// No description provided for @exSudokuHiddenRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in row {row}.'**
  String exSudokuHiddenRow(Object cell, Object value, Object row);

  /// No description provided for @exSudokuHiddenCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in column {col}.'**
  String exSudokuHiddenCol(Object cell, Object value, Object col);

  /// No description provided for @exSudokuHiddenBox.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in box {box}.'**
  String exSudokuHiddenBox(Object cell, Object value, Object box);

  /// No description provided for @exSudokuPointingRow.
  ///
  /// In en, this message translates to:
  /// **'In box {box}, {value} can only go in row {row}, so it\'s ruled out in the rest of row {row}.'**
  String exSudokuPointingRow(Object box, Object value, Object row);

  /// No description provided for @exSudokuPointingCol.
  ///
  /// In en, this message translates to:
  /// **'In box {box}, {value} can only go in column {col}, so it\'s ruled out in the rest of column {col}.'**
  String exSudokuPointingCol(Object box, Object value, Object col);

  /// No description provided for @exSudokuClaimingRow.
  ///
  /// In en, this message translates to:
  /// **'In row {row}, {value} can only go in box {box}, so it\'s ruled out in the rest of that box.'**
  String exSudokuClaimingRow(Object row, Object value, Object box);

  /// No description provided for @exSudokuClaimingCol.
  ///
  /// In en, this message translates to:
  /// **'In column {col}, {value} can only go in box {box}, so it\'s ruled out in the rest of that box.'**
  String exSudokuClaimingCol(Object col, Object value, Object box);

  /// No description provided for @exSudokuPair.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} can only hold {v1} and {v2}, so those digits are ruled out in the rest of {kind, select, row{row {unit}} col{column {unit}} other{box {unit}}}.'**
  String exSudokuPair(Object a, Object b, Object v1, Object v2, String kind, Object unit);

  /// No description provided for @exSudokuTriple.
  ///
  /// In en, this message translates to:
  /// **'{cells} can only hold {v1}, {v2} and {v3} between them, so those digits are ruled out in the rest of {kind, select, row{row {unit}} col{column {unit}} other{box {unit}}}.'**
  String exSudokuTriple(Object cells, Object v1, Object v2, Object v3, String kind, Object unit);

  /// No description provided for @exSudokuHiddenPair.
  ///
  /// In en, this message translates to:
  /// **'In {kind, select, row{row {unit}} col{column {unit}} other{box {unit}}}, {v1} and {v2} can only go in {a} and {b}, so those two cells can\'t hold anything else.'**
  String exSudokuHiddenPair(Object a, Object b, Object v1, Object v2, String kind, Object unit);

  /// No description provided for @exSudokuHiddenTriple.
  ///
  /// In en, this message translates to:
  /// **'In {kind, select, row{row {unit}} col{column {unit}} other{box {unit}}}, {v1}, {v2} and {v3} can only go in {cells}, so those cells can\'t hold anything else.'**
  String exSudokuHiddenTriple(Object cells, Object v1, Object v2, Object v3, String kind, Object unit);

  /// No description provided for @exSudokuXWing.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, row{In rows {b1} and {b2}, {value} can only go in columns {c1} and {c2}. Each of those columns gets one of them, so {value} is ruled out in the rest of columns {c1} and {c2}.} other{In columns {b1} and {b2}, {value} can only go in rows {c1} and {c2}. Each of those rows gets one of them, so {value} is ruled out in the rest of rows {c1} and {c2}.}}'**
  String exSudokuXWing(Object value, String kind, Object b1, Object b2, Object c1, Object c2);

  /// No description provided for @exSudokuSwordfish.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, row{In rows {b1}, {b2} and {b3}, {value} can only go in columns {c1}, {c2} and {c3}. Those three rows fill all three columns, so {value} is ruled out in the rest of them.} other{In columns {b1}, {b2} and {b3}, {value} can only go in rows {c1}, {c2} and {c3}. Those three columns fill all three rows, so {value} is ruled out in the rest of them.}}'**
  String exSudokuSwordfish(Object value, String kind, Object b1, Object b2, Object b3, Object c1, Object c2, Object c3);

  /// No description provided for @exSudokuXyWing.
  ///
  /// In en, this message translates to:
  /// **'{pivot} is {x} or {y}. If it\'s {x}, {a} is {z}; if it\'s {y}, {b} is {z}. Either way one of them is {z}, so a cell that sees both can\'t be {z}.'**
  String exSudokuXyWing(Object pivot, Object x, Object y, Object a, Object b, Object z);

  /// No description provided for @exSudokuXyzWing.
  ///
  /// In en, this message translates to:
  /// **'{pivot} is {x}, {y} or {z}, {a} is {x} or {z}, and {b} is {y} or {z}. One of the three is {z} whatever happens, so a cell that sees all three can\'t be {z}.'**
  String exSudokuXyzWing(Object pivot, Object x, Object y, Object a, Object b, Object z);

  /// No description provided for @exSudokuTwoLinks.
  ///
  /// In en, this message translates to:
  /// **'In {kind1, select, row{row {unit1}} col{column {unit1}} other{box {unit1}}}, {value} can only go in {a1} or {a2}; in {kind2, select, row{row {unit2}} col{column {unit2}} other{box {unit2}}}, only in {b1} or {b2}. {a1} and {b1} can\'t both hold {value}, so {a2} or {b2} does, and a cell that sees both can\'t be {value}.'**
  String exSudokuTwoLinks(
    Object value,
    String kind1,
    Object unit1,
    Object a1,
    Object a2,
    String kind2,
    Object unit2,
    Object b1,
    Object b2,
  );

  /// No description provided for @exSudokuEmptyRectangle.
  ///
  /// In en, this message translates to:
  /// **'In box {box}, {value} can only go in row {row} or column {col}. In {kind, select, row{row {unit}} col{column {unit}} other{box {unit}}}, it can only go in {a} or {b}. If {cell} were {value}, {b} couldn\'t be, so {a} would be, and box {box} would have no place left for {value}.'**
  String exSudokuEmptyRectangle(
    Object value,
    Object box,
    Object row,
    Object col,
    String kind,
    Object unit,
    Object a,
    Object b,
    Object cell,
  );

  /// No description provided for @exSudokuFinnedXWing.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, row{In rows {b1} and {b2}, {value} can only go in columns {c1} and {c2}, besides {fins}. If none of those holds it, the rows make an X-Wing; either way, the cells of box {box} in columns {c1} and {c2} can\'t be {value}.} other{In columns {b1} and {b2}, {value} can only go in rows {c1} and {c2}, besides {fins}. If none of those holds it, the columns make an X-Wing; either way, the cells of box {box} in rows {c1} and {c2} can\'t be {value}.}}'**
  String exSudokuFinnedXWing(
    Object value,
    String kind,
    Object b1,
    Object b2,
    Object c1,
    Object c2,
    Object fins,
    Object box,
  );

  /// No description provided for @exSudokuWWing.
  ///
  /// In en, this message translates to:
  /// **'{p} and {q} both hold {x} or {y}. In {kind, select, row{row {unit}} col{column {unit}} other{box {unit}}}, {x} can only go in {a} or {b}, which see {p} and {q}. So {p} and {q} can\'t both be {x}: one of them is {y}, and a cell that sees both can\'t be {y}.'**
  String exSudokuWWing(Object p, Object q, Object x, Object y, String kind, Object unit, Object a, Object b);

  /// No description provided for @exSudokuFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no digit is left for {cell}.'**
  String exSudokuFailEmpty(Object cell);

  /// No description provided for @exSudokuFailNoPlaceRow.
  ///
  /// In en, this message translates to:
  /// **'But then {value} has no place left in row {row}.'**
  String exSudokuFailNoPlaceRow(Object value, Object row);

  /// No description provided for @exSudokuFailNoPlaceCol.
  ///
  /// In en, this message translates to:
  /// **'But then {value} has no place left in column {col}.'**
  String exSudokuFailNoPlaceCol(Object value, Object col);

  /// No description provided for @exSudokuFailNoPlaceBox.
  ///
  /// In en, this message translates to:
  /// **'But then {value} has no place left in box {box}.'**
  String exSudokuFailNoPlaceBox(Object value, Object box);

  /// No description provided for @exSudokuFailClash.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} both hold {value}.'**
  String exSudokuFailClash(Object a, Object b, Object value);

  /// No description provided for @exKingsSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} had a crown.'**
  String exKingsSuppose(Object cell);

  /// No description provided for @exKingsRefuted.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: a crown there leads to a contradiction.'**
  String exKingsRefuted(Object cell);

  /// No description provided for @exKingsSingleRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a crown: it\'s the last free cell in row {row}.'**
  String exKingsSingleRow(Object cell, Object row);

  /// No description provided for @exKingsSingleCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a crown: it\'s the last free cell in column {col}.'**
  String exKingsSingleCol(Object cell, Object col);

  /// No description provided for @exKingsSingleRegion.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a crown: it\'s the last free cell in its region.'**
  String exKingsSingleRegion(Object cell);

  /// No description provided for @exKingsRuledOut.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: it touches the crown in {a} or shares its row, column or region.'**
  String exKingsRuledOut(Object cell, Object a);

  /// No description provided for @exKingsConfineRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: the crown of row {row} must be in the region at {region}, so that region has no other crown.'**
  String exKingsConfineRow(Object cell, Object row, Object region);

  /// No description provided for @exKingsConfineCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: the crown of column {col} must be in the region at {region}, so that region has no other crown.'**
  String exKingsConfineCol(Object cell, Object col, Object region);

  /// No description provided for @exKingsConfineRegionRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: the crown of the region at {region} must be in row {row}, so row {row} has no other crown.'**
  String exKingsConfineRegionRow(Object cell, Object region, Object row);

  /// No description provided for @exKingsConfineRegionCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: the crown of the region at {region} must be in column {col}, so column {col} has no other crown.'**
  String exKingsConfineRegionCol(Object cell, Object region, Object col);

  /// No description provided for @exKingsAttackRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: a crown there would leave no free cell in row {row}.'**
  String exKingsAttackRow(Object cell, Object row);

  /// No description provided for @exKingsAttackCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: a crown there would leave no free cell in column {col}.'**
  String exKingsAttackCol(Object cell, Object col);

  /// No description provided for @exKingsAttackRegion.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: a crown there would leave no free cell in the region at {region}.'**
  String exKingsAttackRegion(Object cell, Object region);

  /// No description provided for @exKingsFailRow.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} has no free cell left for its crown.'**
  String exKingsFailRow(Object row);

  /// No description provided for @exKingsFailCol.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} has no free cell left for its crown.'**
  String exKingsFailCol(Object col);

  /// No description provided for @exKingsFailRegion.
  ///
  /// In en, this message translates to:
  /// **'But then the region at {region} has no free cell left for its crown.'**
  String exKingsFailRegion(Object region);

  /// No description provided for @exKingsFailClash.
  ///
  /// In en, this message translates to:
  /// **'But then the crowns in {a} and {b} clash.'**
  String exKingsFailClash(Object a, Object b);

  /// No description provided for @exHuesFull.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: {clue} already has {count, plural, =1{its one {value} neighbour} other{all {count} of its {value} neighbours}}.'**
  String exHuesFull(Object cell, Object value, Object clue, int count);

  /// No description provided for @exHuesNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: {clue} needs {count, plural, =1{one {value} neighbour} other{{count} {value} neighbours}}, and only that many cells can still be {value}.'**
  String exHuesNeed(Object cell, Object value, Object clue, int count);

  /// No description provided for @exHuesSingle.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every other color is ruled out there.'**
  String exHuesSingle(Object cell, Object value);

  /// No description provided for @exHuesFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no color is left for {cell}.'**
  String exHuesFailEmpty(Object cell);

  /// No description provided for @exHuesFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then {clue} has too many {value} neighbours.'**
  String exHuesFailMany(Object clue, Object value);

  /// No description provided for @exHuesFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then {clue} can\'t get enough {value} neighbours.'**
  String exHuesFailFew(Object clue, Object value);

  /// No description provided for @exBlocksNaked.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every other number is already in its region or in a cell it touches.'**
  String exBlocksNaked(Object cell, Object value);

  /// No description provided for @exBlocksHidden.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in its region.'**
  String exBlocksHidden(Object cell, Object value);

  /// No description provided for @exBlocksPointing.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: it touches every cell where the region at {region} can still put its {value}.'**
  String exBlocksPointing(Object cell, Object value, Object region);

  /// No description provided for @exBlocksPair.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} share {v1} and {v2}, so no other cell of their region can hold them.'**
  String exBlocksPair(Object a, Object b, Object v1, Object v2);

  /// No description provided for @exBlocksFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no number is left for {cell}.'**
  String exBlocksFailEmpty(Object cell);

  /// No description provided for @exBlocksFailNoPlace.
  ///
  /// In en, this message translates to:
  /// **'But then the region at {region} has no place left for {value}.'**
  String exBlocksFailNoPlace(Object region, Object value);

  /// No description provided for @exBlocksAlone.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be 1: its region is just this one cell.'**
  String exBlocksAlone(Object cell);

  /// No description provided for @exPlotsClosed.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: the plot of {value} at {group} is already complete.'**
  String exPlotsClosed(Object cell, Object value, Object group);

  /// No description provided for @exPlotsExit.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: the plot of {value} at {group} still needs cells, and this is its only way out.'**
  String exPlotsExit(Object cell, Object value, Object group);

  /// No description provided for @exPlotsMerge.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: it would join plots of {value} into one that is too big.'**
  String exPlotsMerge(Object cell, Object value);

  /// No description provided for @exPlotsRoom.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: there\'s no room around it for a plot of {value} cells.'**
  String exPlotsRoom(Object cell, Object value);

  /// No description provided for @exPlotsOnly.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every other number is ruled out there.'**
  String exPlotsOnly(Object cell, Object value);

  /// No description provided for @exPlotsFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no number is left for {cell}.'**
  String exPlotsFailEmpty(Object cell);

  /// No description provided for @exPlotsFailBig.
  ///
  /// In en, this message translates to:
  /// **'But then the plot of {value} at {group} has too many cells.'**
  String exPlotsFailBig(Object value, Object group);

  /// No description provided for @exPlotsFailShut.
  ///
  /// In en, this message translates to:
  /// **'But then the plot of {value} at {group} is shut in before it\'s complete.'**
  String exPlotsFailShut(Object value, Object group);

  /// No description provided for @exPlotsFailRoom.
  ///
  /// In en, this message translates to:
  /// **'But then the plot of {value} at {group} has no room to grow.'**
  String exPlotsFailRoom(Object value, Object group);

  /// No description provided for @exPairsSupposeShade.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were shaded.'**
  String exPairsSupposeShade(Object cell);

  /// No description provided for @exPairsSupposeDot.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} weren\'t shaded.'**
  String exPairsSupposeDot(Object cell);

  /// No description provided for @exPairsRefutedShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: leaving it unshaded leads to a contradiction.'**
  String exPairsRefutedShade(Object cell);

  /// No description provided for @exPairsRefutedDot.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: shading it leads to a contradiction.'**
  String exPairsRefutedDot(Object cell);

  /// No description provided for @exPairsRegionDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: the region at {region} already has its two shaded cells.'**
  String exPairsRegionDone(Object cell, Object region);

  /// No description provided for @exPairsRegionNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the region at {region} has just two cells left that can be shaded.'**
  String exPairsRegionNeed(Object cell, Object region);

  /// No description provided for @exPairsPartnered.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: {a} next to it already has its partner, and pairs never touch.'**
  String exPairsPartnered(Object cell, Object a);

  /// No description provided for @exPairsOneWay.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: it\'s the only cell left where {a} can find its partner.'**
  String exPairsOneWay(Object cell, Object a);

  /// No description provided for @exPairsCrowd.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: it touches two shaded cells, and shading it would join them into more than a pair.'**
  String exPairsCrowd(Object cell);

  /// No description provided for @exPairsAlone.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: no cell next to it is left to pair it with.'**
  String exPairsAlone(Object cell);

  /// No description provided for @exPairsEveryShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every way to finish the region at {region} shades it.'**
  String exPairsEveryShade(Object cell, Object region);

  /// No description provided for @exPairsEveryDot.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: no way to finish the region at {region} shades it.'**
  String exPairsEveryDot(Object cell, Object region);

  /// No description provided for @exPairsFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then the region at {region} has more than two shaded cells.'**
  String exPairsFailMany(Object region);

  /// No description provided for @exPairsFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then the region at {region} can\'t get two shaded cells.'**
  String exPairsFailFew(Object region);

  /// No description provided for @exPairsFailCrowd.
  ///
  /// In en, this message translates to:
  /// **'But then the shaded {cell} touches two shaded cells.'**
  String exPairsFailCrowd(Object cell);

  /// No description provided for @exPairsFailAlone.
  ///
  /// In en, this message translates to:
  /// **'But then the shaded {cell} has no partner left.'**
  String exPairsFailAlone(Object cell);

  /// No description provided for @exPairsFailNoWay.
  ///
  /// In en, this message translates to:
  /// **'But then there\'s no way left to finish the region at {region}.'**
  String exPairsFailNoWay(Object region);

  /// No description provided for @exCampSupposeTent.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} held a tent.'**
  String exCampSupposeTent(Object cell);

  /// No description provided for @exCampSupposeGrass.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were grass.'**
  String exCampSupposeGrass(Object cell);

  /// No description provided for @exCampRefutedTent.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a tent: grass there leads to a contradiction.'**
  String exCampRefutedTent(Object cell);

  /// No description provided for @exCampRefutedGrass.
  ///
  /// In en, this message translates to:
  /// **'{cell} is grass: a tent there leads to a contradiction.'**
  String exCampRefutedGrass(Object cell);

  /// No description provided for @exCampNearTent.
  ///
  /// In en, this message translates to:
  /// **'{cell} is grass: it touches the tent in {a}, and tents never touch.'**
  String exCampNearTent(Object cell, Object a);

  /// No description provided for @exCampRowDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} is grass: row {row} already has {count, plural, =1{its tent} other{all its {count} tents}}.'**
  String exCampRowDone(Object cell, Object row, int count);

  /// No description provided for @exCampColDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} is grass: column {col} already has {count, plural, =1{its tent} other{all its {count} tents}}.'**
  String exCampColDone(Object cell, Object col, int count);

  /// No description provided for @exCampRowNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a tent: row {row} needs {count, plural, =1{a tent} other{{count} tents}}, and only that many cells are left.'**
  String exCampRowNeed(Object cell, Object row, int count);

  /// No description provided for @exCampColNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a tent: column {col} needs {count, plural, =1{a tent} other{{count} tents}}, and only that many cells are left.'**
  String exCampColNeed(Object cell, Object col, int count);

  /// No description provided for @exCampTotalDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} is grass: every tree already has its tent.'**
  String exCampTotalDone(Object cell);

  /// No description provided for @exCampTotalNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a tent: the trees still need every cell that\'s left.'**
  String exCampTotalNeed(Object cell);

  /// No description provided for @exCampTreeOnly.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a tent: it\'s the only free cell next to the tree in {tree}.'**
  String exCampTreeOnly(Object cell, Object tree);

  /// No description provided for @exCampFailTouch.
  ///
  /// In en, this message translates to:
  /// **'But then the tents in {a} and {b} touch.'**
  String exCampFailTouch(Object a, Object b);

  /// No description provided for @exCampFailRowMany.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} has more than {count, plural, =1{one tent} other{{count} tents}}.'**
  String exCampFailRowMany(Object row, int count);

  /// No description provided for @exCampFailColMany.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} has more than {count, plural, =1{one tent} other{{count} tents}}.'**
  String exCampFailColMany(Object col, int count);

  /// No description provided for @exCampFailRowFew.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can\'t get {count, plural, =1{its tent} other{its {count} tents}}.'**
  String exCampFailRowFew(Object row, int count);

  /// No description provided for @exCampFailColFew.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can\'t get {count, plural, =1{its tent} other{its {count} tents}}.'**
  String exCampFailColFew(Object col, int count);

  /// No description provided for @exCampFailTotal.
  ///
  /// In en, this message translates to:
  /// **'But then the tents can\'t match the trees in number.'**
  String get exCampFailTotal;

  /// No description provided for @exCampFailTree.
  ///
  /// In en, this message translates to:
  /// **'But then the tree in {tree} has no free cell left for its tent.'**
  String exCampFailTree(Object tree);

  /// No description provided for @exCampFailPairing.
  ///
  /// In en, this message translates to:
  /// **'But then the trees and tents can\'t all be paired up.'**
  String get exCampFailPairing;

  /// No description provided for @exIslandsSupposeSea.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were sea.'**
  String exIslandsSupposeSea(Object cell);

  /// No description provided for @exIslandsSupposeLand.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were land.'**
  String exIslandsSupposeLand(Object cell);

  /// No description provided for @exIslandsRefutedSea.
  ///
  /// In en, this message translates to:
  /// **'{cell} is sea: land there leads to a contradiction.'**
  String exIslandsRefutedSea(Object cell);

  /// No description provided for @exIslandsRefutedLand.
  ///
  /// In en, this message translates to:
  /// **'{cell} is land: sea there leads to a contradiction.'**
  String exIslandsRefutedLand(Object cell);

  /// No description provided for @exIslandsTotalSea.
  ///
  /// In en, this message translates to:
  /// **'{cell} is sea: the islands already have all their land.'**
  String exIslandsTotalSea(Object cell);

  /// No description provided for @exIslandsTotalLand.
  ///
  /// In en, this message translates to:
  /// **'{cell} is land: the sea can\'t take any more cells.'**
  String exIslandsTotalLand(Object cell);

  /// No description provided for @exIslandsPool.
  ///
  /// In en, this message translates to:
  /// **'{cell} is land: sea there would make a 2×2 pool.'**
  String exIslandsPool(Object cell);

  /// No description provided for @exIslandsComplete.
  ///
  /// In en, this message translates to:
  /// **'{cell} is sea: the island at {island} already has {count, plural, =1{its one cell} other{all its {count} cells}}.'**
  String exIslandsComplete(Object cell, Object island, int count);

  /// No description provided for @exIslandsExit.
  ///
  /// In en, this message translates to:
  /// **'{cell} is land: the island at {island} still needs cells, and this is its only way out.'**
  String exIslandsExit(Object cell, Object island);

  /// No description provided for @exIslandsBetween.
  ///
  /// In en, this message translates to:
  /// **'{cell} is sea: it touches two different numbered islands.'**
  String exIslandsBetween(Object cell);

  /// No description provided for @exIslandsUnreachable.
  ///
  /// In en, this message translates to:
  /// **'{cell} is sea: no island can reach it.'**
  String exIslandsUnreachable(Object cell);

  /// No description provided for @exIslandsSeaExit.
  ///
  /// In en, this message translates to:
  /// **'{cell} is sea: the sea at {sea} has no other way out, and the whole sea is connected.'**
  String exIslandsSeaExit(Object cell, Object sea);

  /// No description provided for @exIslandsFailTotal.
  ///
  /// In en, this message translates to:
  /// **'But then the land and sea can\'t add up.'**
  String get exIslandsFailTotal;

  /// No description provided for @exIslandsFailInvalid.
  ///
  /// In en, this message translates to:
  /// **'But then the finished board breaks a rule.'**
  String get exIslandsFailInvalid;

  /// No description provided for @exIslandsFailPool.
  ///
  /// In en, this message translates to:
  /// **'But then the sea makes a 2×2 pool at {cell}.'**
  String exIslandsFailPool(Object cell);

  /// No description provided for @exIslandsFailTwoClues.
  ///
  /// In en, this message translates to:
  /// **'But then the numbers in {a} and {b} end up on one island.'**
  String exIslandsFailTwoClues(Object a, Object b);

  /// No description provided for @exIslandsFailBig.
  ///
  /// In en, this message translates to:
  /// **'But then the island at {island} has more than {count, plural, =1{one cell} other{{count} cells}}.'**
  String exIslandsFailBig(Object island, int count);

  /// No description provided for @exIslandsFailShut.
  ///
  /// In en, this message translates to:
  /// **'But then the island at {island} is shut in before it\'s complete.'**
  String exIslandsFailShut(Object island);

  /// No description provided for @exIslandsFailOrphan.
  ///
  /// In en, this message translates to:
  /// **'But then the land at {island} is cut off from every number.'**
  String exIslandsFailOrphan(Object island);

  /// No description provided for @exIslandsFailUnreachable.
  ///
  /// In en, this message translates to:
  /// **'But then no island can reach the land in {cell}.'**
  String exIslandsFailUnreachable(Object cell);

  /// No description provided for @exIslandsFailSeaShut.
  ///
  /// In en, this message translates to:
  /// **'But then the sea at {sea} is cut off from the rest.'**
  String exIslandsFailSeaShut(Object sea);

  /// No description provided for @exLampsSupposeLamp.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} had a lamp.'**
  String exLampsSupposeLamp(Object cell);

  /// No description provided for @exLampsSupposeDot.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} had no lamp.'**
  String exLampsSupposeDot(Object cell);

  /// No description provided for @exLampsRefutedLamp.
  ///
  /// In en, this message translates to:
  /// **'{cell} has a lamp: leaving it dark leads to a contradiction.'**
  String exLampsRefutedLamp(Object cell);

  /// No description provided for @exLampsRefutedDot.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: a lamp there leads to a contradiction.'**
  String exLampsRefutedDot(Object cell);

  /// No description provided for @exLampsLit.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: the lamp in {a} shines on it, and lamps never shine on each other.'**
  String exLampsLit(Object cell, Object a);

  /// No description provided for @exLampsWallDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: the wall {wall} already has as many lamps next to it as its number says.'**
  String exLampsWallDone(Object cell, Object wall);

  /// No description provided for @exLampsWallNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} has a lamp: the wall {wall} needs a lamp in every free cell next to it.'**
  String exLampsWallNeed(Object cell, Object wall);

  /// No description provided for @exLampsOnlySource.
  ///
  /// In en, this message translates to:
  /// **'{cell} has a lamp: it\'s the only cell left that can light {a}.'**
  String exLampsOnlySource(Object cell, Object a);

  /// No description provided for @exLampsSelf.
  ///
  /// In en, this message translates to:
  /// **'{cell} has a lamp: nothing else can light it.'**
  String exLampsSelf(Object cell);

  /// No description provided for @exLampsFailSee.
  ///
  /// In en, this message translates to:
  /// **'But then the lamps in {a} and {b} shine on each other.'**
  String exLampsFailSee(Object a, Object b);

  /// No description provided for @exLampsFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then the wall {wall} has too many lamps next to it.'**
  String exLampsFailMany(Object wall);

  /// No description provided for @exLampsFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then the wall {wall} can\'t get enough lamps next to it.'**
  String exLampsFailFew(Object wall);

  /// No description provided for @exLampsFailDark.
  ///
  /// In en, this message translates to:
  /// **'But then nothing can light {cell}.'**
  String exLampsFailDark(Object cell);

  /// No description provided for @exLitsSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose the region at {region} were shaded at {cells}.'**
  String exLitsSuppose(Object region, Object cells);

  /// No description provided for @exLitsRefuted.
  ///
  /// In en, this message translates to:
  /// **'The region at {region} can\'t be shaded at {cells}: that leads to a contradiction.'**
  String exLitsRefuted(Object region, Object cells);

  /// No description provided for @exLitsOverEmpty.
  ///
  /// In en, this message translates to:
  /// **'Shapes in the region at {region} that cover a cell staying empty are out.'**
  String exLitsOverEmpty(Object region);

  /// No description provided for @exLitsMisses.
  ///
  /// In en, this message translates to:
  /// **'Shapes in the region at {region} that miss one of its shaded cells are out.'**
  String exLitsMisses(Object region);

  /// No description provided for @exLitsPool.
  ///
  /// In en, this message translates to:
  /// **'Shapes in the region at {region} that would finish a 2×2 shaded block are out.'**
  String exLitsPool(Object region);

  /// No description provided for @exLitsClash.
  ///
  /// In en, this message translates to:
  /// **'Shapes in the region at {region} that clash with every option left for the region at {other} are out.'**
  String exLitsClash(Object region, Object other);

  /// No description provided for @exLitsCut.
  ///
  /// In en, this message translates to:
  /// **'Shapes in the region at {region} that would cut the shading in two are out.'**
  String exLitsCut(Object region);

  /// No description provided for @exLitsTwin.
  ///
  /// In en, this message translates to:
  /// **'Shapes in the region at {region} that would touch the same shape in the region at {other} are out.'**
  String exLitsTwin(Object region, Object other);

  /// No description provided for @exLitsAll.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every shape still possible for the region at {region} covers it.'**
  String exLitsAll(Object cell, Object region);

  /// No description provided for @exLitsNone.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: no shape still possible for the region at {region} covers it.'**
  String exLitsNone(Object cell, Object region);

  /// No description provided for @exLitsFailNoShape.
  ///
  /// In en, this message translates to:
  /// **'But then no shape fits the region at {region}.'**
  String exLitsFailNoShape(Object region);

  /// No description provided for @exLitsFailCut.
  ///
  /// In en, this message translates to:
  /// **'But then the shaded cells can\'t all connect.'**
  String get exLitsFailCut;

  /// No description provided for @exLoopSupposeLine.
  ///
  /// In en, this message translates to:
  /// **'Suppose {edge} were a line.'**
  String exLoopSupposeLine(Object edge);

  /// No description provided for @exLoopSupposeCross.
  ///
  /// In en, this message translates to:
  /// **'Suppose {edge} were crossed out.'**
  String exLoopSupposeCross(Object edge);

  /// No description provided for @exLoopRefutedLine.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: crossing it out leads to a contradiction.'**
  String exLoopRefutedLine(Object edge);

  /// No description provided for @exLoopRefutedCross.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: a line there leads to a contradiction.'**
  String exLoopRefutedCross(Object edge);

  /// No description provided for @exLoopFull.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: two lines already meet at its end, and the loop never branches.'**
  String exLoopFull(Object edge);

  /// No description provided for @exLoopDeadEnd.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: the line couldn\'t go on from its end.'**
  String exLoopDeadEnd(Object edge);

  /// No description provided for @exLoopOnlyWay.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: the line reaching its end can only go on this way.'**
  String exLoopOnlyWay(Object edge);

  /// No description provided for @exLoopCloseEarly.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: it would close a loop before the puzzle is done.'**
  String exLoopCloseEarly(Object edge);

  /// No description provided for @exLoopDone.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: the loop is already closed.'**
  String exLoopDone(Object edge);

  /// No description provided for @exLoopFailBranch.
  ///
  /// In en, this message translates to:
  /// **'But then three lines meet in one point.'**
  String get exLoopFailBranch;

  /// No description provided for @exLoopFailDeadEnd.
  ///
  /// In en, this message translates to:
  /// **'But then a line runs into a dead end.'**
  String get exLoopFailDeadEnd;

  /// No description provided for @exLoopFailSubloop.
  ///
  /// In en, this message translates to:
  /// **'But then the lines make more than one loop.'**
  String get exLoopFailSubloop;

  /// No description provided for @exLoopFailClues.
  ///
  /// In en, this message translates to:
  /// **'But then the closed loop breaks a clue.'**
  String get exLoopFailClues;

  /// No description provided for @exFenceDone.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: {cell} already has as many lines around it as its number.'**
  String exFenceDone(Object edge, Object cell);

  /// No description provided for @exFenceNeed.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: {cell} needs a line on every side still open.'**
  String exFenceNeed(Object edge, Object cell);

  /// No description provided for @exFenceFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} has more lines around it than its number.'**
  String exFenceFailMany(Object cell);

  /// No description provided for @exFenceFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} can\'t get as many lines as its number.'**
  String exFenceFailFew(Object cell);

  /// No description provided for @exLoopFailClash.
  ///
  /// In en, this message translates to:
  /// **'But then {edge} would have to be both a line and crossed out.'**
  String exLoopFailClash(Object edge);

  /// No description provided for @exLoopFailOffBoard.
  ///
  /// In en, this message translates to:
  /// **'But then the loop would have to leave the board.'**
  String get exLoopFailOffBoard;

  /// No description provided for @exPearlsPass.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: the loop passes the pearl in {cell}, and only two ways are left there.'**
  String exPearlsPass(Object edge, Object cell);

  /// No description provided for @exPearlsBlackFar.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: from the black pearl in {cell} the loop couldn\'t go two cells straight this way.'**
  String exPearlsBlackFar(Object edge, Object cell);

  /// No description provided for @exPearlsBlackStraight.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: after the black pearl in {cell} the loop goes on straight for one more cell.'**
  String exPearlsBlackStraight(Object edge, Object cell);

  /// No description provided for @exPearlsBlackThrough.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: the loop turns at the black pearl in {cell}, so it can\'t go straight through.'**
  String exPearlsBlackThrough(Object edge, Object cell);

  /// No description provided for @exPearlsBlackTurn.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: the loop turns at the black pearl in {cell}, and the other way is crossed out.'**
  String exPearlsBlackTurn(Object edge, Object cell);

  /// No description provided for @exPearlsWhiteLine.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: the loop goes straight through the white pearl in {cell} this way.'**
  String exPearlsWhiteLine(Object edge, Object cell);

  /// No description provided for @exPearlsWhiteCross.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: the loop goes straight through the white pearl in {cell} the other way.'**
  String exPearlsWhiteCross(Object edge, Object cell);

  /// No description provided for @exPearlsWhiteTurnLine.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: the loop must turn right before or after the white pearl in {cell}.'**
  String exPearlsWhiteTurnLine(Object edge, Object cell);

  /// No description provided for @exPearlsWhiteTurnCross.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: the loop must turn right before or after the white pearl in {cell}.'**
  String exPearlsWhiteTurnCross(Object edge, Object cell);

  /// No description provided for @exPearlsFailPass.
  ///
  /// In en, this message translates to:
  /// **'But then the loop can\'t pass the pearl in {cell}.'**
  String exPearlsFailPass(Object cell);

  /// No description provided for @exRailsSupposeOn.
  ///
  /// In en, this message translates to:
  /// **'Suppose the track ran through {cell}.'**
  String exRailsSupposeOn(Object cell);

  /// No description provided for @exRailsSupposeOff.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} had no track.'**
  String exRailsSupposeOff(Object cell);

  /// No description provided for @exRailsRefutedOn.
  ///
  /// In en, this message translates to:
  /// **'The track runs through {cell}: leaving it out leads to a contradiction.'**
  String exRailsRefutedOn(Object cell);

  /// No description provided for @exRailsRefutedOff.
  ///
  /// In en, this message translates to:
  /// **'{cell} has no track: track there leads to a contradiction.'**
  String exRailsRefutedOff(Object cell);

  /// No description provided for @exRailsCellUsed.
  ///
  /// In en, this message translates to:
  /// **'The track runs through {cell}: a piece of track already reaches it.'**
  String exRailsCellUsed(Object cell);

  /// No description provided for @exRailsCellEmpty.
  ///
  /// In en, this message translates to:
  /// **'{cell} has no track: the track couldn\'t pass through it.'**
  String exRailsCellEmpty(Object cell);

  /// No description provided for @exRailsPieceFull.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: the track already enters and leaves {cell}.'**
  String exRailsPieceFull(Object edge, Object cell);

  /// No description provided for @exRailsPieceEmpty.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: {cell} has no track.'**
  String exRailsPieceEmpty(Object edge, Object cell);

  /// No description provided for @exRailsPieceNeed.
  ///
  /// In en, this message translates to:
  /// **'{edge} is track: the track through {cell} has no other way to go.'**
  String exRailsPieceNeed(Object edge, Object cell);

  /// No description provided for @exRailsRowDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} has no track: row {row} already has {count, plural, =1{its one track cell} other{all its {count} track cells}}.'**
  String exRailsRowDone(Object cell, Object row, int count);

  /// No description provided for @exRailsColDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} has no track: column {col} already has {count, plural, =1{its one track cell} other{all its {count} track cells}}.'**
  String exRailsColDone(Object cell, Object col, int count);

  /// No description provided for @exRailsRowNeed.
  ///
  /// In en, this message translates to:
  /// **'The track runs through {cell}: row {row} needs {count, plural, =1{one track cell} other{{count} track cells}}, and only that many are left.'**
  String exRailsRowNeed(Object cell, Object row, int count);

  /// No description provided for @exRailsColNeed.
  ///
  /// In en, this message translates to:
  /// **'The track runs through {cell}: column {col} needs {count, plural, =1{one track cell} other{{count} track cells}}, and only that many are left.'**
  String exRailsColNeed(Object cell, Object col, int count);

  /// No description provided for @exRailsDoneEdge.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: the track is already complete.'**
  String exRailsDoneEdge(Object edge);

  /// No description provided for @exRailsDoneOn.
  ///
  /// In en, this message translates to:
  /// **'The track runs through {cell}: it\'s part of the finished track.'**
  String exRailsDoneOn(Object cell);

  /// No description provided for @exRailsDoneOff.
  ///
  /// In en, this message translates to:
  /// **'{cell} has no track: the track is already complete.'**
  String exRailsDoneOff(Object cell);

  /// No description provided for @exRailsCloseEarly.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: it would close a loop or finish the track too early.'**
  String exRailsCloseEarly(Object edge);

  /// No description provided for @exRailsFailBranch.
  ///
  /// In en, this message translates to:
  /// **'But then the track branches in {cell}.'**
  String exRailsFailBranch(Object cell);

  /// No description provided for @exRailsFailDeadEnd.
  ///
  /// In en, this message translates to:
  /// **'But then the track runs into a dead end in {cell}.'**
  String exRailsFailDeadEnd(Object cell);

  /// No description provided for @exRailsFailRowMany.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} has more than {count, plural, =1{one track cell} other{{count} track cells}}.'**
  String exRailsFailRowMany(Object row, int count);

  /// No description provided for @exRailsFailColMany.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} has more than {count, plural, =1{one track cell} other{{count} track cells}}.'**
  String exRailsFailColMany(Object col, int count);

  /// No description provided for @exRailsFailRowFew.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can\'t get {count, plural, =1{its track cell} other{its {count} track cells}}.'**
  String exRailsFailRowFew(Object row, int count);

  /// No description provided for @exRailsFailColFew.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can\'t get {count, plural, =1{its track cell} other{its {count} track cells}}.'**
  String exRailsFailColFew(Object col, int count);

  /// No description provided for @exRailsFailLoop.
  ///
  /// In en, this message translates to:
  /// **'But then a loop forms apart from the track.'**
  String get exRailsFailLoop;

  /// No description provided for @exRailsFailClosed.
  ///
  /// In en, this message translates to:
  /// **'But then the track is finished too early.'**
  String get exRailsFailClosed;

  /// No description provided for @exRailsFailClash.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} would have to have track and no track.'**
  String exRailsFailClash(Object cell);

  /// No description provided for @exArrowsSupposeShade.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were shaded.'**
  String exArrowsSupposeShade(Object cell);

  /// No description provided for @exArrowsSupposeOn.
  ///
  /// In en, this message translates to:
  /// **'Suppose the loop went through {cell}.'**
  String exArrowsSupposeOn(Object cell);

  /// No description provided for @exArrowsRefutedShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the loop through it leads to a contradiction.'**
  String exArrowsRefutedShade(Object cell);

  /// No description provided for @exArrowsRefutedOn.
  ///
  /// In en, this message translates to:
  /// **'The loop goes through {cell}: shading it leads to a contradiction.'**
  String exArrowsRefutedOn(Object cell);

  /// No description provided for @exArrowsCellOn.
  ///
  /// In en, this message translates to:
  /// **'The loop goes through {cell}: a line already reaches it.'**
  String exArrowsCellOn(Object cell);

  /// No description provided for @exArrowsCellShaded.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the loop couldn\'t pass through it, and every other cell is on the loop.'**
  String exArrowsCellShaded(Object cell);

  /// No description provided for @exArrowsShadeNoLine.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets a cross: {cell} is shaded, so the loop stays out of it.'**
  String exArrowsShadeNoLine(Object edge, Object cell);

  /// No description provided for @exArrowsShadeNeighbours.
  ///
  /// In en, this message translates to:
  /// **'The loop goes through {cell}: it touches the shaded {a}, and shaded cells never touch.'**
  String exArrowsShadeNeighbours(Object cell, Object a);

  /// No description provided for @exArrowsOnNeed.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a line: the loop through {cell} has no other way to go.'**
  String exArrowsOnNeed(Object edge, Object cell);

  /// No description provided for @exArrowsClueDone.
  ///
  /// In en, this message translates to:
  /// **'The loop goes through {cell}: the arrow in {clue} already sees {count, plural, =0{no shaded cells, as it should} =1{its one shaded cell} other{all its {count} shaded cells}}.'**
  String exArrowsClueDone(Object cell, Object clue, int count);

  /// No description provided for @exArrowsClueNeedShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the arrow in {clue} needs {count, plural, =1{a shaded cell} other{{count} shaded cells}}, and they only fit by shading every other cell.'**
  String exArrowsClueNeedShade(Object cell, Object clue, int count);

  /// No description provided for @exArrowsClueNeedOn.
  ///
  /// In en, this message translates to:
  /// **'The loop goes through {cell}: the arrow in {clue} needs {count, plural, =1{a shaded cell} other{{count} shaded cells}}, and they only fit by shading every other cell.'**
  String exArrowsClueNeedOn(Object cell, Object clue, int count);

  /// No description provided for @exArrowsFailStuck.
  ///
  /// In en, this message translates to:
  /// **'But then the loop gets stuck in {cell}.'**
  String exArrowsFailStuck(Object cell);

  /// No description provided for @exArrowsFailClueMany.
  ///
  /// In en, this message translates to:
  /// **'But then the arrow in {clue} sees more than {count, plural, =0{no shaded cells} =1{one shaded cell} other{{count} shaded cells}}.'**
  String exArrowsFailClueMany(Object clue, int count);

  /// No description provided for @exArrowsFailClueFew.
  ///
  /// In en, this message translates to:
  /// **'But then the arrow in {clue} can\'t see {count, plural, =1{its shaded cell} other{its {count} shaded cells}}.'**
  String exArrowsFailClueFew(Object clue, int count);

  /// No description provided for @exArrowsFailClash.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} would have to be shaded and on the loop.'**
  String exArrowsFailClash(Object cell);

  /// No description provided for @exMinesSupposeMine.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were a mine.'**
  String exMinesSupposeMine(Object cell);

  /// No description provided for @exMinesSupposeSafe.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were safe.'**
  String exMinesSupposeSafe(Object cell);

  /// No description provided for @exMinesRefutedMine.
  ///
  /// In en, this message translates to:
  /// **'{cell} is safe: a mine there leads to a contradiction.'**
  String exMinesRefutedMine(Object cell);

  /// No description provided for @exMinesRefutedSafe.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a mine: if it were safe, that would lead to a contradiction.'**
  String exMinesRefutedSafe(Object cell);

  /// No description provided for @exMinesNumberSafe.
  ///
  /// In en, this message translates to:
  /// **'{cell} is safe: the number in {number} already has all its mines around it.'**
  String exMinesNumberSafe(Object cell, Object number);

  /// No description provided for @exMinesNumberMine.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a mine: the number in {number} needs a mine in every closed cell around it.'**
  String exMinesNumberMine(Object cell, Object number);

  /// No description provided for @exMinesTotalSafe.
  ///
  /// In en, this message translates to:
  /// **'{cell} is safe: every mine has been found.'**
  String exMinesTotalSafe(Object cell);

  /// No description provided for @exMinesTotalMine.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a mine: the mines left fill every closed cell.'**
  String exMinesTotalMine(Object cell);

  /// No description provided for @exMinesPairSafe.
  ///
  /// In en, this message translates to:
  /// **'{cell} is safe: comparing the numbers in {a} and {b}, their mines must lie elsewhere.'**
  String exMinesPairSafe(Object cell, Object a, Object b);

  /// No description provided for @exMinesPairMine.
  ///
  /// In en, this message translates to:
  /// **'{cell} is a mine: comparing the numbers in {a} and {b}, the extra mines must lie here.'**
  String exMinesPairMine(Object cell, Object a, Object b);

  /// No description provided for @exMinesFailNumber.
  ///
  /// In en, this message translates to:
  /// **'But then the number in {number} can\'t be right.'**
  String exMinesFailNumber(Object number);

  /// No description provided for @exMinesFailTotal.
  ///
  /// In en, this message translates to:
  /// **'But then the number of mines doesn\'t add up.'**
  String get exMinesFailTotal;

  /// No description provided for @exMinesFailPair.
  ///
  /// In en, this message translates to:
  /// **'But then the numbers in {a} and {b} can\'t both be right.'**
  String exMinesFailPair(Object a, Object b);

  /// No description provided for @exShikakuSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose the number in {clue} took {rect}.'**
  String exShikakuSuppose(Object clue, Object rect);

  /// No description provided for @exShikakuRefuted.
  ///
  /// In en, this message translates to:
  /// **'The number in {clue} can\'t take {rect}: it leads to a contradiction.'**
  String exShikakuRefuted(Object clue, Object rect);

  /// No description provided for @exShikakuOverlap.
  ///
  /// In en, this message translates to:
  /// **'Rectangles for {clue} that overlap the one of {other} are out.'**
  String exShikakuOverlap(Object clue, Object other);

  /// No description provided for @exShikakuOwner.
  ///
  /// In en, this message translates to:
  /// **'Only the number in {clue} can still cover {cell}, so its rectangle must include it.'**
  String exShikakuOwner(Object clue, Object cell);

  /// No description provided for @exShikakuCommon.
  ///
  /// In en, this message translates to:
  /// **'Every rectangle left for {clue} covers {cell}, so rectangles for {other} that cover it are out.'**
  String exShikakuCommon(Object clue, Object cell, Object other);

  /// No description provided for @exShikakuFixed.
  ///
  /// In en, this message translates to:
  /// **'The number in {clue} takes {rect}: it\'s the only rectangle left for it.'**
  String exShikakuFixed(Object clue, Object rect);

  /// No description provided for @exShikakuFailNone.
  ///
  /// In en, this message translates to:
  /// **'But then no rectangle is left for the number in {clue}.'**
  String exShikakuFailNone(Object clue);

  /// No description provided for @exShikakuFailUncovered.
  ///
  /// In en, this message translates to:
  /// **'But then nothing can cover {cell}.'**
  String exShikakuFailUncovered(Object cell);

  /// No description provided for @exAtomsSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose {edge} had {count, plural, =0{no bonds} =1{one bond} other{{count} bonds}}.'**
  String exAtomsSuppose(Object edge, int count);

  /// No description provided for @exAtomsRefutedMore.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets at least {count, plural, =1{one bond} other{{count} bonds}}: fewer leads to a contradiction.'**
  String exAtomsRefutedMore(Object edge, int count);

  /// No description provided for @exAtomsRefutedLess.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{{edge} gets no bonds: any bond there leads to a contradiction.} =1{{edge} gets at most one bond: more leads to a contradiction.} other{{edge} gets at most {count} bonds: more leads to a contradiction.}}'**
  String exAtomsRefutedLess(int count, Object edge);

  /// No description provided for @exAtomsAtLeast.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets at least {count, plural, =1{one bond} other{{count} bonds}}: the atom in {atom} can\'t reach its number otherwise.'**
  String exAtomsAtLeast(Object edge, int count, Object atom);

  /// No description provided for @exAtomsAtMost.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{{edge} gets no bonds: any would overshoot the number of the atom in {atom}.} =1{{edge} gets at most one bond: more would overshoot the number of the atom in {atom}.} other{{edge} gets at most {count} bonds: more would overshoot the number of the atom in {atom}.}}'**
  String exAtomsAtMost(int count, Object edge, Object atom);

  /// No description provided for @exAtomsCross.
  ///
  /// In en, this message translates to:
  /// **'{edge} gets no bonds: they would cross the bond {other}.'**
  String exAtomsCross(Object edge, Object other);

  /// No description provided for @exAtomsFailSum.
  ///
  /// In en, this message translates to:
  /// **'But then the atom in {atom} can\'t get its number of bonds.'**
  String exAtomsFailSum(Object atom);

  /// No description provided for @exAtomsFailCross.
  ///
  /// In en, this message translates to:
  /// **'But then the bonds {a} and {b} cross.'**
  String exAtomsFailCross(Object a, Object b);

  /// No description provided for @exAtomsFailConnect.
  ///
  /// In en, this message translates to:
  /// **'But then the atoms can\'t all join into one molecule.'**
  String get exAtomsFailConnect;

  /// No description provided for @exTrailSupposeOn.
  ///
  /// In en, this message translates to:
  /// **'Suppose the path took {edge}.'**
  String exTrailSupposeOn(Object edge);

  /// No description provided for @exTrailSupposeOff.
  ///
  /// In en, this message translates to:
  /// **'Suppose the path didn\'t take {edge}.'**
  String exTrailSupposeOff(Object edge);

  /// No description provided for @exTrailRefutedOn.
  ///
  /// In en, this message translates to:
  /// **'The path takes {edge}: leaving it out leads to a contradiction.'**
  String exTrailRefutedOn(Object edge);

  /// No description provided for @exTrailRefutedOff.
  ///
  /// In en, this message translates to:
  /// **'The path doesn\'t take {edge}: taking it leads to a contradiction.'**
  String exTrailRefutedOff(Object edge);

  /// No description provided for @exTrailDegreeDone.
  ///
  /// In en, this message translates to:
  /// **'The path doesn\'t take {edge}: it already enters and leaves {cell}.'**
  String exTrailDegreeDone(Object edge, Object cell);

  /// No description provided for @exTrailEndDone.
  ///
  /// In en, this message translates to:
  /// **'The path doesn\'t take {edge}: its end in {cell} is already joined.'**
  String exTrailEndDone(Object edge, Object cell);

  /// No description provided for @exTrailDegreeNeed.
  ///
  /// In en, this message translates to:
  /// **'The path takes {edge}: the path through {cell} has no other way.'**
  String exTrailDegreeNeed(Object edge, Object cell);

  /// No description provided for @exTrailLoop.
  ///
  /// In en, this message translates to:
  /// **'The path doesn\'t take {edge}: it would close a loop.'**
  String exTrailLoop(Object edge);

  /// No description provided for @exTrailOrder.
  ///
  /// In en, this message translates to:
  /// **'The path doesn\'t take {edge}: it would join the numbers out of order.'**
  String exTrailOrder(Object edge);

  /// No description provided for @exTrailEarly.
  ///
  /// In en, this message translates to:
  /// **'The path doesn\'t take {edge}: it would join the start to the end before every cell is visited.'**
  String exTrailEarly(Object edge);

  /// No description provided for @exTrailFailBranch.
  ///
  /// In en, this message translates to:
  /// **'But then the path branches in {cell}.'**
  String exTrailFailBranch(Object cell);

  /// No description provided for @exTrailFailStuck.
  ///
  /// In en, this message translates to:
  /// **'But then the path gets stuck in {cell}.'**
  String exTrailFailStuck(Object cell);

  /// No description provided for @exTrailFailOrder.
  ///
  /// In en, this message translates to:
  /// **'But then the numbers come out of order.'**
  String get exTrailFailOrder;

  /// No description provided for @exTrailFailLoop.
  ///
  /// In en, this message translates to:
  /// **'But then some cells close into a loop of their own.'**
  String get exTrailFailLoop;

  /// No description provided for @exTrailFailConnect.
  ///
  /// In en, this message translates to:
  /// **'But then the path can\'t reach every cell.'**
  String get exTrailFailConnect;

  /// No description provided for @exLinksSupposeOn.
  ///
  /// In en, this message translates to:
  /// **'Suppose a path ran along {edge}.'**
  String exLinksSupposeOn(Object edge);

  /// No description provided for @exLinksSupposeOff.
  ///
  /// In en, this message translates to:
  /// **'Suppose no path ran along {edge}.'**
  String exLinksSupposeOff(Object edge);

  /// No description provided for @exLinksRefutedOn.
  ///
  /// In en, this message translates to:
  /// **'A path runs along {edge}: leaving it out leads to a contradiction.'**
  String exLinksRefutedOn(Object edge);

  /// No description provided for @exLinksRefutedOff.
  ///
  /// In en, this message translates to:
  /// **'No path runs along {edge}: a path there leads to a contradiction.'**
  String exLinksRefutedOff(Object edge);

  /// No description provided for @exLinksDegreeDone.
  ///
  /// In en, this message translates to:
  /// **'No path runs along {edge}: a path already enters and leaves {cell}.'**
  String exLinksDegreeDone(Object edge, Object cell);

  /// No description provided for @exLinksDotDone.
  ///
  /// In en, this message translates to:
  /// **'No path runs along {edge}: the path from the dot in {cell} already leaves it.'**
  String exLinksDotDone(Object edge, Object cell);

  /// No description provided for @exLinksDegreeNeed.
  ///
  /// In en, this message translates to:
  /// **'A path runs along {edge}: the path through {cell} has no other way.'**
  String exLinksDegreeNeed(Object edge, Object cell);

  /// No description provided for @exLinksDotNeed.
  ///
  /// In en, this message translates to:
  /// **'A path runs along {edge}: it\'s the only way left out of the dot in {cell}.'**
  String exLinksDotNeed(Object edge, Object cell);

  /// No description provided for @exLinksLoop.
  ///
  /// In en, this message translates to:
  /// **'No path runs along {edge}: it would close a loop.'**
  String exLinksLoop(Object edge);

  /// No description provided for @exLinksMixed.
  ///
  /// In en, this message translates to:
  /// **'No path runs along {edge}: it would join paths of two different pairs.'**
  String exLinksMixed(Object edge);

  /// No description provided for @exLinksFailBranch.
  ///
  /// In en, this message translates to:
  /// **'But then a path branches in {cell}.'**
  String exLinksFailBranch(Object cell);

  /// No description provided for @exLinksFailStuck.
  ///
  /// In en, this message translates to:
  /// **'But then a path gets stuck in {cell}.'**
  String exLinksFailStuck(Object cell);

  /// No description provided for @exLinksFailLoop.
  ///
  /// In en, this message translates to:
  /// **'But then a path closes into a loop.'**
  String get exLinksFailLoop;

  /// No description provided for @exLinksFailMixed.
  ///
  /// In en, this message translates to:
  /// **'But then one path joins two different pairs.'**
  String get exLinksFailMixed;

  /// No description provided for @tallyName.
  ///
  /// In en, this message translates to:
  /// **'Tally'**
  String get tallyName;

  /// No description provided for @tallyTagline.
  ///
  /// In en, this message translates to:
  /// **'Cross out numbers until every line adds up'**
  String get tallyTagline;

  /// No description provided for @tallyRules.
  ///
  /// In en, this message translates to:
  /// **'• Every cell holds a number. Cross some of them out.\n• The numbers left in each row and column must add up to the number outside the grid.\n\nTap a cell to cycle: crossed out → circled (your \"this one stays\" note) → empty. Long-press / right-click cycles back. Circles are optional: the puzzle is done once the right numbers are crossed out.'**
  String get tallyRules;

  /// No description provided for @tutTally1.
  ///
  /// In en, this message translates to:
  /// **'Cross out numbers so that the ones left in each row and column add up to the number outside. Tap a number once to cross it out. A 7 can\'t stay in a row that adds up to 2.'**
  String get tutTally1;

  /// No description provided for @tutTally2.
  ///
  /// In en, this message translates to:
  /// **'A number bigger than its row\'s or column\'s sum always goes. The highlighted 8 sits in a row that adds up to 6: cross it out, then finish the board.'**
  String get tutTally2;

  /// No description provided for @tutTally3.
  ///
  /// In en, this message translates to:
  /// **'The top row\'s numbers make 15, but it needs 12, so only the 3 can go: the 8 and the 4 must stay. Tap twice to circle a number that stays, then finish the board.'**
  String get tutTally3;

  /// No description provided for @tutTally4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with lines whose sum is small, or close to the total of all their numbers.'**
  String get tutTally4;

  /// No description provided for @tutTallyS1.
  ///
  /// In en, this message translates to:
  /// **'Try every way to make a line\'s sum. A number used in every way stays, one used in none goes: 7 from 5, 4 and 3 can only be 4 + 3, so the 5 goes.'**
  String get tutTallyS1;

  /// No description provided for @tutTallyS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, cross a number out and follow the sums: if some row or column can no longer add up, that number stays.'**
  String get tutTallyS2;

  /// No description provided for @exTallySupposeKeep.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} stayed.'**
  String exTallySupposeKeep(Object cell);

  /// No description provided for @exTallySupposeCross.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were crossed out.'**
  String exTallySupposeCross(Object cell);

  /// No description provided for @exTallyRefutedKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: crossing it out leads to a contradiction.'**
  String exTallyRefutedKeep(Object cell);

  /// No description provided for @exTallyRefutedCross.
  ///
  /// In en, this message translates to:
  /// **'{cell} is crossed out: keeping it leads to a contradiction.'**
  String exTallyRefutedCross(Object cell);

  /// No description provided for @exTallyRowTooBig.
  ///
  /// In en, this message translates to:
  /// **'{cell} is crossed out: {left, plural, =0{row {row} already adds up to its number} other{its {digit} is more than the {left} row {row} still needs}}.'**
  String exTallyRowTooBig(Object cell, Object row, int digit, int left);

  /// No description provided for @exTallyColTooBig.
  ///
  /// In en, this message translates to:
  /// **'{cell} is crossed out: {left, plural, =0{column {col} already adds up to its number} other{its {digit} is more than the {left} column {col} still needs}}.'**
  String exTallyColTooBig(Object cell, Object col, int digit, int left);

  /// No description provided for @exTallyRowNeeded.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: without its {digit}, row {row} can\'t reach {sum}.'**
  String exTallyRowNeeded(Object cell, Object row, int digit, int sum);

  /// No description provided for @exTallyColNeeded.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: without its {digit}, column {col} can\'t reach {sum}.'**
  String exTallyColNeeded(Object cell, Object col, int digit, int sum);

  /// No description provided for @exTallyRowEveryKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: every way to make {sum} in row {row} uses it.'**
  String exTallyRowEveryKeep(Object cell, Object row, int sum);

  /// No description provided for @exTallyColEveryKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: every way to make {sum} in column {col} uses it.'**
  String exTallyColEveryKeep(Object cell, Object col, int sum);

  /// No description provided for @exTallyRowEveryCross.
  ///
  /// In en, this message translates to:
  /// **'{cell} is crossed out: no way to make {sum} in row {row} uses it.'**
  String exTallyRowEveryCross(Object cell, Object row, int sum);

  /// No description provided for @exTallyColEveryCross.
  ///
  /// In en, this message translates to:
  /// **'{cell} is crossed out: no way to make {sum} in column {col} uses it.'**
  String exTallyColEveryCross(Object cell, Object col, int sum);

  /// No description provided for @exTallyFailRowOver.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} adds up to more than {sum}.'**
  String exTallyFailRowOver(Object row, int sum);

  /// No description provided for @exTallyFailColOver.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} adds up to more than {sum}.'**
  String exTallyFailColOver(Object col, int sum);

  /// No description provided for @exTallyFailRowShort.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can\'t reach {sum} any more.'**
  String exTallyFailRowShort(Object row, int sum);

  /// No description provided for @exTallyFailColShort.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can\'t reach {sum} any more.'**
  String exTallyFailColShort(Object col, int sum);

  /// No description provided for @exTallyFailRowNoWay.
  ///
  /// In en, this message translates to:
  /// **'But then no choice of numbers in row {row} adds up to {sum}.'**
  String exTallyFailRowNoWay(Object row, int sum);

  /// No description provided for @exTallyFailColNoWay.
  ///
  /// In en, this message translates to:
  /// **'But then no choice of numbers in column {col} adds up to {sum}.'**
  String exTallyFailColNoWay(Object col, int sum);

  /// No description provided for @formulaName.
  ///
  /// In en, this message translates to:
  /// **'Formula'**
  String get formulaName;

  /// No description provided for @formulaTagline.
  ///
  /// In en, this message translates to:
  /// **'Guess the hidden equation'**
  String get formulaTagline;

  /// No description provided for @formulaRules.
  ///
  /// In en, this message translates to:
  /// **'• An equation is hidden. Find it in six guesses.\n• Every guess must be a true equation that fills the row: a calculation, then = and its value.\n• Each tile of a guess gets a mark. Filled: the right symbol in the right place. Outlined: in the equation, but somewhere else. Faded: not in the equation, or not that many times.\n• The usual order: brackets first, then powers, then × and ÷, then + and −.\n\nEasy equations only add and subtract, medium ones multiply or divide too, hard ones have brackets or powers (3² = 3 × 3, 2³ = 2 × 2 × 2). The keys remember the marks. Tap a tile to type there. A guess can\'t be taken back; when the rows run out, restart to try again.'**
  String get formulaRules;

  /// No description provided for @formulaHintWhy.
  ///
  /// In en, this message translates to:
  /// **'This move shows one symbol of the hidden equation on the highlighted tile.'**
  String get formulaHintWhy;

  /// No description provided for @formulaIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill the whole row first'**
  String get formulaIncomplete;

  /// No description provided for @formulaMalformed.
  ///
  /// In en, this message translates to:
  /// **'Not an equation: a calculation, then = and a number'**
  String get formulaMalformed;

  /// No description provided for @formulaUntrue.
  ///
  /// In en, this message translates to:
  /// **'The two sides aren\'t equal'**
  String get formulaUntrue;

  /// No description provided for @formulaOutOfGuesses.
  ///
  /// In en, this message translates to:
  /// **'Out of guesses: restart to try again'**
  String get formulaOutOfGuesses;

  /// No description provided for @formulaSolvedIn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Solved in one guess!} other{Solved in {count} guesses}}'**
  String formulaSolvedIn(int count);

  /// No description provided for @tutFormula1.
  ///
  /// In en, this message translates to:
  /// **'An equation is hidden behind this board. Every guess is a true equation that fills a row. Type 1+4=5 (or any other) and press Submit.'**
  String get tutFormula1;

  /// No description provided for @tutFormula1How.
  ///
  /// In en, this message translates to:
  /// **'Type 1+4=5 with the keys below and press Submit. Any true equation is a fine first guess: the marks tell you where to go from there.'**
  String get tutFormula1How;

  /// No description provided for @tutFormula2.
  ///
  /// In en, this message translates to:
  /// **'A guess marks its tiles. Filled: right symbol, right place. Outlined: in the equation, but elsewhere. Faded: not in it. Here = is in place, 4, 5 and 9 belong elsewhere and there is no +. Find the equation.'**
  String get tutFormula2;

  /// No description provided for @tutFormula3.
  ///
  /// In en, this message translates to:
  /// **'The first 2 is in place, but the second one is faded: the equation has only one 2. The keys below remember every mark. Finish the board.'**
  String get tutFormula3;

  /// No description provided for @tutFormula4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board: six guesses for an equation of six tiles. It only adds or subtracts.'**
  String get tutFormula4;

  /// No description provided for @tutFormulaS1.
  ///
  /// In en, this message translates to:
  /// **'Open with a guess that tests many different symbols: the more tiles get a mark, the more you learn. Enter an equation with at least seven different symbols, like 9×8−7=65.'**
  String get tutFormulaS1;

  /// No description provided for @tutFormulaS1How.
  ///
  /// In en, this message translates to:
  /// **'Type 9×8−7=65 and press Submit: its eight different symbols put a mark on most keys at once.'**
  String get tutFormulaS1How;

  /// No description provided for @tutFormulaS2.
  ///
  /// In en, this message translates to:
  /// **'Hard boards add brackets and powers: 3² is 3 × 3, 2³ is 2 × 2 × 2. Brackets are worked out first, then powers, then × and ÷, then + and −. Find the equation.'**
  String get tutFormulaS2;

  /// No description provided for @tutFormulaS3.
  ///
  /// In en, this message translates to:
  /// **'The big one: ten tiles with a bracket or a power. Start by finding where = stands: it tells how long the result is.'**
  String get tutFormulaS3;

  /// No description provided for @orbitsName.
  ///
  /// In en, this message translates to:
  /// **'Orbits'**
  String get orbitsName;

  /// No description provided for @orbitsTagline.
  ///
  /// In en, this message translates to:
  /// **'Give every star a region that turns around it'**
  String get orbitsTagline;

  /// No description provided for @orbitsRules.
  ///
  /// In en, this message translates to:
  /// **'• Split the whole grid into regions, one for each star.\n• A region is one connected piece with its star in the exact middle.\n• Half a turn around the star leaves the region looking the same: every cell has a twin on the opposite side of the star.\n\nDrag from a star, or from a cell of its region, over the cells to add; each one brings its twin along. Or tap a star to pick it, then tap the cells to give it, even ones away from its region. Tap a cell of the picked star (or any filled cell when no star is picked) to clear it and its twin.'**
  String get orbitsRules;

  /// No description provided for @tutOrbits1.
  ///
  /// In en, this message translates to:
  /// **'Split the grid into regions, one for each star. The star sits in the exact middle of its region, so every cell has a twin on the opposite side. Drag from the star in the right column to the cell above it: the twin below is filled in too.'**
  String get tutOrbits1;

  /// No description provided for @tutOrbits2.
  ///
  /// In en, this message translates to:
  /// **'A star can sit inside a cell, on the line between two cells, or on a corner where four meet. The cells it touches are its own from the start. Give every remaining cell to a star: drag from the star, or tap the star and then the cells. Tap a cell of the picked star to clear it and its twin.'**
  String get tutOrbits2;

  /// No description provided for @tutOrbits3.
  ///
  /// In en, this message translates to:
  /// **'A region can have any shape, as long as it is one piece and looks the same after half a turn around its star. A cell can\'t join a star if its twin would fall off the board or onto another star\'s cell.'**
  String get tutOrbits3;

  /// No description provided for @tutOrbits4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with cells that only one star can take: the corners and edges are good places to look.'**
  String get tutOrbits4;

  /// No description provided for @tutOrbitsS1.
  ///
  /// In en, this message translates to:
  /// **'Keep regions in one piece. When a cell belongs to a star but isn\'t joined to it yet, look at the ways to connect them: a cell that every way passes through belongs to the star too, and so does its twin.'**
  String get tutOrbitsS1;

  /// No description provided for @tutOrbitsS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When nothing is certain, pick a cell that only two stars can take and try one: if some cell is then left with no star at all, the cell belongs to the other star.'**
  String get tutOrbitsS2;

  /// No description provided for @exOrbitsOnly.
  ///
  /// In en, this message translates to:
  /// **'{cell} belongs to the star at {star}: no other star can take it.'**
  String exOrbitsOnly(Object cell, Object star);

  /// No description provided for @exOrbitsTwin.
  ///
  /// In en, this message translates to:
  /// **'{cell} belongs to the star at {star}: it\'s the twin of {other}.'**
  String exOrbitsTwin(Object cell, Object star, Object other);

  /// No description provided for @exOrbitsBridge.
  ///
  /// In en, this message translates to:
  /// **'{cell} belongs to the star at {star}: without it, {other} would be cut off from that star.'**
  String exOrbitsBridge(Object cell, Object star, Object other);

  /// No description provided for @exOrbitsTwinOut.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t belong to the star at {star}: its twin {other} can\'t.'**
  String exOrbitsTwinOut(Object cell, Object star, Object other);

  /// No description provided for @exOrbitsReach.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t belong to the star at {star}: no way is left to join it to that star.'**
  String exOrbitsReach(Object cell, Object star);

  /// No description provided for @exOrbitsFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no star is left for {cell}.'**
  String exOrbitsFailEmpty(Object cell);

  /// No description provided for @exOrbitsSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} belonged to the star at {star}.'**
  String exOrbitsSuppose(Object cell, Object star);

  /// No description provided for @exOrbitsRefuted.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t belong to the star at {star}: it leads to a contradiction.'**
  String exOrbitsRefuted(Object cell, Object star);

  /// No description provided for @inlayName.
  ///
  /// In en, this message translates to:
  /// **'Inlay'**
  String get inlayName;

  /// No description provided for @inlayTagline.
  ///
  /// In en, this message translates to:
  /// **'Fit every piece into the shape'**
  String get inlayTagline;

  /// No description provided for @inlayRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill the shape with all the pieces from the tray. Every cell of the shape gets covered, and pieces never overlap.\n• Any way that fits them all wins.\n• Pieces may be turned. On hard boards they may be flipped over too.\n\nDrag a piece onto the shape: it snaps to the cells. Drag a laid piece to move it, or off the shape to put it back in the tray. Tap a piece to turn it a quarter. On hard boards, Flip mirrors the piece you touched last (on a computer, right-click a piece).'**
  String get inlayRules;

  /// No description provided for @inlayHintPlace.
  ///
  /// In en, this message translates to:
  /// **'This move lays a piece on the highlighted cells: with it there, the other pieces can still fill the shape.'**
  String get inlayHintPlace;

  /// No description provided for @inlayHintBack.
  ///
  /// In en, this message translates to:
  /// **'The highlighted piece is in the way: the other pieces can\'t fill the shape around it, so this move puts it back in the tray.'**
  String get inlayHintBack;

  /// No description provided for @inlayFlip.
  ///
  /// In en, this message translates to:
  /// **'Flip'**
  String get inlayFlip;

  /// No description provided for @inlayNoRoom.
  ///
  /// In en, this message translates to:
  /// **'No room to turn it here'**
  String get inlayNoRoom;

  /// No description provided for @tutInlay1.
  ///
  /// In en, this message translates to:
  /// **'Drag each piece from the tray onto the shape. It snaps to the cells. Cover the whole shape with the pieces.'**
  String get tutInlay1;

  /// No description provided for @tutInlay2.
  ///
  /// In en, this message translates to:
  /// **'Tap a piece to turn it a quarter, in the tray or on the board. Turn these pieces so they fit.'**
  String get tutInlay2;

  /// No description provided for @tutInlay3.
  ///
  /// In en, this message translates to:
  /// **'The bar on the board leaves no room for the other pieces. Drag a laid piece to move it, or drag it off the shape to put it back in the tray.'**
  String get tutInlay3;

  /// No description provided for @tutInlay4.
  ///
  /// In en, this message translates to:
  /// **'On hard boards a piece can also be flipped over. Touch a piece, then tap Flip (on a computer, right-click it). One piece here only fits flipped.'**
  String get tutInlay4;

  /// No description provided for @tutInlay5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Any way that fits all the pieces wins.'**
  String get tutInlay5;

  /// No description provided for @tutInlayS1.
  ///
  /// In en, this message translates to:
  /// **'Start where the pieces have the fewest ways in: the corners, narrow arms and small pockets. The cell at the tip of the arm has a single neighbour: find the piece that fits there, and lay it first.'**
  String get tutInlayS1;

  /// No description provided for @tutInlayS2.
  ///
  /// In en, this message translates to:
  /// **'Lay the biggest and most awkward pieces first, while there is still room for them; small pieces fill the last gaps. Watch for pockets: a gap smaller than every piece left means a piece must move. On hard boards some pieces only fit flipped.'**
  String get tutInlayS2;

  /// No description provided for @skylineName.
  ///
  /// In en, this message translates to:
  /// **'Skyline'**
  String get skylineName;

  /// No description provided for @skylineTagline.
  ///
  /// In en, this message translates to:
  /// **'How many towers can you see from each side?'**
  String get skylineTagline;

  /// No description provided for @skylineRules.
  ///
  /// In en, this message translates to:
  /// **'• Put a tower in every cell, 1 to N floors tall (N = grid size).\n• Every row and column holds each height exactly once.\n• A number outside the grid tells how many towers you can see from there, looking along its row or column: a tower hides every shorter one behind it.\n\nPick a height in the palette and tap cells to place it, or tap a cell first and then a height. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get skylineRules;

  /// No description provided for @tutSkyline1.
  ///
  /// In en, this message translates to:
  /// **'Build a skyline: every row and column holds one tower of each height from 1 to 4. One is missing here: pick its height in the palette, then tap the empty cell.'**
  String get tutSkyline1;

  /// No description provided for @tutSkyline2.
  ///
  /// In en, this message translates to:
  /// **'A clue counts the towers you can see from its side: each tower hides the shorter ones behind it. The clue left of the top row says 2. Fill the empty cells so that only two towers show from there.'**
  String get tutSkyline2;

  /// No description provided for @tutSkyline3.
  ///
  /// In en, this message translates to:
  /// **'A 1 means the tallest tower stands right at the clue and hides all the rest. A 4 means every tower is in sight, so they climb 1, 2, 3, 4. Fill the row.'**
  String get tutSkyline3;

  /// No description provided for @tutSkyline4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Note the heights a cell can still hold with the pencil, and let the clues narrow them down.'**
  String get tutSkyline4;

  /// No description provided for @tutSkylineS1.
  ///
  /// In en, this message translates to:
  /// **'The tallest tower hides everything behind it, so a 3 keeps it out of the first two cells. In general, a big clue needs short towers near it: next to a 3 on a board of 5, at most 3 floors.'**
  String get tutSkylineS1;

  /// No description provided for @tutSkylineS2.
  ///
  /// In en, this message translates to:
  /// **'Stuck? Take a row or column with clues and go through every way to fill it that fits your notes and its clues. A height that never lands in a cell can be crossed off there.'**
  String get tutSkylineS2;

  /// No description provided for @tutSkylineS3.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three heights and follow on; if that runs into a contradiction, cross the height off.'**
  String get tutSkylineS3;

  /// No description provided for @exLatinNaked.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every other number is ruled out there.'**
  String exLatinNaked(Object cell, Object value);

  /// No description provided for @exLatinHiddenRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in row {row}.'**
  String exLatinHiddenRow(Object cell, Object value, Object row);

  /// No description provided for @exLatinHiddenCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in column {col}.'**
  String exLatinHiddenCol(Object cell, Object value, Object col);

  /// No description provided for @exLatinPairRow.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} can only hold {v1} and {v2}, so those numbers are ruled out in the rest of row {row}.'**
  String exLatinPairRow(Object a, Object b, Object v1, Object v2, Object row);

  /// No description provided for @exLatinPairCol.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} can only hold {v1} and {v2}, so those numbers are ruled out in the rest of column {col}.'**
  String exLatinPairCol(Object a, Object b, Object v1, Object v2, Object col);

  /// No description provided for @exLatinFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no number is left for {cell}.'**
  String exLatinFailEmpty(Object cell);

  /// No description provided for @exLatinFailNoPlaceRow.
  ///
  /// In en, this message translates to:
  /// **'But then {value} has no place left in row {row}.'**
  String exLatinFailNoPlaceRow(Object value, Object row);

  /// No description provided for @exLatinFailNoPlaceCol.
  ///
  /// In en, this message translates to:
  /// **'But then {value} has no place left in column {col}.'**
  String exLatinFailNoPlaceCol(Object value, Object col);

  /// No description provided for @exSkylineBound.
  ///
  /// In en, this message translates to:
  /// **'The {clue} at {side} needs that many towers in sight, so {cell} can be at most {max}.'**
  String exSkylineBound(Object clue, Object side, Object cell, Object max);

  /// No description provided for @exSkylineTallest.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: the 1 at {side} sees only the tallest tower.'**
  String exSkylineTallest(Object cell, Object value, Object side);

  /// No description provided for @exSkylineLineRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: no way to fill row {row} that matches its clues puts it there.'**
  String exSkylineLineRow(Object cell, Object value, Object row);

  /// No description provided for @exSkylineLineCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: no way to fill column {col} that matches its clues puts it there.'**
  String exSkylineLineCol(Object cell, Object value, Object col);

  /// No description provided for @exSkylineFailRow.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can\'t be filled to match its clues.'**
  String exSkylineFailRow(Object row);

  /// No description provided for @exSkylineFailCol.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can\'t be filled to match its clues.'**
  String exSkylineFailCol(Object col);

  /// No description provided for @famLatin.
  ///
  /// In en, this message translates to:
  /// **'Latin squares'**
  String get famLatin;

  /// No description provided for @famLatinAbout.
  ///
  /// In en, this message translates to:
  /// **'Every row and column holds each number once, and the clues tell you more'**
  String get famLatinAbout;

  /// No description provided for @cagesName.
  ///
  /// In en, this message translates to:
  /// **'Cages'**
  String get cagesName;

  /// No description provided for @cagesTagline.
  ///
  /// In en, this message translates to:
  /// **'Add, take away, multiply and divide to fill each cage'**
  String get cagesTagline;

  /// No description provided for @cagesRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill the grid with the numbers 1 to N (N = grid size), each once in every row and column.\n• Thick outlines split the grid into cages. The numbers in a cage make the clue in its corner with the sign shown: added up (+), multiplied (×), or, in a cage of two cells, the bigger minus the smaller (−) or the bigger divided by the smaller (÷). A cage of one cell simply holds its number.\n• A number may repeat in a cage, as long as not in the same row or column.\n\nPick a number in the palette and tap cells to place it, or tap a cell first and then a number. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get cagesRules;

  /// No description provided for @tutCages1.
  ///
  /// In en, this message translates to:
  /// **'Every row and column holds 1 to 4 once. The outlines group cells into cages, and the numbers in a cage make its clue: in a 7+ cage they add up to 7. Fill the empty cells.'**
  String get tutCages1;

  /// No description provided for @tutCages2.
  ///
  /// In en, this message translates to:
  /// **'In a cage of two cells, − is the bigger number minus the smaller, and ÷ the bigger divided by the smaller; either cell can hold the bigger one. Fill the top two rows.'**
  String get tutCages2;

  /// No description provided for @tutCages3.
  ///
  /// In en, this message translates to:
  /// **'× multiplies. A number may repeat in a cage as long as it\'s not twice in a row or column, like 1 × 2 × 1 for a 2×. Rows and columns alone allow two ways here: let the cages pick one.'**
  String get tutCages3;

  /// No description provided for @tutCages4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Start with the cages that can be made in few ways, note what a cell can still hold with the pencil, and let rows and columns narrow it down.'**
  String get tutCages4;

  /// No description provided for @tutCagesS1.
  ///
  /// In en, this message translates to:
  /// **'Go through the ways to make a cage. Two cells making 3+ can only be 1 and 2; a 4− on a board of 5 is 1 and 5. A number that no way puts into a cell can be crossed off there.'**
  String get tutCagesS1;

  /// No description provided for @tutCagesS2.
  ///
  /// In en, this message translates to:
  /// **'If every way to fill a cage puts some number into its cells of one row, no other cell of that row can have it. A 2÷ in a row on a board of 5 is 1 and 2 or 2 and 4: a 2 either way. And when two cells of a row can only hold the same two numbers, those two are theirs.'**
  String get tutCagesS2;

  /// No description provided for @tutCagesS3.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three numbers and follow on; if that runs into a contradiction, cross the number off.'**
  String get tutCagesS3;

  /// No description provided for @exCagesSingle.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: its cage is that one cell.'**
  String exCagesSingle(Object cell, Object value);

  /// No description provided for @exCagesCombo.
  ///
  /// In en, this message translates to:
  /// **'No way to fill the {clue} cage at {cage} puts {values} into {cell}.'**
  String exCagesCombo(Object clue, Object cage, Object values, Object cell);

  /// No description provided for @exCagesRequiredRow.
  ///
  /// In en, this message translates to:
  /// **'Every way to fill the {clue} cage at {cage} puts {values} into its cells in row {row}, so not into {cell}.'**
  String exCagesRequiredRow(Object clue, Object cage, Object values, Object row, Object cell);

  /// No description provided for @exCagesRequiredCol.
  ///
  /// In en, this message translates to:
  /// **'Every way to fill the {clue} cage at {cage} puts {values} into its cells in column {col}, so not into {cell}.'**
  String exCagesRequiredCol(Object clue, Object cage, Object values, Object col, Object cell);

  /// No description provided for @exCagesFail.
  ///
  /// In en, this message translates to:
  /// **'But then the {clue} cage at {cage} can\'t be filled.'**
  String exCagesFail(Object clue, Object cage);

  /// No description provided for @signsName.
  ///
  /// In en, this message translates to:
  /// **'Signs'**
  String get signsName;

  /// No description provided for @signsTagline.
  ///
  /// In en, this message translates to:
  /// **'Follow the signs: which number is bigger?'**
  String get signsTagline;

  /// No description provided for @signsRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill the grid with the numbers 1 to N (N = grid size), each once in every row and column.\n• A sign between two neighbouring cells points at the smaller number, like 2 < 3: its open side faces the bigger one. Signs work along rows and down columns.\n• A few numbers may be given.\n\nPick a number in the palette and tap cells to place it, or tap a cell first and then a number. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get signsRules;

  /// No description provided for @tutSigns1.
  ///
  /// In en, this message translates to:
  /// **'Every row and column holds 1 to 4 once. A sign between two cells points at the smaller number, like 1 < 2, and works up and down too. Rows and columns alone allow two ways here: let the signs pick one.'**
  String get tutSigns1;

  /// No description provided for @tutSigns2.
  ///
  /// In en, this message translates to:
  /// **'Signs can form a chain: every cell of the third row is bigger than the next. The first one has three smaller cells after it, so it must be 4, and the last must be 1. Fill the bottom two rows.'**
  String get tutSigns2;

  /// No description provided for @tutSigns3.
  ///
  /// In en, this message translates to:
  /// **'The second cell of the second row is bigger than both its neighbours. They need two different smaller numbers, so it can\'t be 1 or 2. Fill the top two rows.'**
  String get tutSigns3;

  /// No description provided for @tutSigns4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Start where signs bunch up or a number is given, note what a cell can still hold with the pencil, and let rows and columns narrow it down.'**
  String get tutSigns4;

  /// No description provided for @tutSignsS1.
  ///
  /// In en, this message translates to:
  /// **'Follow the signs. A cell smaller than its neighbour can\'t reach the biggest number the neighbour can still hold, and a bigger one can\'t go down to its smallest. Along a chain a < b < c the first is at most N − 2. Cross off what the signs rule out.'**
  String get tutSignsS1;

  /// No description provided for @tutSignsS2.
  ///
  /// In en, this message translates to:
  /// **'A cell bigger than both its neighbours in a row needs two different numbers below it, so it is at least 3; a run of signs counts the same way. And when two cells of a row can only hold the same two numbers, those two are theirs.'**
  String get tutSignsS2;

  /// No description provided for @tutSignsS3.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three numbers and follow on; if that runs into a contradiction, cross the number off.'**
  String get tutSignsS3;

  /// No description provided for @exSignsLess.
  ///
  /// In en, this message translates to:
  /// **'{cell} is smaller than {other}, which is at most {limit}, so {cell} can\'t be {values}.'**
  String exSignsLess(Object cell, Object other, Object limit, Object values);

  /// No description provided for @exSignsMore.
  ///
  /// In en, this message translates to:
  /// **'{cell} is bigger than {other}, which is at least {limit}, so {cell} can\'t be {values}.'**
  String exSignsMore(Object cell, Object other, Object limit, Object values);

  /// No description provided for @exSignsBelowRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} is smaller than each of {cells}, all in row {row}: they need different numbers bigger than it, so {cell} can\'t be {values}.'**
  String exSignsBelowRow(Object cell, Object cells, Object row, Object values);

  /// No description provided for @exSignsBelowCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} is smaller than each of {cells}, all in column {col}: they need different numbers bigger than it, so {cell} can\'t be {values}.'**
  String exSignsBelowCol(Object cell, Object cells, Object col, Object values);

  /// No description provided for @exSignsAboveRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} is bigger than each of {cells}, all in row {row}: they need different numbers smaller than it, so {cell} can\'t be {values}.'**
  String exSignsAboveRow(Object cell, Object cells, Object row, Object values);

  /// No description provided for @exSignsAboveCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} is bigger than each of {cells}, all in column {col}: they need different numbers smaller than it, so {cell} can\'t be {values}.'**
  String exSignsAboveCol(Object cell, Object cells, Object col, Object values);

  /// No description provided for @dotsName.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get dotsName;

  /// No description provided for @dotsTagline.
  ///
  /// In en, this message translates to:
  /// **'One apart, double, or no dot at all'**
  String get dotsTagline;

  /// No description provided for @dotsRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill the grid with the numbers 1 to N (N = grid size), each once in every row and column.\n• A hollow dot between two neighbouring cells: their numbers are one apart, like 3 and 4.\n• A filled dot: one number is double the other, like 3 and 6.\n• Every such pair has its dot, so NO DOT is a clue too: the two numbers are neither one apart nor double. Next to a 4 without a dot there is never a 2, 3, 5 or 8.\n• 1 and 2 are both one apart and double, so between them the dot can be of either kind.\n• A few numbers may be given.\n\nPick a number in the palette and tap cells to place it, or tap a cell first and then a number. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get dotsRules;

  /// No description provided for @tutDots1.
  ///
  /// In en, this message translates to:
  /// **'Every row and column holds 1 to 4 once. A hollow dot between two cells means their numbers are one apart: next to a 3 it takes a 2 or a 4, never a 1. (Filled dots come next.) Fill the empty cells with 1 and 2.'**
  String get tutDots1;

  /// No description provided for @tutDots2.
  ///
  /// In en, this message translates to:
  /// **'A filled dot means one number is double the other. Next to a 4 it takes a 2 (or an 8 on a big board), never a 3. A hollow dot next to the 4 takes the 3. Fill the empty cells with 2 and 3.'**
  String get tutDots2;

  /// No description provided for @tutDots3.
  ///
  /// In en, this message translates to:
  /// **'Easy to miss: no dot is a clue too! Every pair that is one apart or double has its dot, so cells without one are neither. Look at the empty cells next to a 1 with no dot between them: a 2 would need a dot, so it\'s 4. The dots you see can\'t settle this board, only the missing ones do.'**
  String get tutDots3;

  /// No description provided for @tutDots4.
  ///
  /// In en, this message translates to:
  /// **'1 and 2 are one apart and also double, so the dot between them can be hollow or filled, and it doesn\'t tell you which is which. Let the other neighbours decide.'**
  String get tutDots4;

  /// No description provided for @tutDots5.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Start at the given numbers and check all four sides of each: which have a hollow dot, which a filled one, and which none? Filled dots are picky: on this board a 5 never has one. Note with the pencil what a cell can still hold.'**
  String get tutDots5;

  /// No description provided for @tutDotsS1.
  ///
  /// In en, this message translates to:
  /// **'Look for runs: three or more cells of one row or column joined by dots. Their numbers all differ, so two hollow dots in a row mean three numbers counting up or down, and the middle one is never 1 or N. Two filled dots make 1-2-4 or 2-4-8. Go through the ways to fill the run and cross off what none of them uses.'**
  String get tutDotsS1;

  /// No description provided for @tutDotsS2.
  ///
  /// In en, this message translates to:
  /// **'Use missing dots even before a number is known. If a cell can only be 3 or 4 and there is no dot to its neighbour, the neighbour can\'t be 2, 3 or 4: each of them would need a dot, or repeat the number, next to both 3 and 4. And when two cells of a row can only hold the same two numbers, those two are theirs.'**
  String get tutDotsS2;

  /// No description provided for @tutDotsS3.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three numbers and follow the dots, and the missing dots, around it; if that runs into a contradiction, cross the number off.'**
  String get tutDotsS3;

  /// No description provided for @exDotsHollowOne.
  ///
  /// In en, this message translates to:
  /// **'{other} is {number}, and the dot between it and {cell} is hollow (one apart), so {cell} can\'t be {values}.'**
  String exDotsHollowOne(Object cell, Object other, Object number, Object values);

  /// No description provided for @exDotsHollowSome.
  ///
  /// In en, this message translates to:
  /// **'{other} can only be {numbers}, and the dot between it and {cell} is hollow (one apart), so {cell} can\'t be {values}.'**
  String exDotsHollowSome(Object cell, Object other, Object numbers, Object values);

  /// No description provided for @exDotsFilledOne.
  ///
  /// In en, this message translates to:
  /// **'{other} is {number}, and the dot between it and {cell} is filled (one is double the other), so {cell} can\'t be {values}.'**
  String exDotsFilledOne(Object cell, Object other, Object number, Object values);

  /// No description provided for @exDotsFilledSome.
  ///
  /// In en, this message translates to:
  /// **'{other} can only be {numbers}, and the dot between it and {cell} is filled (one is double the other), so {cell} can\'t be {values}.'**
  String exDotsFilledSome(Object cell, Object other, Object numbers, Object values);

  /// No description provided for @exDotsFilledAny.
  ///
  /// In en, this message translates to:
  /// **'The dot between {cell} and {other} is filled, so one is double the other. {cell} can\'t be {values}: no number on this board is its double or half.'**
  String exDotsFilledAny(Object cell, Object other, Object values);

  /// No description provided for @exDotsNone.
  ///
  /// In en, this message translates to:
  /// **'{other} is {number}, and there is no dot between it and {cell}. Numbers one apart, double or half would need a dot, so {cell} can\'t be {values}.'**
  String exDotsNone(Object cell, Object other, Object number, Object values);

  /// No description provided for @exDotsBare.
  ///
  /// In en, this message translates to:
  /// **'There is no dot between {cell} and {other}, which can only be {numbers}. {cell} can\'t be {values}: next to each of those it would need a dot or be the same number.'**
  String exDotsBare(Object cell, Object other, Object numbers, Object values);

  /// No description provided for @exDotsRunRow.
  ///
  /// In en, this message translates to:
  /// **'{cells} are joined by dots in row {row}, and their numbers all differ. No way to fill them puts {values} in {cell}.'**
  String exDotsRunRow(Object cell, Object cells, Object row, Object values);

  /// No description provided for @exDotsRunCol.
  ///
  /// In en, this message translates to:
  /// **'{cells} are joined by dots in column {col}, and their numbers all differ. No way to fill them puts {values} in {cell}.'**
  String exDotsRunCol(Object cell, Object cells, Object col, Object values);

  /// No description provided for @soloName.
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get soloName;

  /// No description provided for @soloTagline.
  ///
  /// In en, this message translates to:
  /// **'Shade the repeats until every number stands alone'**
  String get soloTagline;

  /// No description provided for @soloRules.
  ///
  /// In en, this message translates to:
  /// **'• Every cell holds a number. Shade some of them so that no number shows twice in a row or column.\n• Shaded cells never touch side by side.\n• The cells left form one connected area.\n• Only shade a number that still shows, unshaded, somewhere in its row or column.\n\nTap a cell to cycle: shaded → circled (your \"this one stays\" note) → empty. Long-press / right-click cycles back. Circles are optional: the puzzle is done once the right numbers are shaded.'**
  String get soloRules;

  /// No description provided for @tutSolo1.
  ///
  /// In en, this message translates to:
  /// **'Shade numbers so that none shows twice in a row or column. Shaded cells never touch side by side, and the cells left stay in one piece. Only shade a number that repeats. Tap a cell to shade it.'**
  String get tutSolo1;

  /// No description provided for @tutSolo2.
  ///
  /// In en, this message translates to:
  /// **'Shaded cells never touch, so the numbers next to a shaded cell stay. The top-left 1 is shaded: tap the highlighted numbers twice to circle them (your note that they stay), then finish the board.'**
  String get tutSolo2;

  /// No description provided for @tutSolo3.
  ///
  /// In en, this message translates to:
  /// **'Two equal numbers with one cell between them: one of them is shaded, and either one would touch the middle cell, so the middle number stays. Circle the highlighted 1, then finish the board.'**
  String get tutSolo3;

  /// No description provided for @tutSolo4.
  ///
  /// In en, this message translates to:
  /// **'The cells left must form one piece. Once the 1 next to the top-left 1 is shaded, the 2 below it is that corner\'s only way out, so it stays. Finish the board.'**
  String get tutSolo4;

  /// No description provided for @tutSolo5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with numbers that show only once in their row and column, and with equal numbers close together.'**
  String get tutSolo5;

  /// No description provided for @tutSoloS1.
  ///
  /// In en, this message translates to:
  /// **'Two equal numbers side by side can\'t both be shaded, so one of them stays, and every other copy of that number in their row or column is shaded. The top row has two 4s side by side: shade the highlighted 4.'**
  String get tutSoloS1;

  /// No description provided for @tutSoloS2.
  ///
  /// In en, this message translates to:
  /// **'Keep the cells left in one piece: if shading a cell would cut them in two, with numbers that stay on both sides, that cell stays. Watch for shaded cells lining up diagonally toward an edge.'**
  String get tutSoloS2;

  /// No description provided for @tutSoloS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a number and follow on: if two equal numbers end up left in one line, or some cells get cut off, that number stays.'**
  String get tutSoloS3;

  /// No description provided for @exSoloSupposeShade.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were shaded.'**
  String exSoloSupposeShade(Object cell);

  /// No description provided for @exSoloSupposeKeep.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} stayed.'**
  String exSoloSupposeKeep(Object cell);

  /// No description provided for @exSoloRefutedShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: shading it leads to a contradiction.'**
  String exSoloRefutedShade(Object cell);

  /// No description provided for @exSoloRefutedKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: keeping it leads to a contradiction.'**
  String exSoloRefutedKeep(Object cell);

  /// No description provided for @exSoloUnique.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: its {digit} shows nowhere else in its row or column.'**
  String exSoloUnique(Object cell, int digit);

  /// No description provided for @exSoloLastCopy.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: every other {digit} in its row and column is shaded, and a shaded number must still show somewhere.'**
  String exSoloLastCopy(Object cell, int digit);

  /// No description provided for @exSoloTwiceRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the {digit} at {other} stays in row {row}.'**
  String exSoloTwiceRow(Object cell, Object other, int digit, Object row);

  /// No description provided for @exSoloTwiceCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the {digit} at {other} stays in column {col}.'**
  String exSoloTwiceCol(Object cell, Object other, int digit, Object col);

  /// No description provided for @exSoloTouch.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: it touches the shaded {other}.'**
  String exSoloTouch(Object cell, Object other);

  /// No description provided for @exSoloShows.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: {other} is shaded, and its {digit} must still show in its row or column.'**
  String exSoloShows(Object cell, Object other, int digit);

  /// No description provided for @exSoloBetween.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: one of the {digit}s at {a} and {b} is shaded, and both touch it.'**
  String exSoloBetween(Object cell, Object a, Object b, int digit);

  /// No description provided for @exSoloPair.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the {digit}s at {a} and {b} sit side by side, so one of them stays.'**
  String exSoloPair(Object cell, Object a, Object b, int digit);

  /// No description provided for @exSoloWalled.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: it is the last way out for {other}.'**
  String exSoloWalled(Object cell, Object other);

  /// No description provided for @exSoloCut.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: shading it would cut the cells left in two.'**
  String exSoloCut(Object cell);

  /// No description provided for @exSoloFailTwice.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} both keep a {digit} in one line.'**
  String exSoloFailTwice(Object a, Object b, int digit);

  /// No description provided for @exSoloFailTouch.
  ///
  /// In en, this message translates to:
  /// **'But then the shaded cells {a} and {b} touch.'**
  String exSoloFailTouch(Object a, Object b);

  /// No description provided for @exSoloFailLonely.
  ///
  /// In en, this message translates to:
  /// **'But then the {digit} at {a} is shaded and shows nowhere else in its row or column.'**
  String exSoloFailLonely(Object a, int digit);

  /// No description provided for @exSoloFailWalled.
  ///
  /// In en, this message translates to:
  /// **'But then {a} is walled in.'**
  String exSoloFailWalled(Object a);

  /// No description provided for @exSoloFailApart.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} are cut off from each other.'**
  String exSoloFailApart(Object a, Object b);

  /// No description provided for @dominoName.
  ///
  /// In en, this message translates to:
  /// **'Dominoes'**
  String get dominoName;

  /// No description provided for @dominoTagline.
  ///
  /// In en, this message translates to:
  /// **'Find where every domino of the set lies'**
  String get dominoTagline;

  /// No description provided for @dominoRules.
  ///
  /// In en, this message translates to:
  /// **'• The grid is a full set of dominoes with the outlines rubbed off: every pair of numbers, from 0–0 up to the highest double, is on exactly one domino.\n• Split the grid into dominoes of two neighbouring cells, so that every pair shows up once.\n\nTap the line between two cells to join them into a domino; tap again for a cross (your \"no domino here\" note) and once more to clear it. Drag across cells to lay dominoes along the way. A new domino takes its cells away from the dominoes that had them.'**
  String get dominoRules;

  /// No description provided for @tutDomino1.
  ///
  /// In en, this message translates to:
  /// **'The grid is a set of dominoes with the outlines rubbed off, and every pair of numbers is on exactly one domino. This small set has 0–0, 0–1 and 1–1. Join two neighbouring cells by tapping the line between them, or drag from one cell to the other.'**
  String get tutDomino1;

  /// No description provided for @tutDomino2.
  ///
  /// In en, this message translates to:
  /// **'A pair of numbers that sits side by side in only one place must be a domino there. The highlighted 0 and 0 are the only two 0s next to each other: join them, then finish the board.'**
  String get tutDomino2;

  /// No description provided for @tutDomino3.
  ///
  /// In en, this message translates to:
  /// **'Every cell is in a domino. The 2–2 is placed, so the highlighted 0 has only one neighbour left to pair with. Join them, then finish the board.'**
  String get tutDomino3;

  /// No description provided for @tutDomino4.
  ///
  /// In en, this message translates to:
  /// **'Every pair is used once. The 2–3 domino is placed already, so the two other 2–3s in the top corner can\'t be dominoes: tap the line between each of them twice to cross it out. Then see which neighbour the corner 2 has left, and finish the board.'**
  String get tutDomino4;

  /// No description provided for @tutDomino5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with pairs that fit in one place only, and with cells that have one neighbour left. Cross out the places of every pair you have placed.'**
  String get tutDomino5;

  /// No description provided for @tutDominoS1.
  ///
  /// In en, this message translates to:
  /// **'When every place left for a pair covers the same cell, that cell belongs to that pair, so it can\'t pair with any other neighbour. Every place left for the 3–3 covers the highlighted cell: cross out its other neighbours, then finish the board.'**
  String get tutDominoS1;

  /// No description provided for @tutDominoS2.
  ///
  /// In en, this message translates to:
  /// **'When every domino a cell can be in is the same pair, that pair lies at this cell, so cross out its places elsewhere. The highlighted 3 can only be in a 1–3, either way: cross out the other 1–3s.'**
  String get tutDominoS2;

  /// No description provided for @tutDominoS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. Watch for open cells walled into a group of an odd size: dominoes can\'t fill it. When stuck, try a domino and follow on: if a cell or a pair ends up with no place, or an odd group appears, that domino is wrong.'**
  String get tutDominoS3;

  /// No description provided for @exDominoOnlySpot.
  ///
  /// In en, this message translates to:
  /// **'{a}–{b} fits only at {link}, so that is a domino.'**
  String exDominoOnlySpot(Object a, Object b, Object link);

  /// No description provided for @exDominoOnlyWay.
  ///
  /// In en, this message translates to:
  /// **'{cell} has one neighbour left to pair with, so {link} is a domino.'**
  String exDominoOnlyWay(Object cell, Object link);

  /// No description provided for @exDominoCovered.
  ///
  /// In en, this message translates to:
  /// **'{cell} is in a domino already, so {link} is not one.'**
  String exDominoCovered(Object cell, Object link);

  /// No description provided for @exDominoUsed.
  ///
  /// In en, this message translates to:
  /// **'{a}–{b} lies at {placed}, so {link} is not a domino.'**
  String exDominoUsed(Object a, Object b, Object placed, Object link);

  /// No description provided for @exDominoPairAtCell.
  ///
  /// In en, this message translates to:
  /// **'Every place left for {a}–{b} covers {cell}, so {cell} belongs to it and {link} is not a domino.'**
  String exDominoPairAtCell(Object a, Object b, Object cell, Object link);

  /// No description provided for @exDominoCellOnePair.
  ///
  /// In en, this message translates to:
  /// **'{cell} can only be in a {a}–{b}, so that domino lies at {cell} and {link} is not one.'**
  String exDominoCellOnePair(Object a, Object b, Object cell, Object link);

  /// No description provided for @exDominoFailCell.
  ///
  /// In en, this message translates to:
  /// **'But then no domino can cover {cell}.'**
  String exDominoFailCell(Object cell);

  /// No description provided for @exDominoFailPair.
  ///
  /// In en, this message translates to:
  /// **'But then {a}–{b} has no place left.'**
  String exDominoFailPair(Object a, Object b);

  /// No description provided for @exDominoFailCellTwice.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} is in two dominoes.'**
  String exDominoFailCellTwice(Object cell);

  /// No description provided for @exDominoFailPairTwice.
  ///
  /// In en, this message translates to:
  /// **'But then {a}–{b} is placed twice.'**
  String exDominoFailPairTwice(Object a, Object b);

  /// No description provided for @exDominoFailOdd.
  ///
  /// In en, this message translates to:
  /// **'But then the open cells with {cell} are walled in as a group of {count, plural, =1{1 cell} other{{count} cells}}, an odd number, which dominoes can\'t fill.'**
  String exDominoFailOdd(Object cell, int count);

  /// No description provided for @exDominoSupposeLine.
  ///
  /// In en, this message translates to:
  /// **'Suppose {link} were a domino.'**
  String exDominoSupposeLine(Object link);

  /// No description provided for @exDominoSupposeCross.
  ///
  /// In en, this message translates to:
  /// **'Suppose {link} were not a domino.'**
  String exDominoSupposeCross(Object link);

  /// No description provided for @exDominoRefutedLine.
  ///
  /// In en, this message translates to:
  /// **'{link} is not a domino: making it one leads to a contradiction.'**
  String exDominoRefutedLine(Object link);

  /// No description provided for @exDominoRefutedCross.
  ///
  /// In en, this message translates to:
  /// **'{link} is a domino: leaving it out leads to a contradiction.'**
  String exDominoRefutedCross(Object link);

  /// No description provided for @tagShips.
  ///
  /// In en, this message translates to:
  /// **'ships, boats, fleet, sea, navy, hidden'**
  String get tagShips;

  /// No description provided for @fleetName.
  ///
  /// In en, this message translates to:
  /// **'Fleet'**
  String get fleetName;

  /// No description provided for @fleetTagline.
  ///
  /// In en, this message translates to:
  /// **'Find the hidden ships from the counts at the edge'**
  String get fleetTagline;

  /// No description provided for @fleetRules.
  ///
  /// In en, this message translates to:
  /// **'• A fleet of ships hides in the grid; the ships it has are shown below the grid. Each ship is a straight line of cells, across or down.\n• Ships never touch each other, not even diagonally.\n• The numbers outside the grid tell how many ship cells each row and column holds.\n• Some cells are shown from the start: water, or a piece of a ship. A rounded end shows where its ship ends, a square piece sits in the middle of a ship, and a round piece is a whole ship of one cell.\n\nTap a cell to cycle: ship → water (your \"no ship here\" note) → empty. Right-click cycles back. Slide across cells to mark them all in one go. A long press puts water on every cell where the placed ships leave no room for another. Water is optional: the puzzle is done once every ship is in place. Ships you finish fade in the list below the grid once water or the edge closes them in.'**
  String get fleetRules;

  /// No description provided for @tutFleet1.
  ///
  /// In en, this message translates to:
  /// **'A fleet of ships hides in the grid, and the list below it shows its ships. The numbers outside tell how many ship cells each row and column holds. Here the fleet is three ships of one cell. Tap a cell to put a ship there, tap again for water.'**
  String get tutFleet1;

  /// No description provided for @tutFleet2.
  ///
  /// In en, this message translates to:
  /// **'Ships are straight lines of cells, and they never touch, not even diagonally. The bottom row needs two ship cells, but this fleet has no ship of two cells, so they are two separate ships with a gap between them. Finish the board.'**
  String get tutFleet2;

  /// No description provided for @tutFleet3.
  ///
  /// In en, this message translates to:
  /// **'Some pieces are shown from the start. A rounded end means its ship goes on the other way: the piece in the corner is rounded at the top, so the cell below it is a ship too. Finish the board.'**
  String get tutFleet3;

  /// No description provided for @tutFleet4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with rows and columns whose count is zero or full, put water around the ships you know, and keep an eye on which ships are still missing.'**
  String get tutFleet4;

  /// No description provided for @tutFleetS1.
  ///
  /// In en, this message translates to:
  /// **'Look for where the missing ships still fit. A cell no missing ship can pass through is water, and when the longest missing ship has only a few places left, the cells they all share are ship. Count the places in the rows and columns with room for it.'**
  String get tutFleetS1;

  /// No description provided for @tutFleetS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board: some counts are hidden. When stuck, suppose a cell is a ship and follow on: if a row overflows, ships touch or a ship has nowhere to go, that cell is water.'**
  String get tutFleetS2;

  /// No description provided for @exFleetSupposeShip.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were part of a ship.'**
  String exFleetSupposeShip(Object cell);

  /// No description provided for @exFleetSupposeWater.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were water.'**
  String exFleetSupposeWater(Object cell);

  /// No description provided for @exFleetRefutedShip.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: a ship there leads to a contradiction.'**
  String exFleetRefutedShip(Object cell);

  /// No description provided for @exFleetRefutedWater.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: water there leads to a contradiction.'**
  String exFleetRefutedWater(Object cell);

  /// No description provided for @exFleetPieceShip.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: the piece at {other} goes on that way.'**
  String exFleetPieceShip(Object cell, Object other);

  /// No description provided for @exFleetPieceWater.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: the piece at {other} ends on that side.'**
  String exFleetPieceWater(Object cell, Object other);

  /// No description provided for @exFleetMiddle.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: the middle piece at {other} can\'t run the other way.'**
  String exFleetMiddle(Object cell, Object other);

  /// No description provided for @exFleetDiagonal.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: it touches the ship at {other} diagonally.'**
  String exFleetDiagonal(Object cell, Object other);

  /// No description provided for @exFleetRowDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: row {row} already has {count, plural, =1{its ship cell} other{all its {count} ship cells}}.'**
  String exFleetRowDone(Object cell, Object row, int count);

  /// No description provided for @exFleetColDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: column {col} already has {count, plural, =1{its ship cell} other{all its {count} ship cells}}.'**
  String exFleetColDone(Object cell, Object col, int count);

  /// No description provided for @exFleetRowNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: row {row} needs {count, plural, =1{a ship cell} other{{count} ship cells}}, and only that many cells are left.'**
  String exFleetRowNeed(Object cell, Object row, int count);

  /// No description provided for @exFleetColNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: column {col} needs {count, plural, =1{a ship cell} other{{count} ship cells}}, and only that many cells are left.'**
  String exFleetColNeed(Object cell, Object col, int count);

  /// No description provided for @exFleetAllFound.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: every ship of the fleet is found.'**
  String exFleetAllFound(Object cell);

  /// No description provided for @exFleetLongest.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: the ship at {other} already has length {length}, as long as the longest ship still missing.'**
  String exFleetLongest(Object cell, Object other, int length);

  /// No description provided for @exFleetTooLong.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: a ship there would be longer than {length}, the length of the longest ship still missing.'**
  String exFleetTooLong(Object cell, int length);

  /// No description provided for @exFleetNoFit.
  ///
  /// In en, this message translates to:
  /// **'{cell} is water: none of the missing ships fits through it.'**
  String exFleetNoFit(Object cell);

  /// No description provided for @exFleetExtend.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: every ship that fits through {other} covers it.'**
  String exFleetExtend(Object cell, Object other);

  /// No description provided for @exFleetMustCover.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: every place left for the missing ship of length {length} covers it.'**
  String exFleetMustCover(Object cell, int length);

  /// No description provided for @exFleetOnlySpots.
  ///
  /// In en, this message translates to:
  /// **'{cell} is part of a ship: the ships of length {length} have just enough places left.'**
  String exFleetOnlySpots(Object cell, int length);

  /// No description provided for @exFleetFailTouch.
  ///
  /// In en, this message translates to:
  /// **'But then the ships at {a} and {b} touch.'**
  String exFleetFailTouch(Object a, Object b);

  /// No description provided for @exFleetFailRowMany.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} has more than {count, plural, =1{one ship cell} other{{count} ship cells}}.'**
  String exFleetFailRowMany(Object row, int count);

  /// No description provided for @exFleetFailColMany.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} has more than {count, plural, =1{one ship cell} other{{count} ship cells}}.'**
  String exFleetFailColMany(Object col, int count);

  /// No description provided for @exFleetFailRowFew.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can\'t get {count, plural, =1{its ship cell} other{its {count} ship cells}}.'**
  String exFleetFailRowFew(Object row, int count);

  /// No description provided for @exFleetFailColFew.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can\'t get {count, plural, =1{its ship cell} other{its {count} ship cells}}.'**
  String exFleetFailColFew(Object col, int count);

  /// No description provided for @exFleetFailPiece.
  ///
  /// In en, this message translates to:
  /// **'But then the piece at {a} doesn\'t fit.'**
  String exFleetFailPiece(Object a);

  /// No description provided for @exFleetFailLong.
  ///
  /// In en, this message translates to:
  /// **'But then the ship at {a} is longer than {length}, the longest ship still missing.'**
  String exFleetFailLong(Object a, int length);

  /// No description provided for @exFleetFailFleet.
  ///
  /// In en, this message translates to:
  /// **'But then there are too many ships of length {length}.'**
  String exFleetFailFleet(int length);

  /// No description provided for @exFleetFailNoRoom.
  ///
  /// In en, this message translates to:
  /// **'But then the ships of length {length} don\'t all fit.'**
  String exFleetFailNoRoom(int length);

  /// No description provided for @exFleetFailStray.
  ///
  /// In en, this message translates to:
  /// **'But then the ship cell {a} can\'t belong to any missing ship.'**
  String exFleetFailStray(Object a);

  /// No description provided for @tagWater.
  ///
  /// In en, this message translates to:
  /// **'water, fill, liquid, pour, level, tank, pool, flood'**
  String get tagWater;

  /// No description provided for @basinsName.
  ///
  /// In en, this message translates to:
  /// **'Basins'**
  String get basinsName;

  /// No description provided for @basinsTagline.
  ///
  /// In en, this message translates to:
  /// **'Fill the basins with level water to match the counts'**
  String get basinsTagline;

  /// No description provided for @basinsRules.
  ///
  /// In en, this message translates to:
  /// **'• The grid is cut into basins. Fill some cells with water.\n• Water settles: in every basin it fills from the bottom up to one level, the same across the whole basin. Every cell of the basin at that height or lower holds water, every cell above it stays dry. A basin may also stay empty or fill to the top.\n• The numbers outside the grid tell how many water cells each row and column holds.\n\nTap a cell to cycle: water → dry (your note) → empty. Right-click cycles back. Slide across cells to fill them all in one go. A long press lets the water settle: it fills every cell of a basin below your water, and marks dry the cells above your dry marks and in rows and columns that have all their water. Dry marks are optional: the puzzle is done once all the water is in place.'**
  String get basinsRules;

  /// No description provided for @tutBasins1.
  ///
  /// In en, this message translates to:
  /// **'The grid is cut into basins, and water settles in each one from the bottom up. The numbers outside tell how many water cells each row and column holds. Column A holds 2, so its basin fills its two lowest cells. Tap a cell to fill it with water, tap again to mark it dry.'**
  String get tutBasins1;

  /// No description provided for @tutBasins2.
  ///
  /// In en, this message translates to:
  /// **'Water lies level across the whole basin: when one cell of a basin holds water, so does every cell of that basin as low or lower. Row 2 needs just one water cell, so the wide basin can\'t reach that high. Finish the board.'**
  String get tutBasins2;

  /// No description provided for @tutBasins3.
  ///
  /// In en, this message translates to:
  /// **'Think ahead: water in a cell fills everything below it in its basin. Once the bottom row is full, column A needs just one more water cell, but water in its top cell would fill two. So the top cell stays dry. Finish the board.'**
  String get tutBasins3;

  /// No description provided for @tutBasins4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with rows and columns that are empty or full, let the water settle, and before you fill a cell, count how much water it brings along.'**
  String get tutBasins4;

  /// No description provided for @tutBasinsS1.
  ///
  /// In en, this message translates to:
  /// **'Water in a row comes in pieces: the cells of one basin in that row fill together. When only some sets of pieces add up to the row\'s count, a piece that is in all of them holds water, and a piece in none of them stays dry.'**
  String get tutBasinsS1;

  /// No description provided for @tutBasinsS2.
  ///
  /// In en, this message translates to:
  /// **'Try every water level of a basin, from empty to full, against the counts of the rows and columns it touches. Cells that come out the same in every level that fits are settled.'**
  String get tutBasinsS2;

  /// No description provided for @tutBasinsS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board: some counts are hidden. When stuck, suppose a cell holds water and let it settle: if a row or column overflows or can\'t reach its count, that cell stays dry.'**
  String get tutBasinsS3;

  /// No description provided for @exBasinsSupposeWater.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} held water.'**
  String exBasinsSupposeWater(Object cell);

  /// No description provided for @exBasinsSupposeDry.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} stayed dry.'**
  String exBasinsSupposeDry(Object cell);

  /// No description provided for @exBasinsRefutedWater.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: water there leads to a contradiction.'**
  String exBasinsRefutedWater(Object cell);

  /// No description provided for @exBasinsRefutedDry.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: leaving it dry leads to a contradiction.'**
  String exBasinsRefutedDry(Object cell);

  /// No description provided for @exBasinsWaterBelow.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: the water at {other} fills its basin up to that height.'**
  String exBasinsWaterBelow(Object cell, Object other);

  /// No description provided for @exBasinsDryAbove.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: {other} in the same basin is dry, so the water stays lower.'**
  String exBasinsDryAbove(Object cell, Object other);

  /// No description provided for @exBasinsRowDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: row {row} already has {count, plural, =1{its water cell} other{all its {count} water cells}}.'**
  String exBasinsRowDone(Object cell, Object row, int count);

  /// No description provided for @exBasinsColDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: column {col} already has {count, plural, =1{its water cell} other{all its {count} water cells}}.'**
  String exBasinsColDone(Object cell, Object col, int count);

  /// No description provided for @exBasinsRowNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: row {row} needs {count, plural, =1{a water cell} other{{count} water cells}}, and only that many cells are left.'**
  String exBasinsRowNeed(Object cell, Object row, int count);

  /// No description provided for @exBasinsColNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: column {col} needs {count, plural, =1{a water cell} other{{count} water cells}}, and only that many cells are left.'**
  String exBasinsColNeed(Object cell, Object col, int count);

  /// No description provided for @exBasinsTooMuchRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: water there would fill {count, plural, =1{a cell} other{{count} cells}} of row {row}, which {need, plural, =0{already has all its water} =1{needs only one more} other{needs only {need} more}}.'**
  String exBasinsTooMuchRow(Object cell, Object row, int count, int need);

  /// No description provided for @exBasinsTooMuchCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: water there would fill {count, plural, =1{a cell} other{{count} cells}} of column {col}, which {need, plural, =0{already has all its water} =1{needs only one more} other{needs only {need} more}}.'**
  String exBasinsTooMuchCol(Object cell, Object col, int count, int need);

  /// No description provided for @exBasinsTooLittleRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: dry, it would keep {count, plural, =1{a cell} other{{count} cells}} of row {row} dry, and the row could no longer reach its count.'**
  String exBasinsTooLittleRow(Object cell, Object row, int count);

  /// No description provided for @exBasinsTooLittleCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: dry, it would keep {count, plural, =1{a cell} other{{count} cells}} of column {col} dry, and the column could no longer reach its count.'**
  String exBasinsTooLittleCol(Object cell, Object col, int count);

  /// No description provided for @exBasinsWaysWater.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: every way to make {count} in row {row} from its basins\' pieces needs this one.'**
  String exBasinsWaysWater(Object cell, Object row, int count);

  /// No description provided for @exBasinsWaysDry.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: no way to make {count} in row {row} from its basins\' pieces uses this one.'**
  String exBasinsWaysDry(Object cell, Object row, int count);

  /// No description provided for @exBasinsLevelsWater.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds water: every water level of its basin that leaves it dry breaks the count of a row or column.'**
  String exBasinsLevelsWater(Object cell);

  /// No description provided for @exBasinsLevelsDry.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays dry: every water level of its basin that reaches it breaks the count of a row or column.'**
  String exBasinsLevelsDry(Object cell);

  /// No description provided for @exBasinsFailLevel.
  ///
  /// In en, this message translates to:
  /// **'But then {wet} holds water while {dry}, as low or lower in the same basin, stays dry.'**
  String exBasinsFailLevel(Object wet, Object dry);

  /// No description provided for @exBasinsFailRowMany.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} gets more than {count} water cells.'**
  String exBasinsFailRowMany(Object row, int count);

  /// No description provided for @exBasinsFailColMany.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} gets more than {count} water cells.'**
  String exBasinsFailColMany(Object col, int count);

  /// No description provided for @exBasinsFailRowFew.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can no longer get {count} water cells.'**
  String exBasinsFailRowFew(Object row, int count);

  /// No description provided for @exBasinsFailColFew.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can no longer get {count} water cells.'**
  String exBasinsFailColFew(Object col, int count);

  /// No description provided for @exBasinsFailWays.
  ///
  /// In en, this message translates to:
  /// **'But then no set of the basins\' pieces in row {row} adds up to {count}.'**
  String exBasinsFailWays(Object row, int count);

  /// No description provided for @exBasinsFailLevels.
  ///
  /// In en, this message translates to:
  /// **'But then no water level of the basin at {cell} fits the counts.'**
  String exBasinsFailLevels(Object cell);

  /// No description provided for @recallGoalRounds.
  ///
  /// In en, this message translates to:
  /// **'{count} rounds'**
  String recallGoalRounds(int count);

  /// No description provided for @recallGoalRoundsHint.
  ///
  /// In en, this message translates to:
  /// **'Play a set number of rounds and score as many points as you can.'**
  String get recallGoalRoundsHint;

  /// No description provided for @recallGoalLives.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 life} other{{count} lives}}'**
  String recallGoalLives(int count);

  /// No description provided for @recallGoalLivesHint.
  ///
  /// In en, this message translates to:
  /// **'Play on until you miss {count, plural, one{once} other{{count} times}}, and beat your best score.'**
  String recallGoalLivesHint(int count);

  /// No description provided for @recallRound.
  ///
  /// In en, this message translates to:
  /// **'Round {round}/{count}'**
  String recallRound(int round, int count);

  /// No description provided for @recallReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get recallReady;

  /// No description provided for @recallStart.
  ///
  /// In en, this message translates to:
  /// **'Tap to start'**
  String get recallStart;

  /// No description provided for @recallWatch.
  ///
  /// In en, this message translates to:
  /// **'Remember…'**
  String get recallWatch;

  /// No description provided for @recallRight.
  ///
  /// In en, this message translates to:
  /// **'Right! +{points}'**
  String recallRight(int points);

  /// No description provided for @recallMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get recallMissed;

  /// No description provided for @recallRoundsRight.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {count} rounds right'**
  String recallRoundsRight(int correct, int count);

  /// No description provided for @tagMemory.
  ///
  /// In en, this message translates to:
  /// **'memory, remember, recall, brain training, concentration, attention'**
  String get tagMemory;

  /// No description provided for @glimpseName.
  ///
  /// In en, this message translates to:
  /// **'Glimpse'**
  String get glimpseName;

  /// No description provided for @glimpseTagline.
  ///
  /// In en, this message translates to:
  /// **'Cells light up for a moment: tap them all from memory'**
  String get glimpseTagline;

  /// No description provided for @glimpseRules.
  ///
  /// In en, this message translates to:
  /// **'• Some cells light up for a moment, then go dark. Tap every cell that lit up, in any order.\n• Tap Ready to hide them sooner.\n• A tap on a cell that didn\'t light up ends the round.\n• A round you get right scores a point per cell, and the next one lights one more cell. After a miss, it lights one fewer.\n\nGoals\n• Rounds: play 10 rounds for a best score.\n• Lives: play on until your third miss.\n\nThe difficulty sets how many cells the first round lights and how long they stay lit.'**
  String get glimpseRules;

  /// No description provided for @glimpsePrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap every cell that lit up'**
  String get glimpsePrompt;

  /// No description provided for @tutGlimpse1.
  ///
  /// In en, this message translates to:
  /// **'Tap the board to start. Three cells light up for a moment: remember them, and once they go dark, tap all three.'**
  String get tutGlimpse1;

  /// No description provided for @tutGlimpse2.
  ///
  /// In en, this message translates to:
  /// **'Tap Ready as soon as you have the cells, to hide them sooner. A tap on a cell that didn\'t light up ends the round; here the round then plays again. Get both rounds right.'**
  String get tutGlimpse2;

  /// No description provided for @tutGlimpse3.
  ///
  /// In en, this message translates to:
  /// **'A real board: each round you get right lights one more cell next time, and a miss lights one fewer. Get 3 rounds right.'**
  String get tutGlimpse3;

  /// No description provided for @famMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get famMemory;

  /// No description provided for @famMemoryAbout.
  ///
  /// In en, this message translates to:
  /// **'Look closely, then answer from memory. Every round you get right makes the next one harder'**
  String get famMemoryAbout;

  /// No description provided for @vanishName.
  ///
  /// In en, this message translates to:
  /// **'Vanish'**
  String get vanishName;

  /// No description provided for @vanishTagline.
  ///
  /// In en, this message translates to:
  /// **'Tap 1 and the numbers hide: tap the rest in order from memory'**
  String get vanishTagline;

  /// No description provided for @vanishRules.
  ///
  /// In en, this message translates to:
  /// **'• Numbers from 1 up appear on the grid. Take your time: they stay until you tap 1.\n• As soon as you tap 1, the other numbers hide. Tap their cells in order: 2, 3, 4…\n• A tap on the wrong cell ends the round.\n• A round you get right scores a point per number, and the next one shows one number more. After a miss, it shows one fewer.\n\nGoals\n• Rounds: play 10 rounds for a best score.\n• Lives: play on until your third miss.\n\nThe difficulty sets how many numbers the first round shows.'**
  String get vanishRules;

  /// No description provided for @vanishWatch.
  ///
  /// In en, this message translates to:
  /// **'Tap 1 when you\'re ready'**
  String get vanishWatch;

  /// No description provided for @vanishPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap the numbers in order'**
  String get vanishPrompt;

  /// No description provided for @tutVanish1.
  ///
  /// In en, this message translates to:
  /// **'Tap the board to start. Numbers appear: tap 1, and the others hide. Then tap where 2 and 3 were.'**
  String get tutVanish1;

  /// No description provided for @tutVanish2.
  ///
  /// In en, this message translates to:
  /// **'Look as long as you like: the numbers stay until you tap 1. A tap on the wrong cell ends the round; here the round then plays again. Get both rounds right.'**
  String get tutVanish2;

  /// No description provided for @tutVanish3.
  ///
  /// In en, this message translates to:
  /// **'A real board: each round you get right shows one number more next time, and a miss one fewer. Get 3 rounds right.'**
  String get tutVanish3;

  /// No description provided for @hopperName.
  ///
  /// In en, this message translates to:
  /// **'Hopper'**
  String get hopperName;

  /// No description provided for @hopperTagline.
  ///
  /// In en, this message translates to:
  /// **'Watch the frog hop from pad to pad, then retrace its jumps'**
  String get hopperTagline;

  /// No description provided for @hopperRules.
  ///
  /// In en, this message translates to:
  /// **'• A frog hops from pad to pad, one jump at a time. When it stops, tap the pads it landed on, in the same order.\n• A pad can come up more than once: tap it again each time.\n• A wrong tap ends the round.\n• A round you get right scores a point per jump, and the next one has one jump more. After a miss, it has one fewer.\n\nOrder\n• Same order: from the first jump to the last.\n• Backwards: from the last jump back to the first.\n\nGoals\n• Rounds: play 10 rounds for a best score.\n• Lives: play on until your third miss.\n\nThe difficulty sets how many jumps the first round has and how fast the frog hops.'**
  String get hopperRules;

  /// No description provided for @hopperOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get hopperOrder;

  /// No description provided for @hopperForward.
  ///
  /// In en, this message translates to:
  /// **'Same order'**
  String get hopperForward;

  /// No description provided for @hopperForwardHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the pads in the order the frog jumped.'**
  String get hopperForwardHint;

  /// No description provided for @hopperReverse.
  ///
  /// In en, this message translates to:
  /// **'Backwards'**
  String get hopperReverse;

  /// No description provided for @hopperReverseHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the pads from the frog\'s last jump back to its first.'**
  String get hopperReverseHint;

  /// No description provided for @hopperWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch the frog…'**
  String get hopperWatch;

  /// No description provided for @hopperPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap the pads in order'**
  String get hopperPrompt;

  /// No description provided for @hopperPromptReverse.
  ///
  /// In en, this message translates to:
  /// **'Tap the pads backwards, last jump first'**
  String get hopperPromptReverse;

  /// No description provided for @tutHopper1.
  ///
  /// In en, this message translates to:
  /// **'Tap the board to start. The frog hops from pad to pad. When it stops, tap the pads it landed on, in the same order.'**
  String get tutHopper1;

  /// No description provided for @tutHopper2.
  ///
  /// In en, this message translates to:
  /// **'A pad can come up more than once: tap it again each time. A wrong tap ends the round; here the round then plays again. Get both rounds right.'**
  String get tutHopper2;

  /// No description provided for @tutHopper3.
  ///
  /// In en, this message translates to:
  /// **'With the Backwards option, tap the same pads from the last jump back to the first. Try it once.'**
  String get tutHopper3;

  /// No description provided for @tutHopper4.
  ///
  /// In en, this message translates to:
  /// **'A real board: each round you get right adds a jump next time, and a miss takes one away. Get 3 rounds right.'**
  String get tutHopper4;

  /// No description provided for @reboundName.
  ///
  /// In en, this message translates to:
  /// **'Rebound'**
  String get reboundName;

  /// No description provided for @reboundTagline.
  ///
  /// In en, this message translates to:
  /// **'Remember the bumpers, then tell where the ball comes out'**
  String get reboundTagline;

  /// No description provided for @reboundRules.
  ///
  /// In en, this message translates to:
  /// **'• Bumpers sit on the grid, and a ball waits at an arrow on the edge. Remember the bumpers: after a moment (or when you tap Ready) they hide.\n• The ball rolls in at the arrow, and every bumper it meets turns it a quarter turn, the way the bumper slants. Tap the edge where it will leave the board.\n• A round you get right scores a point per bumper, and the next one has one bumper more. After a miss, it has one fewer.\n\nGoals\n• Rounds: play 10 rounds for a best score.\n• Lives: play on until your third miss.\n\nThe difficulty sets how many bumpers the first round has and how long they stay.'**
  String get reboundRules;

  /// No description provided for @reboundPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap where the ball leaves the board'**
  String get reboundPrompt;

  /// No description provided for @tutRebound1.
  ///
  /// In en, this message translates to:
  /// **'Tap the board to start. The ball rolls in at the arrow and bounces off the bumper, the way it slants. Remember it; when it hides, tap the edge where the ball comes out.'**
  String get tutRebound1;

  /// No description provided for @tutRebound2.
  ///
  /// In en, this message translates to:
  /// **'The ball may meet several bumpers and miss others. Tap Ready as soon as you have them. A wrong edge ends the round; here the round then plays again.'**
  String get tutRebound2;

  /// No description provided for @tutRebound3.
  ///
  /// In en, this message translates to:
  /// **'A real board: each round you get right adds a bumper next time, and a miss takes one away. Get 3 rounds right.'**
  String get tutRebound3;

  /// No description provided for @pebblesName.
  ///
  /// In en, this message translates to:
  /// **'Pebbles'**
  String get pebblesName;

  /// No description provided for @pebblesTagline.
  ///
  /// In en, this message translates to:
  /// **'Two kinds of stones, each kind all in one piece'**
  String get pebblesTagline;

  /// No description provided for @pebblesRules.
  ///
  /// In en, this message translates to:
  /// **'• Put a stone in every cell: filled or hollow.\n• All filled stones form one group, joined side by side, and so do all hollow stones.\n• No 2×2 block holds four stones of one kind.\n• Some stones are shown from the start.\n\nTap a cell to cycle: filled → hollow → empty. Long-press / right-click cycles back. Slide across cells to put the same stone in all of them. Stones of one kind side by side are drawn joined, so you can see the groups.'**
  String get pebblesRules;

  /// No description provided for @tutPebbles1.
  ///
  /// In en, this message translates to:
  /// **'Put a stone in every cell. All filled stones must form one group, joined side by side, and so must all hollow stones. Tap an empty cell once for a filled stone, twice for a hollow one. Fill in this board.'**
  String get tutPebbles1;

  /// No description provided for @tutPebbles2.
  ///
  /// In en, this message translates to:
  /// **'No 2×2 block may hold four stones of one kind. The highlighted block already has three hollow stones, so its last cell gets a filled one. Finish the board the same way.'**
  String get tutPebbles2;

  /// No description provided for @tutPebbles3.
  ///
  /// In en, this message translates to:
  /// **'Every group must reach the rest of its kind. The hollow stone in the corner is walled in but for one cell, so that cell gets a hollow stone too. Follow the hollow stones until they meet the others.'**
  String get tutPebbles3;

  /// No description provided for @tutPebbles4.
  ///
  /// In en, this message translates to:
  /// **'A cell surrounded by filled stones can\'t hold a hollow one: it would be cut off from the other hollow stones. The same goes the other way round. Fill the highlighted cell, then finish the board.'**
  String get tutPebbles4;

  /// No description provided for @tutPebbles5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Look for blocks with three stones alike, and for groups with only one way out.'**
  String get tutPebbles5;

  /// No description provided for @tutPebblesS1.
  ///
  /// In en, this message translates to:
  /// **'Going round the edge of the board, the filled stones form one unbroken run and the hollow stones another: if the edge switched kinds four times, the two groups would have to cross. A1 and D4 hold filled stones and C4 a hollow one, so the edge from A1 along the top and down to D4 is all filled.'**
  String get tutPebblesS1;

  /// No description provided for @tutPebblesS2.
  ///
  /// In en, this message translates to:
  /// **'A 2×2 block never alternates, with filled stones on one diagonal and hollow ones on the other: the filled pair could only meet by going round one of the hollow stones and cutting it off. So when one diagonal holds two stones alike and the other one stone of the other kind, the last cell matches the diagonal.'**
  String get tutPebblesS2;

  /// No description provided for @tutPebblesS3.
  ///
  /// In en, this message translates to:
  /// **'Some cells hold a kind together: if the other kind took such a cell, the stones on either side of it could no longer meet. Such a cell gets the kind it holds together. Look for narrow passages between the groups.'**
  String get tutPebblesS3;

  /// No description provided for @exPebblesBlock.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds {stone}: the rest of its 2×2 block holds {other}, and a block never holds four alike.'**
  String exPebblesBlock(Object cell, Object stone, Object other);

  /// No description provided for @exPebblesEnclosed.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds {stone}: it is walled in by {stone}, so {other} there would be cut off from the rest of its kind.'**
  String exPebblesEnclosed(Object cell, Object stone, Object other);

  /// No description provided for @exPebblesExit.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds {stone}: it is the only way out for the group at {group}.'**
  String exPebblesExit(Object cell, Object stone, Object group);

  /// No description provided for @exPebblesEdge.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds {stone}: round the edge each kind forms one run. {a} and {b} hold {stone} and {c} holds {other}, so the stretch from {a} to {b} through {cell} holds {stone}.'**
  String exPebblesEdge(Object cell, Object stone, Object other, Object a, Object b, Object c);

  /// No description provided for @exPebblesChecker.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds {stone}: {a} and {b} hold {stone} on one diagonal of a 2×2 block and {c} holds {other}, and a block never alternates.'**
  String exPebblesChecker(Object cell, Object stone, Object other, Object a, Object b, Object c);

  /// No description provided for @exPebblesCut.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds {stone}: {other} there would split the {stone} stones into parts that can\'t meet.'**
  String exPebblesCut(Object cell, Object stone, Object other);

  /// No description provided for @exPebblesFailBlock.
  ///
  /// In en, this message translates to:
  /// **'But then the 2×2 block at {cell} holds four alike.'**
  String exPebblesFailBlock(Object cell);

  /// No description provided for @exPebblesFailClosed.
  ///
  /// In en, this message translates to:
  /// **'But then the group at {cell} is walled in, cut off from the rest of its kind.'**
  String exPebblesFailClosed(Object cell);

  /// No description provided for @exPebblesFailEdge.
  ///
  /// In en, this message translates to:
  /// **'But then the edge switches kinds at {a}, {b}, {c} and {d}, and the two kinds would have to cross.'**
  String exPebblesFailEdge(Object a, Object b, Object c, Object d);

  /// No description provided for @exPebblesFailChecker.
  ///
  /// In en, this message translates to:
  /// **'But then the 2×2 block at {cell} alternates.'**
  String exPebblesFailChecker(Object cell);

  /// No description provided for @exPebblesFailApart.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} are cut off from each other.'**
  String exPebblesFailApart(Object a, Object b);

  /// No description provided for @totalsName.
  ///
  /// In en, this message translates to:
  /// **'Totals'**
  String get totalsName;

  /// No description provided for @totalsTagline.
  ///
  /// In en, this message translates to:
  /// **'A crossword of digits that add up across and down'**
  String get totalsTagline;

  /// No description provided for @totalsRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill every empty cell with a digit from 1 to 9.\n• The clue cells give sums: the number above the diagonal is the sum of the run of cells to its right, the number below the diagonal the sum of the run below it. A run ends at the next clue cell or the edge.\n• A run never holds a digit twice.\n\nPick a digit in the palette and tap cells to place it, or tap a cell first and then a digit. The pencil button toggles small notes. Long-press / right-click clears a cell. A sum fades once its run is full and adds up.'**
  String get totalsRules;

  /// No description provided for @tutTotals1.
  ///
  /// In en, this message translates to:
  /// **'Fill the empty cells with digits 1 to 9. In a clue cell, the number above the diagonal is the sum of the run to its right, the number below it the sum of the run below. 3 in two cells can only be 1 + 2, and 4 only 1 + 3: the corner cell is in both runs, so it takes the 1.'**
  String get tutTotals1;

  /// No description provided for @tutTotals2.
  ///
  /// In en, this message translates to:
  /// **'A run never holds a digit twice: 4 in two cells is 1 + 3, never 2 + 2. Fill in this board.'**
  String get tutTotals2;

  /// No description provided for @tutTotals3.
  ///
  /// In en, this message translates to:
  /// **'Some sums can be made only one way: 24 in three cells needs 7, 8 and 9, and 7 in three cells needs 1, 2 and 4. Each cell takes a digit that both its runs allow.'**
  String get tutTotals3;

  /// No description provided for @tutTotals4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with the runs whose sum can be made only one way, then look where runs cross.'**
  String get tutTotals4;

  /// No description provided for @tutTotalsS1.
  ///
  /// In en, this message translates to:
  /// **'List the sets of different digits that make a run\'s sum. A digit that is in every set has to go somewhere in the run: if only one cell of the run can take it, it goes there.'**
  String get tutTotalsS1;

  /// No description provided for @tutTotalsS2.
  ///
  /// In en, this message translates to:
  /// **'Sometimes every digit fits a cell on its own, but not together with the others: if two cells of a run can only hold 1 or 3, they take both, and no other cell of the run can. Try every way to fill a short run with different digits.'**
  String get tutTotalsS2;

  /// No description provided for @tutTotalsS3.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three digits and follow on; if a run can no longer make its sum, cross the digit off.'**
  String get tutTotalsS3;

  /// No description provided for @exTotalsCombo.
  ///
  /// In en, this message translates to:
  /// **'To make {sum} in {run}, the open cells can only hold {digits}, so {cell} can\'t be {gone}.'**
  String exTotalsCombo(Object sum, Object run, Object digits, Object cell, Object gone);

  /// No description provided for @exTotalsMust.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every way to make {sum} in {run} uses {value}, and no other cell there can take it.'**
  String exTotalsMust(Object sum, Object run, Object value, Object cell);

  /// No description provided for @exTotalsFill.
  ///
  /// In en, this message translates to:
  /// **'No way to fill {run} with different digits that make {sum} puts {gone} into {cell}.'**
  String exTotalsFill(Object sum, Object run, Object gone, Object cell);

  /// No description provided for @exTotalsNaked.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every other digit is ruled out there.'**
  String exTotalsNaked(Object cell, Object value);

  /// No description provided for @exTotalsFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no digit is left for {cell}.'**
  String exTotalsFailEmpty(Object cell);

  /// No description provided for @exTotalsFailRun.
  ///
  /// In en, this message translates to:
  /// **'But then {run} can no longer make {sum}.'**
  String exTotalsFailRun(Object sum, Object run);

  /// No description provided for @famSudoku.
  ///
  /// In en, this message translates to:
  /// **'Sudoku'**
  String get famSudoku;

  /// No description provided for @famSudokuAbout.
  ///
  /// In en, this message translates to:
  /// **'Every digit once per row, column and box, with more clues on top'**
  String get famSudokuAbout;

  /// No description provided for @pocketsName.
  ///
  /// In en, this message translates to:
  /// **'Pockets'**
  String get pocketsName;

  /// No description provided for @pocketsTagline.
  ///
  /// In en, this message translates to:
  /// **'Sudoku whose dashed pockets add up to their sums'**
  String get pocketsTagline;

  /// No description provided for @pocketsRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill every cell with a digit from 1 to N (N = grid size): each digit once in every row, every column and every box, as in Sudoku.\n• The grid is also cut into pockets with dashed outlines. The digits of a pocket add up to the number in its corner, and a pocket never holds a digit twice.\n• There are no given digits: the sums tell you everything.\n\nPick a digit in the palette and tap cells to place it, or tap a cell first and then a digit. The pencil button toggles small notes. Long-press / right-click clears a cell. A sum fades once its pocket is full and adds up.'**
  String get pocketsRules;

  /// No description provided for @tutPockets1.
  ///
  /// In en, this message translates to:
  /// **'As in Sudoku, every row, column and box (the thick outlines) holds each digit from 1 to 4 once. The dashed pockets add more: their digits add up to the number in the corner. 3 in two cells can only be 1 + 2, and 7 only 3 + 4; the columns tell you which goes where.'**
  String get tutPockets1;

  /// No description provided for @tutPockets2.
  ///
  /// In en, this message translates to:
  /// **'A pocket never holds a digit twice, even where its cells sit in different rows and columns. So three cells of a 4 × 4 leave out just one digit: 6 is 1 + 2 + 3, and 8 is 1 + 3 + 4.'**
  String get tutPockets2;

  /// No description provided for @tutPockets3.
  ///
  /// In en, this message translates to:
  /// **'This board has no digits at all. Start with the pockets whose sum can be made only one way, then go on as in Sudoku.'**
  String get tutPockets3;

  /// No description provided for @tutPockets4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Note the digits a pocket can hold, and remember: a whole row, column or box adds up to 1 + 2 + … + 6 = 21.'**
  String get tutPockets4;

  /// No description provided for @tutPocketsS1.
  ///
  /// In en, this message translates to:
  /// **'A whole row, column or box always adds up to the same total: 21 on a 6 × 6, 45 on a 9 × 9. Take away the sums of the pockets lying wholly inside it, and what is left is the sum of its other cells. When one or two cells are left over, that often settles them.'**
  String get tutPocketsS1;

  /// No description provided for @tutPocketsS2.
  ///
  /// In en, this message translates to:
  /// **'It works the other way round too. Add up the pockets that reach into a row, column or box, take away its total, and you have the sum of their cells sticking out of it. Bands of whole boxes work just the same.'**
  String get tutPocketsS2;

  /// No description provided for @tutPocketsS3.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three digits and follow on; if a pocket can no longer make its sum, or a digit has no place left, cross the digit off.'**
  String get tutPocketsS3;

  /// No description provided for @exPocketsCombo.
  ///
  /// In en, this message translates to:
  /// **'To make {sum} in the pocket at {pocket}, its open cells can only hold {digits}, so {cell} can\'t be {gone}.'**
  String exPocketsCombo(Object sum, Object pocket, Object digits, Object cell, Object gone);

  /// No description provided for @exPocketsMust.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every way to make {sum} in the pocket at {pocket} uses {value}, and no other cell there can take it.'**
  String exPocketsMust(Object sum, Object pocket, Object value, Object cell);

  /// No description provided for @exPocketsFill.
  ///
  /// In en, this message translates to:
  /// **'No way to fill the pocket at {pocket} with different digits that make {sum} puts {gone} into {cell}.'**
  String exPocketsFill(Object sum, Object pocket, Object gone, Object cell);

  /// No description provided for @exPocketsLineRow.
  ///
  /// In en, this message translates to:
  /// **'Every way to make {sum} in the pocket at {pocket} uses {value}, and there it can only go in row {row}, so {value} is ruled out in the rest of row {row}.'**
  String exPocketsLineRow(Object sum, Object pocket, Object value, Object row);

  /// No description provided for @exPocketsLineCol.
  ///
  /// In en, this message translates to:
  /// **'Every way to make {sum} in the pocket at {pocket} uses {value}, and there it can only go in column {col}, so {value} is ruled out in the rest of column {col}.'**
  String exPocketsLineCol(Object sum, Object pocket, Object value, Object col);

  /// No description provided for @exPocketsLineBox.
  ///
  /// In en, this message translates to:
  /// **'Every way to make {sum} in the pocket at {pocket} uses {value}, and there it can only go in box {box}, so {value} is ruled out in the rest of box {box}.'**
  String exPocketsLineBox(Object sum, Object pocket, Object value, Object box);

  /// No description provided for @exPocketsFailSum.
  ///
  /// In en, this message translates to:
  /// **'But then the pocket at {pocket} can no longer make {sum}.'**
  String exPocketsFailSum(Object pocket, Object sum);

  /// No description provided for @exPocketsFailCells.
  ///
  /// In en, this message translates to:
  /// **'But then {cells} can no longer add up to {sum}.'**
  String exPocketsFailCells(Object cells, Object sum);

  /// No description provided for @exPocketsRegionRow.
  ///
  /// In en, this message translates to:
  /// **'row {row}'**
  String exPocketsRegionRow(Object row);

  /// No description provided for @exPocketsRegionCol.
  ///
  /// In en, this message translates to:
  /// **'column {col}'**
  String exPocketsRegionCol(Object col);

  /// No description provided for @exPocketsRegionBox.
  ///
  /// In en, this message translates to:
  /// **'box {box}'**
  String exPocketsRegionBox(Object box);

  /// No description provided for @exPocketsRegionRows.
  ///
  /// In en, this message translates to:
  /// **'rows {from}–{to}'**
  String exPocketsRegionRows(Object from, Object to);

  /// No description provided for @exPocketsRegionCols.
  ///
  /// In en, this message translates to:
  /// **'columns {from}–{to}'**
  String exPocketsRegionCols(Object from, Object to);

  /// No description provided for @exPocketsInnie.
  ///
  /// In en, this message translates to:
  /// **'The digits in {region} add up to {total} and the pockets wholly inside it to {inside}, so {cells} add up to {sum}'**
  String exPocketsInnie(Object region, Object total, Object inside, Object cells, Object sum);

  /// No description provided for @exPocketsOutie.
  ///
  /// In en, this message translates to:
  /// **'The digits in {region} add up to {total} and the pockets reaching into it to {reach}, so {cells}, outside it, add up to {sum}'**
  String exPocketsOutie(Object region, Object total, Object reach, Object cells, Object sum);

  /// No description provided for @exPocketsAreaCombo.
  ///
  /// In en, this message translates to:
  /// **'{lead}. These cells can only hold {digits}, so {cell} can\'t be {gone}.'**
  String exPocketsAreaCombo(Object lead, Object digits, Object cell, Object gone);

  /// No description provided for @exPocketsAreaMust.
  ///
  /// In en, this message translates to:
  /// **'{lead}. Every way to do that uses {value}, and of these cells only {cell} can take it.'**
  String exPocketsAreaMust(Object lead, Object value, Object cell);

  /// No description provided for @exPocketsAreaFill.
  ///
  /// In en, this message translates to:
  /// **'{lead}. No way to do that with different digits puts {gone} into {cell}.'**
  String exPocketsAreaFill(Object lead, Object gone, Object cell);

  /// No description provided for @chambersName.
  ///
  /// In en, this message translates to:
  /// **'Chambers'**
  String get chambersName;

  /// No description provided for @chambersTagline.
  ///
  /// In en, this message translates to:
  /// **'Shade each room\'s count, and keep the lines between rooms short'**
  String get chambersTagline;

  /// No description provided for @chambersRules.
  ///
  /// In en, this message translates to:
  /// **'• The grid is cut into rooms. A number in a room tells how many of its cells are shaded; a room without a number may hold any count.\n• Shaded cells never touch side by side.\n• The unshaded cells form one connected area.\n• A straight line of unshaded cells, across or down, never crosses two room borders: it reaches into two rooms at most.\n\nTap a cell to cycle: shaded → dot (your \"this one stays\" note) → empty. Right-click cycles back. A long press dots the cells next to shaded ones and the rest of every room that has all its shaded cells. Dots are optional: the puzzle is done once the right cells are shaded.'**
  String get chambersRules;

  /// No description provided for @tutChambers1.
  ///
  /// In en, this message translates to:
  /// **'The grid is cut into rooms, and a number tells how many cells of its room are shaded. Shaded cells never touch side by side. A room with 0 stays empty, and a one-cell room with 1 is shaded. Tap a cell to shade it.'**
  String get tutChambers1;

  /// No description provided for @tutChambers2.
  ///
  /// In en, this message translates to:
  /// **'A straight line of unshaded cells may not cross two room borders. The highlighted row runs through three rooms, and two of them hold no shaded cell, so the third one must break the line. Finish the board.'**
  String get tutChambers2;

  /// No description provided for @tutChambers3.
  ///
  /// In en, this message translates to:
  /// **'The unshaded cells must stay in one piece. Once its neighbour is shaded, the top-left cell\'s only way out is the cell below it, so that cell stays. Tap a cell twice to dot it (your note that it stays), then finish the board.'**
  String get tutChambers3;

  /// No description provided for @tutChambers4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with 0 rooms, rooms that need every cell they have left, and long lines through several rooms.'**
  String get tutChambers4;

  /// No description provided for @tutChambersS1.
  ///
  /// In en, this message translates to:
  /// **'Count the ways a room can hold its shaded cells. The highlighted room is three cells long and holds 2, and shaded cells never touch, so only its two ends can be shaded. Shade them, then finish the board.'**
  String get tutChambersS1;

  /// No description provided for @tutChambersS2.
  ///
  /// In en, this message translates to:
  /// **'Try every way to fit a room\'s shaded cells: none may touch, and every long line through the room that only it can break must be broken. A cell shaded in every way is shaded, one never shaded stays. Also, a cell whose shading would cut the unshaded cells in two stays.'**
  String get tutChambersS2;

  /// No description provided for @tutChambersS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a cell and follow on: if a room gets too many shaded cells, a long line can\'t be broken, or some cells get cut off, that cell stays.'**
  String get tutChambersS3;

  /// No description provided for @exChambersFull.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: room {room} {count, plural, =0{holds no shaded cells} =1{already has its 1 shaded cell} other{already has all {count} of its shaded cells}}.'**
  String exChambersFull(Object cell, Object room, int count);

  /// No description provided for @exChambersNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: room {room} needs {count, plural, =1{1 shaded cell} other{{count} shaded cells}}, and no other cells are left for {count, plural, =1{it} other{them}}.'**
  String exChambersNeed(Object cell, Object room, int count);

  /// No description provided for @exChambersSpan.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: otherwise every cell from {a} to {b} would stay, a straight line across two room borders.'**
  String exChambersSpan(Object cell, Object a, Object b);

  /// No description provided for @exChambersWaysShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every way to fit {count, plural, =1{1 shaded cell} other{{count} shaded cells}} into room {room}, with none touching and every long line broken, shades it.'**
  String exChambersWaysShade(Object cell, Object room, int count);

  /// No description provided for @exChambersWaysKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: no way to fit {count, plural, =1{1 shaded cell} other{{count} shaded cells}} into room {room}, with none touching and every long line broken, shades it.'**
  String exChambersWaysKeep(Object cell, Object room, int count);

  /// No description provided for @exChambersFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then room {room} has more than {count, plural, =1{1 shaded cell} other{{count} shaded cells}}.'**
  String exChambersFailMany(Object room, int count);

  /// No description provided for @exChambersFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then room {room} can\'t get {count, plural, =1{1 shaded cell} other{{count} shaded cells}}.'**
  String exChambersFailFew(Object room, int count);

  /// No description provided for @exChambersFailSpan.
  ///
  /// In en, this message translates to:
  /// **'But then every cell from {a} to {b} stays, a straight line across two room borders.'**
  String exChambersFailSpan(Object a, Object b);

  /// No description provided for @exChambersFailWays.
  ///
  /// In en, this message translates to:
  /// **'But then there\'s no way to fit {count, plural, =1{1 shaded cell} other{{count} shaded cells}} into room {room}.'**
  String exChambersFailWays(Object room, int count);

  /// No description provided for @lookoutName.
  ///
  /// In en, this message translates to:
  /// **'Lookout'**
  String get lookoutName;

  /// No description provided for @lookoutTagline.
  ///
  /// In en, this message translates to:
  /// **'Shade cells so each number sees exactly as many as it says'**
  String get lookoutTagline;

  /// No description provided for @lookoutRules.
  ///
  /// In en, this message translates to:
  /// **'• Each number tells how many cells it sees across and down, itself included: along its row and column, out to the first shaded cell or the edge.\n• Numbered cells are never shaded.\n• Shaded cells never touch side by side.\n• The unshaded cells form one connected area.\n\nTap a cell to cycle: shaded → dot (your \"this one stays\" note) → empty. Right-click cycles back. A long press dots the cells next to shaded ones and every cell a number sees once shaded cells close its view at its count. Dots are optional: the puzzle is done once the right cells are shaded.'**
  String get lookoutRules;

  /// No description provided for @tutLookout1.
  ///
  /// In en, this message translates to:
  /// **'Each number counts the cells it sees along its row and column, itself included, up to a shaded cell or the edge. Shaded cells never touch side by side, and numbered cells are never shaded. The bottom 2 already sees itself and the 4 above it, so its view must stop everywhere else: shade the cells beside it and the one beyond the 4.'**
  String get tutLookout1;

  /// No description provided for @tutLookout2.
  ///
  /// In en, this message translates to:
  /// **'Count how far a number could see at most. The 5 could see five cells at most: itself, the two beside it and the two above it. So it sees all of them, and they all stay. Finish the board.'**
  String get tutLookout2;

  /// No description provided for @tutLookout3.
  ///
  /// In en, this message translates to:
  /// **'The unshaded cells must stay in one piece. Once the cell under the 3 is shaded, the bottom-right corner can only reach the others through the cell to its left, so that cell stays. Tap a cell twice to dot it (your note that it stays), then finish the board.'**
  String get tutLookout3;

  /// No description provided for @tutLookout4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with numbers that already see all they may in some direction, and big numbers that can barely see far enough.'**
  String get tutLookout4;

  /// No description provided for @tutLookoutS1.
  ///
  /// In en, this message translates to:
  /// **'A number\'s view ends at the edge or at a shaded cell, never at another number. The 2 sees one cell besides itself. To the left its view can\'t stop after one cell, because the next one is the 3, so it sees the cell below it instead: the cell to its left and the second cell down are shaded.'**
  String get tutLookoutS1;

  /// No description provided for @tutLookoutS2.
  ///
  /// In en, this message translates to:
  /// **'Try every way to split a number\'s count among its four directions, each view ending at the edge or at a cell that can be shaded. A cell every way sees stays, a cell where every way stops is shaded. Also, a cell whose shading would cut the unshaded cells in two stays.'**
  String get tutLookoutS2;

  /// No description provided for @tutLookoutS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a cell and follow on: if a number then sees too many or too few cells, two shaded cells touch, or some cells get cut off, that cell stays.'**
  String get tutLookoutS3;

  /// No description provided for @tagSight.
  ///
  /// In en, this message translates to:
  /// **'sight, see, view, visible, look, line of sight, watch'**
  String get tagSight;

  /// No description provided for @exLookoutReach.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: the {count} at {clue} can\'t see enough cells in the other directions, so it sees at least this far.'**
  String exLookoutReach(Object cell, Object clue, int count);

  /// No description provided for @exLookoutClose.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the {count} at {clue} already sees as many cells as it may this way, so its view stops here.'**
  String exLookoutClose(Object cell, Object clue, int count);

  /// No description provided for @exLookoutWaysShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every way for the {count} at {clue} to see exactly {count} cells stops its view here.'**
  String exLookoutWaysShade(Object cell, Object clue, int count);

  /// No description provided for @exLookoutWaysKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: every way for the {count} at {clue} to see exactly {count} cells sees it.'**
  String exLookoutWaysKeep(Object cell, Object clue, int count);

  /// No description provided for @exLookoutFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} sees more than {count} cells.'**
  String exLookoutFailMany(Object clue, int count);

  /// No description provided for @exLookoutFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} can\'t see {count} cells.'**
  String exLookoutFailFew(Object clue, int count);

  /// No description provided for @exLookoutFailWays.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} can\'t see exactly {count} cells: no view of the right length ends at the edge or at a cell that can be shaded.'**
  String exLookoutFailWays(Object clue, int count);

  /// No description provided for @rampartName.
  ///
  /// In en, this message translates to:
  /// **'Rampart'**
  String get rampartName;

  /// No description provided for @rampartTagline.
  ///
  /// In en, this message translates to:
  /// **'Build one winding wall that fits the clues around it'**
  String get rampartTagline;

  /// No description provided for @rampartRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade cells so that all shaded cells form one wall, joined side by side.\n• No 2×2 block is all shaded.\n• Clue cells are never shaded. A clue lists the runs of shaded cells among its eight neighbours, diagonals included, read round the clue: \"3 1\" means a run of three cells in a row and a separate single cell, in either order. A 0 means none of them is shaded.\n\nTap a cell to cycle: shaded → dot (your \"this one stays\" note) → empty. Right-click cycles back. A long press dots the last cell of a 2×2 block with three cells shaded and the cells round every clue the shaded cells already make. Dots are optional: the puzzle is done once the right cells are shaded.'**
  String get rampartRules;

  /// No description provided for @tutRampart1.
  ///
  /// In en, this message translates to:
  /// **'Shade cells to build one wall. Each clue tells which of its eight neighbours, diagonals included, are shaded: a 3 is a run of three in a row round it, and a 0 means none of them is. Clue cells are never shaded.'**
  String get tutRampart1;

  /// No description provided for @tutRampart2.
  ///
  /// In en, this message translates to:
  /// **'No 2×2 block may be all shaded. Shade what the clues ask for, and the top-left cell must stay, or its block fills up. Tap a cell twice to dot it (your note that it stays).'**
  String get tutRampart2;

  /// No description provided for @tutRampart3.
  ///
  /// In en, this message translates to:
  /// **'A clue of several numbers has that many separate runs: 2 2 is two runs of two, with cells that stay between them. All shaded cells join into one wall, so the two runs meet round the left side.'**
  String get tutRampart3;

  /// No description provided for @tutRampart4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with clues that leave one way to place their runs, like big numbers and 0s, and keep the wall in one piece.'**
  String get tutRampart4;

  /// No description provided for @tutRampartS1.
  ///
  /// In en, this message translates to:
  /// **'Every run round a clue must still join the rest of the wall. The 1 1 needs two single shaded cells apart. A top corner shaded alone would be shut in by the clue and the cells that stay round it, so both corners stay, and the only pair left is the cells either side of the middle.'**
  String get tutRampartS1;

  /// No description provided for @tutRampartS2.
  ///
  /// In en, this message translates to:
  /// **'Weigh each way of making a clue against the other rules: a way that fills a 2×2 block or shuts part of the wall in is out. Also, a cell that would cut the wall in two if it stayed is shaded, and cells the wall can\'t reach stay.'**
  String get tutRampartS2;

  /// No description provided for @tutRampartS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a cell and follow on: if a clue can\'t be made, a 2×2 block fills up or the wall falls apart, that cell stays.'**
  String get tutRampartS3;

  /// No description provided for @exRampartClueShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every way to make the clue at {clue} shades it.'**
  String exRampartClueShade(Object cell, Object clue);

  /// No description provided for @exRampartClueKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: no way to make the clue at {clue} shades it.'**
  String exRampartClueKeep(Object cell, Object clue);

  /// No description provided for @exRampartWaysShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every way to make the clue at {clue} without a shaded 2×2 block or a shut-in part of the wall shades it.'**
  String exRampartWaysShade(Object cell, Object clue);

  /// No description provided for @exRampartWaysKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: no way to make the clue at {clue} without a shaded 2×2 block or a shut-in part of the wall shades it.'**
  String exRampartWaysKeep(Object cell, Object clue);

  /// No description provided for @exRampartPool.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: the rest of the 2×2 block {area} is shaded.'**
  String exRampartPool(Object cell, Object area);

  /// No description provided for @exRampartEscape.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: it is the only way out for the part of the wall at {other}.'**
  String exRampartEscape(Object cell, Object other);

  /// No description provided for @exRampartCut.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: if it stayed, the wall would be cut in two.'**
  String exRampartCut(Object cell);

  /// No description provided for @exRampartAway.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: the wall can\'t reach it.'**
  String exRampartAway(Object cell);

  /// No description provided for @exRampartFailClue.
  ///
  /// In en, this message translates to:
  /// **'But then the clue at {clue} can\'t be made.'**
  String exRampartFailClue(Object clue);

  /// No description provided for @exRampartFailPool.
  ///
  /// In en, this message translates to:
  /// **'But then the 2×2 block {area} is all shaded.'**
  String exRampartFailPool(Object area);

  /// No description provided for @exRampartFailShut.
  ///
  /// In en, this message translates to:
  /// **'But then the part of the wall at {cell} is shut in.'**
  String exRampartFailShut(Object cell);

  /// No description provided for @exRampartFailWays.
  ///
  /// In en, this message translates to:
  /// **'But then the clue at {clue} can\'t be made without a shaded 2×2 block or a shut-in part of the wall.'**
  String exRampartFailWays(Object clue);

  /// No description provided for @exRampartFailApart.
  ///
  /// In en, this message translates to:
  /// **'But then the shaded cells {a} and {b} can\'t join up.'**
  String exRampartFailApart(Object a, Object b);

  /// No description provided for @waymarksName.
  ///
  /// In en, this message translates to:
  /// **'Waymarks'**
  String get waymarksName;

  /// No description provided for @waymarksTagline.
  ///
  /// In en, this message translates to:
  /// **'Each sign points the way to the next number'**
  String get waymarksTagline;

  /// No description provided for @waymarksRules.
  ///
  /// In en, this message translates to:
  /// **'• Every cell has an arrow, except the last one, which has a ring.\n• Number the cells 1, 2, 3, … up to the last, so that each arrow points at the cell with the next number. That cell can be any distance away along the arrow\'s line, with other cells in between.\n• Some numbers are shown, always 1 and the last.\n\nDrag from a cell to the cell it leads on to, or tap one and then the other, to link them. Linked cells count on from a shown number in their chain; a chain without one gets a letter (a, a+1, …) until it joins one. Tap a picked cell again to undo its link, or long-press (right-click) a cell to cut all its links.'**
  String get waymarksRules;

  /// No description provided for @tutWaymarks1.
  ///
  /// In en, this message translates to:
  /// **'Number the cells from 1 to the ring: each arrow points at the next number, any distance along its line. An arrow with only one free cell in its way leads there. Drag from a cell to the next one to link them, or tap one and then the other.'**
  String get tutWaymarks1;

  /// No description provided for @tutWaymarks2.
  ///
  /// In en, this message translates to:
  /// **'Look backwards too: every cell except 1 needs a cell before it. If only one free arrow points at a cell, that cell comes right after the arrow\'s cell.'**
  String get tutWaymarks2;

  /// No description provided for @tutWaymarks3.
  ///
  /// In en, this message translates to:
  /// **'Linked cells count on from a shown number, and a chain without one gets a letter: a, a+1, … Two shown numbers one apart, like 12 and 13, are always linked, and cells whose numbers aren\'t one apart never are.'**
  String get tutWaymarks3;

  /// No description provided for @tutWaymarks4.
  ///
  /// In en, this message translates to:
  /// **'A chain never leads back to its own first cell: that would close a loop, and the numbers only go up. So the end of a chain can\'t link to the start of the same chain.'**
  String get tutWaymarks4;

  /// No description provided for @tutWaymarks5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Link the cells with only one way on or one way in, count on from the shown numbers, and keep every chain from looping back to its start.'**
  String get tutWaymarks5;

  /// No description provided for @tutWaymarksS1.
  ///
  /// In en, this message translates to:
  /// **'Think about which numbers a cell can still be. Its number is one more than a number of a cell that can lead to it, and one less than a number of a cell it can lead to, and no number is used twice. Narrow the cells down this way until a link is left with only one choice.'**
  String get tutWaymarksS1;

  /// No description provided for @tutWaymarksS2.
  ///
  /// In en, this message translates to:
  /// **'Two cells can only be linked if their numbers can be one apart. When no number the second cell can be is one more than a number the first can be, cross that link off, and look for what is left.'**
  String get tutWaymarksS2;

  /// No description provided for @tutWaymarksS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, suppose a link and follow on: if a cell is left with no way on, no way in or no number, that link is wrong.'**
  String get tutWaymarksS3;

  /// No description provided for @exWaymarksOnlyOut.
  ///
  /// In en, this message translates to:
  /// **'{from} can only lead on to {to}: its arrow has no other cell left.'**
  String exWaymarksOnlyOut(Object from, Object to);

  /// No description provided for @exWaymarksOnlyIn.
  ///
  /// In en, this message translates to:
  /// **'Only {from} can still lead to {to}, so {to} comes right after it.'**
  String exWaymarksOnlyIn(Object from, Object to);

  /// No description provided for @exWaymarksTaken.
  ///
  /// In en, this message translates to:
  /// **'{from} leads on to {to}, so no other link leaves {from} or reaches {to}.'**
  String exWaymarksTaken(Object from, Object to);

  /// No description provided for @exWaymarksConsecutive.
  ///
  /// In en, this message translates to:
  /// **'{from} is {a} and {to} is {b}, so {to} comes right after {from}.'**
  String exWaymarksConsecutive(Object from, Object to, Object a, Object b);

  /// No description provided for @exWaymarksApart.
  ///
  /// In en, this message translates to:
  /// **'{from} is {a} and {to} is {b}, not the next number, so {from} doesn\'t lead on to {to}.'**
  String exWaymarksApart(Object from, Object to, Object a, Object b);

  /// No description provided for @exWaymarksLoop.
  ///
  /// In en, this message translates to:
  /// **'{from} can\'t lead on to {to}: the chain through {from} starts at {to}, so that would close a loop.'**
  String exWaymarksLoop(Object from, Object to);

  /// No description provided for @exWaymarksNoFit.
  ///
  /// In en, this message translates to:
  /// **'{from} can\'t lead on to {to}: no number {to} can be is one more than a number {from} can be.'**
  String exWaymarksNoFit(Object from, Object to);

  /// No description provided for @exWaymarksNumberOn.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {nums}: its chain counts on from a shown number.'**
  String exWaymarksNumberOn(Object cell, Object nums);

  /// No description provided for @exWaymarksFailStuck.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} has no cell left to lead on to.'**
  String exWaymarksFailStuck(Object cell);

  /// No description provided for @exWaymarksFailNoPrev.
  ///
  /// In en, this message translates to:
  /// **'But then no cell can lead to {cell}.'**
  String exWaymarksFailNoPrev(Object cell);

  /// No description provided for @exWaymarksFailNumber.
  ///
  /// In en, this message translates to:
  /// **'But then no number fits {cell}.'**
  String exWaymarksFailNumber(Object cell);

  /// No description provided for @exWaymarksFailLoop.
  ///
  /// In en, this message translates to:
  /// **'But then the chain through {cell} closes a loop.'**
  String exWaymarksFailLoop(Object cell);

  /// No description provided for @exWaymarksFailLink.
  ///
  /// In en, this message translates to:
  /// **'But then the links at {from} and {to} clash.'**
  String exWaymarksFailLink(Object from, Object to);

  /// No description provided for @exWaymarksSupposeOn.
  ///
  /// In en, this message translates to:
  /// **'Suppose {from} led on to {to}.'**
  String exWaymarksSupposeOn(Object from, Object to);

  /// No description provided for @exWaymarksSupposeOff.
  ///
  /// In en, this message translates to:
  /// **'Suppose {from} didn\'t lead on to {to}.'**
  String exWaymarksSupposeOff(Object from, Object to);

  /// No description provided for @exWaymarksRefutedOff.
  ///
  /// In en, this message translates to:
  /// **'So {from} doesn\'t lead on to {to}.'**
  String exWaymarksRefutedOff(Object from, Object to);

  /// No description provided for @exWaymarksRefutedOn.
  ///
  /// In en, this message translates to:
  /// **'So {from} leads on to {to}.'**
  String exWaymarksRefutedOn(Object from, Object to);

  /// No description provided for @tagArrow.
  ///
  /// In en, this message translates to:
  /// **'arrow, arrows, pointer, direction'**
  String get tagArrow;

  /// No description provided for @exWaymarksNumbers.
  ///
  /// In en, this message translates to:
  /// **'{cell} can only be {nums}.'**
  String exWaymarksNumbers(Object cell, Object nums);

  /// No description provided for @polesName.
  ///
  /// In en, this message translates to:
  /// **'Poles'**
  String get polesName;

  /// No description provided for @polesTagline.
  ///
  /// In en, this message translates to:
  /// **'Give each tile a + and a − end, or none, to match the edge counts'**
  String get polesTagline;

  /// No description provided for @polesRules.
  ///
  /// In en, this message translates to:
  /// **'• The grid is cut into dominoes. Each domino is either charged, with a + at one end and a − at the other, or blank.\n• Two + cells never touch side by side, and neither do two − cells.\n• The numbers left of and above the grid tell how many + cells each row and column holds; the numbers right of and below it count the − cells. On hard boards some numbers are hidden.\n\nTap a cell to cycle: + → − → dot (blank) → empty. Right-click cycles back. Slide across cells to set them all in one go. A long press fills in the other end of every domino you started (a − across from a +, a dot across from a dot) and dots the rest of each line that has all its + and − cells. Dots are optional: the puzzle is done once every + and − is in place. A number fades once its line has that many.'**
  String get polesRules;

  /// No description provided for @tutPoles1.
  ///
  /// In en, this message translates to:
  /// **'The grid is cut into dominoes. Each one is either charged, with a + at one end and a − at the other, or blank. The numbers left and above count the + cells of each row and column, the numbers right and below count the − cells. Tap a cell to cycle +, −, dot (blank).'**
  String get tutPoles1;

  /// No description provided for @tutPoles2.
  ///
  /// In en, this message translates to:
  /// **'Two + cells never touch side by side, and neither do two − cells. That tells you which way round a domino goes: its + can\'t sit next to another +. Finish the board.'**
  String get tutPoles2;

  /// No description provided for @tutPoles3.
  ///
  /// In en, this message translates to:
  /// **'Add a line\'s two numbers: that many of its cells are charged. When the line already has that many, its other cells are blank; when it needs every cell that can still be charged, none of those is blank. Finish the board.'**
  String get tutPoles3;

  /// No description provided for @tutPoles4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with lines whose numbers are zero, or that need every cell they have, and remember that the other end of a domino is always the opposite.'**
  String get tutPoles4;

  /// No description provided for @tutPolesS1.
  ///
  /// In en, this message translates to:
  /// **'Think through every way to fill one line: its numbers, its dominoes and the rule that like ends never touch leave only a few. A value that no way puts into a cell is ruled out there. Look at the long rows of this board.'**
  String get tutPolesS1;

  /// No description provided for @tutPolesS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board: some numbers are hidden. When stuck, suppose a cell holds a + and follow on: if a line can\'t get its numbers or two like ends meet, that cell holds no +.'**
  String get tutPolesS2;

  /// No description provided for @tagCharge.
  ///
  /// In en, this message translates to:
  /// **'plus, minus, positive, negative, charge, electric, polarity, attract, repel'**
  String get tagCharge;

  /// No description provided for @exPolesPartner.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: the other end of its domino, {other}, is {opposite}.'**
  String exPolesPartner(Object cell, Object value, Object other, Object opposite);

  /// No description provided for @exPolesPartnerOut.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: the other end of its domino, {other}, can\'t be {opposite}.'**
  String exPolesPartnerOut(Object cell, Object value, Object other, Object opposite);

  /// No description provided for @exPolesRepel.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: it touches the {value} at {other}.'**
  String exPolesRepel(Object cell, Object value, Object other);

  /// No description provided for @exPolesRowDone.
  ///
  /// In en, this message translates to:
  /// **'Row {row} {count, plural, =0{has no {value} cells} =1{already has its {value} cell, so no other cell is {value}} other{already has all its {count} {value} cells, so no other cell is {value}}}.'**
  String exPolesRowDone(Object value, Object row, int count);

  /// No description provided for @exPolesColDone.
  ///
  /// In en, this message translates to:
  /// **'Column {col} {count, plural, =0{has no {value} cells} =1{already has its {value} cell, so no other cell is {value}} other{already has all its {count} {value} cells, so no other cell is {value}}}.'**
  String exPolesColDone(Object value, Object col, int count);

  /// No description provided for @exPolesRowNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: row {row} needs {count, plural, =1{a {value} cell, and only one cell can still be {value}} other{{count} {value} cells, and only that many cells can still be {value}}}.'**
  String exPolesRowNeed(Object cell, Object value, Object row, int count);

  /// No description provided for @exPolesColNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: column {col} needs {count, plural, =1{a {value} cell, and only one cell can still be {value}} other{{count} {value} cells, and only that many cells can still be {value}}}.'**
  String exPolesColNeed(Object cell, Object value, Object col, int count);

  /// No description provided for @exPolesRowBlank.
  ///
  /// In en, this message translates to:
  /// **'{cell} is blank: row {row} {count, plural, =0{has no cells with {plus} or {minus}} =1{already has its one cell with {plus} or {minus}} other{already has all its {count} cells with {plus} or {minus}}}.'**
  String exPolesRowBlank(Object cell, Object row, int count, Object plus, Object minus);

  /// No description provided for @exPolesColBlank.
  ///
  /// In en, this message translates to:
  /// **'{cell} is blank: column {col} {count, plural, =0{has no cells with {plus} or {minus}} =1{already has its one cell with {plus} or {minus}} other{already has all its {count} cells with {plus} or {minus}}}.'**
  String exPolesColBlank(Object cell, Object col, int count, Object plus, Object minus);

  /// No description provided for @exPolesRowCharged.
  ///
  /// In en, this message translates to:
  /// **'Row {row} needs {count, plural, =1{a cell with {plus} or {minus}, and only one cell can still hold one: it isn\'t blank} other{{count} cells with {plus} or {minus}, and only that many can still hold one: none of them is blank}}.'**
  String exPolesRowCharged(Object row, int count, Object plus, Object minus);

  /// No description provided for @exPolesColCharged.
  ///
  /// In en, this message translates to:
  /// **'Column {col} needs {count, plural, =1{a cell with {plus} or {minus}, and only one cell can still hold one: it isn\'t blank} other{{count} cells with {plus} or {minus}, and only that many can still hold one: none of them is blank}}.'**
  String exPolesColCharged(Object col, int count, Object plus, Object minus);

  /// No description provided for @exPolesLast.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: nothing else is left for it.'**
  String exPolesLast(Object cell, Object value);

  /// No description provided for @exPolesRowFill.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: no way of filling row {row} that fits its numbers puts it there.'**
  String exPolesRowFill(Object cell, Object value, Object row);

  /// No description provided for @exPolesColFill.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: no way of filling column {col} that fits its numbers puts it there.'**
  String exPolesColFill(Object cell, Object value, Object col);

  /// No description provided for @exPolesFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then nothing fits in {cell}.'**
  String exPolesFailEmpty(Object cell);

  /// No description provided for @exPolesFailRowMany.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} has too many {value} cells (it needs {count}).'**
  String exPolesFailRowMany(Object row, Object value, int count);

  /// No description provided for @exPolesFailColMany.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} has too many {value} cells (it needs {count}).'**
  String exPolesFailColMany(Object col, Object value, int count);

  /// No description provided for @exPolesFailRowFew.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can\'t get enough {value} cells (it needs {count}).'**
  String exPolesFailRowFew(Object row, Object value, int count);

  /// No description provided for @exPolesFailColFew.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can\'t get enough {value} cells (it needs {count}).'**
  String exPolesFailColFew(Object col, Object value, int count);

  /// No description provided for @exPolesFailRowFill.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can\'t be filled to fit its numbers.'**
  String exPolesFailRowFill(Object row);

  /// No description provided for @exPolesFailColFill.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can\'t be filled to fit its numbers.'**
  String exPolesFailColFill(Object col);

  /// No description provided for @mercuryName.
  ///
  /// In en, this message translates to:
  /// **'Mercury'**
  String get mercuryName;

  /// No description provided for @mercuryTagline.
  ///
  /// In en, this message translates to:
  /// **'Fill the tubes from the bulb up to match the counts'**
  String get mercuryTagline;

  /// No description provided for @mercuryRules.
  ///
  /// In en, this message translates to:
  /// **'• The grid is covered with tubes, straight or bent, each starting at a round bulb.\n• Fill some cells with mercury. In every tube it starts at the bulb and goes on without gaps, as far as you like: a tube may stay empty, fill part of the way or fill up to its tip.\n• The numbers outside the grid tell how many filled cells each row and column holds. On harder boards some are hidden.\n\nTap a cell to cycle: mercury → empty (your note) → unmarked. Right-click cycles back. Slide across cells to fill them all in one go. A long press fills every cell between your mercury and its bulb, and marks empty the cells past your empty marks and in rows and columns that have all their mercury. Empty marks are optional: the puzzle is done once all the mercury is in place.'**
  String get mercuryRules;

  /// No description provided for @famFilling.
  ///
  /// In en, this message translates to:
  /// **'Filling'**
  String get famFilling;

  /// No description provided for @famFillingAbout.
  ///
  /// In en, this message translates to:
  /// **'Fill each container from one end up to a level so that the counts outside come out'**
  String get famFillingAbout;

  /// No description provided for @tagTemperature.
  ///
  /// In en, this message translates to:
  /// **'temperature, heat, fever, degrees, gauge, tube, bulb, mercury, fill, level'**
  String get tagTemperature;

  /// No description provided for @tutMercury1.
  ///
  /// In en, this message translates to:
  /// **'The grid is covered with tubes, and mercury fills each one from its round bulb. The numbers outside tell how many filled cells each row and column holds. Tap a cell to fill it, tap again to mark it empty.'**
  String get tutMercury1;

  /// No description provided for @tutMercury2.
  ///
  /// In en, this message translates to:
  /// **'Mercury always starts at the bulb and leaves no gaps: when a cell is filled, so is every cell between it and the bulb, even round a bend. And a cell left empty keeps the rest of its tube empty, up to the tip. Finish the board.'**
  String get tutMercury2;

  /// No description provided for @tutMercury3.
  ///
  /// In en, this message translates to:
  /// **'Think ahead: filling a cell fills everything back to its bulb. When that would put more filled cells into a row or column than its number allows, the cell stays empty. Leaving a cell empty empties its tube up to the tip, so when that would leave a line short, the cell is filled. Finish the board.'**
  String get tutMercury3;

  /// No description provided for @tutMercury4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with rows and columns that are empty or full, fill back to the bulbs, and before you fill a cell, count how much mercury it brings along.'**
  String get tutMercury4;

  /// No description provided for @tutMercuryS1.
  ///
  /// In en, this message translates to:
  /// **'Two lines that share several tubes are worth counting together: each shared tube fills them in a set order from its bulb, so not every split of mercury between them is possible. Here columns D and E share three tubes. Try the ways those tubes can make both numbers at once: a cell that comes out the same every time is settled.'**
  String get tutMercuryS1;

  /// No description provided for @tutMercuryS2.
  ///
  /// In en, this message translates to:
  /// **'A medium board: some counts are hidden, and some steps need two lines counted together. Look for rows and columns that share tubes, such as a tube that bends from one into the other.'**
  String get tutMercuryS2;

  /// No description provided for @tutMercuryS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board: more counts are hidden. When stuck, suppose a cell is filled and fill back to its bulb: if a row or column overflows or can no longer reach its count, that cell stays empty.'**
  String get tutMercuryS3;

  /// No description provided for @exMercurySupposeFull.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were filled.'**
  String exMercurySupposeFull(Object cell);

  /// No description provided for @exMercurySupposeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} stayed empty.'**
  String exMercurySupposeEmpty(Object cell);

  /// No description provided for @exMercuryRefutedFull.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays empty: filling it leads to a contradiction.'**
  String exMercuryRefutedFull(Object cell);

  /// No description provided for @exMercuryRefutedEmpty.
  ///
  /// In en, this message translates to:
  /// **'{cell} is filled: leaving it empty leads to a contradiction.'**
  String exMercuryRefutedEmpty(Object cell);

  /// No description provided for @exMercuryToBulb.
  ///
  /// In en, this message translates to:
  /// **'{cell} is filled: the mercury at {other} reaches it from the bulb, with no gaps.'**
  String exMercuryToBulb(Object cell, Object other);

  /// No description provided for @exMercuryPastEmpty.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays empty: {other}, nearer the bulb of the same tube, is empty, and the mercury never jumps a gap.'**
  String exMercuryPastEmpty(Object cell, Object other);

  /// No description provided for @exMercuryRowDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays empty: row {row} {count, plural, =0{holds no filled cells} =1{already has its filled cell} other{already has all its {count} filled cells}}.'**
  String exMercuryRowDone(Object cell, Object row, int count);

  /// No description provided for @exMercuryColDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays empty: column {col} {count, plural, =0{holds no filled cells} =1{already has its filled cell} other{already has all its {count} filled cells}}.'**
  String exMercuryColDone(Object cell, Object col, int count);

  /// No description provided for @exMercuryRowNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is filled: row {row} needs {count, plural, =1{a filled cell} other{{count} filled cells}}, and only that many cells are left.'**
  String exMercuryRowNeed(Object cell, Object row, int count);

  /// No description provided for @exMercuryColNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is filled: column {col} needs {count, plural, =1{a filled cell} other{{count} filled cells}}, and only that many cells are left.'**
  String exMercuryColNeed(Object cell, Object col, int count);

  /// No description provided for @exMercuryTooMuchRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays empty: filling it back to its bulb would fill {count, plural, =1{a cell} other{{count} cells}} of row {row}, which {need, plural, =0{already has all its filled cells} =1{needs only one more} other{needs only {need} more}}.'**
  String exMercuryTooMuchRow(Object cell, Object row, int count, int need);

  /// No description provided for @exMercuryTooMuchCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays empty: filling it back to its bulb would fill {count, plural, =1{a cell} other{{count} cells}} of column {col}, which {need, plural, =0{already has all its filled cells} =1{needs only one more} other{needs only {need} more}}.'**
  String exMercuryTooMuchCol(Object cell, Object col, int count, int need);

  /// No description provided for @exMercuryTooLittleRow.
  ///
  /// In en, this message translates to:
  /// **'{cell} is filled: empty, it would keep {count, plural, =1{a cell} other{{count} cells}} of row {row} empty up to the tip, and the row could no longer reach its count.'**
  String exMercuryTooLittleRow(Object cell, Object row, int count);

  /// No description provided for @exMercuryTooLittleCol.
  ///
  /// In en, this message translates to:
  /// **'{cell} is filled: empty, it would keep {count, plural, =1{a cell} other{{count} cells}} of column {col} empty up to the tip, and the column could no longer reach its count.'**
  String exMercuryTooLittleCol(Object cell, Object col, int count);

  /// No description provided for @exMercuryLinesRows.
  ///
  /// In en, this message translates to:
  /// **'rows {a} and {b}'**
  String exMercuryLinesRows(Object a, Object b);

  /// No description provided for @exMercuryLinesCols.
  ///
  /// In en, this message translates to:
  /// **'columns {a} and {b}'**
  String exMercuryLinesCols(Object a, Object b);

  /// No description provided for @exMercuryLinesRowCol.
  ///
  /// In en, this message translates to:
  /// **'row {row} and column {col}'**
  String exMercuryLinesRowCol(Object row, Object col);

  /// No description provided for @exMercuryPairFull.
  ///
  /// In en, this message translates to:
  /// **'{cell} is filled: {lines} share tubes, and counted together, their numbers can only both come out with this cell filled.'**
  String exMercuryPairFull(Object cell, Object lines);

  /// No description provided for @exMercuryPairEmpty.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays empty: {lines} share tubes, and counted together, their numbers can only both come out with this cell empty.'**
  String exMercuryPairEmpty(Object cell, Object lines);

  /// No description provided for @exMercuryFailOrder.
  ///
  /// In en, this message translates to:
  /// **'But then {full} is filled while {empty}, nearer the bulb of the same tube, stays empty.'**
  String exMercuryFailOrder(Object full, Object empty);

  /// No description provided for @exMercuryFailRowMany.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} gets more than {count} filled cells.'**
  String exMercuryFailRowMany(Object row, int count);

  /// No description provided for @exMercuryFailColMany.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} gets more than {count} filled cells.'**
  String exMercuryFailColMany(Object col, int count);

  /// No description provided for @exMercuryFailRowFew.
  ///
  /// In en, this message translates to:
  /// **'But then row {row} can no longer get {count} filled cells.'**
  String exMercuryFailRowFew(Object row, int count);

  /// No description provided for @exMercuryFailColFew.
  ///
  /// In en, this message translates to:
  /// **'But then column {col} can no longer get {count} filled cells.'**
  String exMercuryFailColFew(Object col, int count);

  /// No description provided for @exMercuryFailPair.
  ///
  /// In en, this message translates to:
  /// **'But then the numbers of {lines} can no longer both come out.'**
  String exMercuryFailPair(Object lines);

  /// No description provided for @nightfallName.
  ///
  /// In en, this message translates to:
  /// **'Nightfall'**
  String get nightfallName;

  /// No description provided for @nightfallTagline.
  ///
  /// In en, this message translates to:
  /// **'Tap the windows until the whole house goes dark'**
  String get nightfallTagline;

  /// No description provided for @nightfallRules.
  ///
  /// In en, this message translates to:
  /// **'• Every cell is a window, lit or dark.\n• Tapping a window flips it and its neighbours above, below, left and right: lit windows go dark, dark ones light up.\n• Make every window dark, within the move limit if the game has one.\n\nThe order of taps never matters, and tapping a window twice changes nothing. When the edges wrap around, a window on the edge also flips the one across the board.'**
  String get nightfallRules;

  /// No description provided for @nightfallHintWhy.
  ///
  /// In en, this message translates to:
  /// **'Tap the highlighted window: it is one of the taps of a way out with the fewest taps. Their order never matters.'**
  String get nightfallHintWhy;

  /// No description provided for @nightfallHintBack.
  ///
  /// In en, this message translates to:
  /// **'From here the moves left aren\'t enough, so this move takes back the taps that no best way out keeps. The highlighted window comes next.'**
  String get nightfallHintBack;

  /// No description provided for @nightfallEdges.
  ///
  /// In en, this message translates to:
  /// **'Edges'**
  String get nightfallEdges;

  /// No description provided for @nightfallEdgesFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get nightfallEdgesFlat;

  /// No description provided for @nightfallEdgesFlatHint.
  ///
  /// In en, this message translates to:
  /// **'Windows on the edge have fewer neighbours.'**
  String get nightfallEdgesFlatHint;

  /// No description provided for @nightfallEdgesWrap.
  ///
  /// In en, this message translates to:
  /// **'Wrap around'**
  String get nightfallEdgesWrap;

  /// No description provided for @nightfallEdgesWrapHint.
  ///
  /// In en, this message translates to:
  /// **'The edges join up: a window on the edge also flips the one across the board.'**
  String get nightfallEdgesWrapHint;

  /// No description provided for @nightfallGoalMoves.
  ///
  /// In en, this message translates to:
  /// **'Move limit'**
  String get nightfallGoalMoves;

  /// No description provided for @nightfallGoalMovesHint.
  ///
  /// In en, this message translates to:
  /// **'Make it dark within a few moves more than the fewest (none more on hard).'**
  String get nightfallGoalMovesHint;

  /// No description provided for @nightfallGoalFree.
  ///
  /// In en, this message translates to:
  /// **'Free play'**
  String get nightfallGoalFree;

  /// No description provided for @nightfallGoalFreeHint.
  ///
  /// In en, this message translates to:
  /// **'No limit: take as many moves as you need.'**
  String get nightfallGoalFreeHint;

  /// No description provided for @nightfallMoves.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} move} other{{count} moves}}'**
  String nightfallMoves(int count);

  /// No description provided for @nightfallFewest.
  ///
  /// In en, this message translates to:
  /// **'Dark in the fewest moves!'**
  String get nightfallFewest;

  /// No description provided for @tutNightfall1.
  ///
  /// In en, this message translates to:
  /// **'A tap flips a window and its neighbours above, below, left and right: lit windows go dark, dark ones light up. Tap the middle window to make every window dark.'**
  String get tutNightfall1;

  /// No description provided for @tutNightfall2.
  ///
  /// In en, this message translates to:
  /// **'A window on the edge or in a corner has fewer neighbours, so a tap there flips fewer windows. Make every window dark.'**
  String get tutNightfall2;

  /// No description provided for @tutNightfall3.
  ///
  /// In en, this message translates to:
  /// **'Two taps that flip the same window leave it as it was. The order of taps never matters, and tapping a window twice changes nothing, so each window needs one tap or none.'**
  String get tutNightfall3;

  /// No description provided for @tutNightfall4.
  ///
  /// In en, this message translates to:
  /// **'A real board. The counter shows your moves and the limit: a few more than the fewest that make every window dark. Undo gives a move back.'**
  String get tutNightfall4;

  /// No description provided for @tutNightfallS1.
  ///
  /// In en, this message translates to:
  /// **'Chase the lights down: for each lit window in the top row, tap the window right below it, and the top row goes dark. Do the same for each row in turn, down to the bottom.'**
  String get tutNightfallS1;

  /// No description provided for @tutNightfallS2.
  ///
  /// In en, this message translates to:
  /// **'Here a chase leaves lit windows in the bottom row: the top row needs a tap too. Tap the marked window first, then chase the lights down again.'**
  String get tutNightfallS2;

  /// No description provided for @tutNightfallS3.
  ///
  /// In en, this message translates to:
  /// **'A real board with no move limit. Chase the lights down; if some stay lit in the bottom row, start over with a tap or two in the top row and chase again, until the bottom row goes dark too.'**
  String get tutNightfallS3;

  /// No description provided for @tagSwitch.
  ///
  /// In en, this message translates to:
  /// **'lights, switch, toggle, on and off, dark, night, windows, flip, invert'**
  String get tagSwitch;

  /// No description provided for @glideName.
  ///
  /// In en, this message translates to:
  /// **'Glide'**
  String get glideName;

  /// No description provided for @glideTagline.
  ///
  /// In en, this message translates to:
  /// **'Slide the tiles through the gap until they are back in order'**
  String get glideTagline;

  /// No description provided for @glideRules.
  ///
  /// In en, this message translates to:
  /// **'• The frame holds numbered tiles and one gap.\n• Tap a tile next to the gap to slide it in. Tapping a tile further along the gap\'s row or column slides it and every tile between at once. You can also swipe, or use the arrow keys.\n• Put the tiles in order: 1, 2, 3, … along each row from the top, with the gap in the bottom right corner.\n\nEvery tile that moves counts as a move. With colored tiles, rebuild the gradient instead: each tile belongs where its color fits.'**
  String get glideRules;

  /// No description provided for @glideHintWhy.
  ///
  /// In en, this message translates to:
  /// **'This move slides a tile into the highlighted gap: the next move of a way to put the board in order.'**
  String get glideHintWhy;

  /// No description provided for @glideHintBack.
  ///
  /// In en, this message translates to:
  /// **'From here the moves left aren\'t enough, so this move takes moves back to where they still are. The highlighted tile moves next.'**
  String get glideHintBack;

  /// No description provided for @glideFace.
  ///
  /// In en, this message translates to:
  /// **'Tiles'**
  String get glideFace;

  /// No description provided for @glideFaceNumbers.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get glideFaceNumbers;

  /// No description provided for @glideFaceNumbersHint.
  ///
  /// In en, this message translates to:
  /// **'Numbered tiles, 1 in the top left corner.'**
  String get glideFaceNumbersHint;

  /// No description provided for @glideFaceColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get glideFaceColors;

  /// No description provided for @glideFaceColorsHint.
  ///
  /// In en, this message translates to:
  /// **'Tiles of a gradient: put each color where it fits.'**
  String get glideFaceColorsHint;

  /// No description provided for @glideGoalFree.
  ///
  /// In en, this message translates to:
  /// **'Free play'**
  String get glideGoalFree;

  /// No description provided for @glideGoalFreeHint.
  ///
  /// In en, this message translates to:
  /// **'No limit: take as many moves as you need.'**
  String get glideGoalFreeHint;

  /// No description provided for @glideGoalMoves.
  ///
  /// In en, this message translates to:
  /// **'Move limit'**
  String get glideGoalMoves;

  /// No description provided for @glideGoalMovesHint.
  ///
  /// In en, this message translates to:
  /// **'Finish within a limit: twice the best way out on easy, 1.5 times on medium, 1.25 times on hard.'**
  String get glideGoalMovesHint;

  /// No description provided for @glideMoves.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} move} other{{count} moves}}'**
  String glideMoves(int count);

  /// No description provided for @glideFewest.
  ///
  /// In en, this message translates to:
  /// **'In order in the fewest moves!'**
  String get glideFewest;

  /// No description provided for @tutGlide1.
  ///
  /// In en, this message translates to:
  /// **'The frame has one gap. Tap the marked tile next to it to slide it into the gap. The goal: the tiles in order, 1, 2, 3, … row by row, with the gap at the end.'**
  String get tutGlide1;

  /// No description provided for @tutGlide2.
  ///
  /// In en, this message translates to:
  /// **'A tile further along the gap\'s row or column slides too: tap the marked tile, and it moves along with every tile between it and the gap.'**
  String get tutGlide2;

  /// No description provided for @tutGlide3.
  ///
  /// In en, this message translates to:
  /// **'You can also swipe a tile toward the gap, or swipe anywhere to slide the tile that can go that way. Swipe the marked tile up, then the tile below it.'**
  String get tutGlide3;

  /// No description provided for @tutGlide4.
  ///
  /// In en, this message translates to:
  /// **'Now a few tiles are out of place. Put them back in order: tiles only ever move into the gap, so think about where the gap has to go.'**
  String get tutGlide4;

  /// No description provided for @tutGlide5.
  ///
  /// In en, this message translates to:
  /// **'A real board. The counter shows your moves and the limit; every tile that moves counts. Undo gives moves back.'**
  String get tutGlide5;

  /// No description provided for @tutGlideS1.
  ///
  /// In en, this message translates to:
  /// **'Big boards go row by row: put 1, 2, 3 and 4 into the top row, then leave that row alone. What is left is a smaller board; solve it the same way.'**
  String get tutGlideS1;

  /// No description provided for @tutGlideS2.
  ///
  /// In en, this message translates to:
  /// **'The end of a row is the tricky part: 1, 2 and 3 are home, but 4 can\'t get past 3 without moving it. Put 4 where 3 belongs first and 3 right below it, then slide both in together: 4 to the right, 3 up.'**
  String get tutGlideS2;

  /// No description provided for @tutGlideS3.
  ///
  /// In en, this message translates to:
  /// **'A real board. Place the top row, then the left column, then the next row, so the board keeps shrinking. The last two tiles of a column go in together, like the end of a row turned on its side. A small corner is left at the end: circle its tiles round until they fall into place.'**
  String get tutGlideS3;

  /// No description provided for @layersName.
  ///
  /// In en, this message translates to:
  /// **'Layers'**
  String get layersName;

  /// No description provided for @layersTagline.
  ///
  /// In en, this message translates to:
  /// **'Strokes over strokes: the last one shows'**
  String get layersTagline;

  /// No description provided for @layersRules.
  ///
  /// In en, this message translates to:
  /// **'• Every row and every column was painted once, from end to end, in the color of the stroke at its start.\n• The strokes came one after another, in an order you don\'t know. A later stroke covers an earlier one, so each cell has the color of whichever of its row and column came last.\n• Some cells are shown from the start (with a dot). Paint the rest.\n• A stroke with a question mark hides its color: work it out.\n\nPick a color in the palette and tap cells to paint them (tap again to clear), or tap a cell to cycle through the colors. Slide across cells to paint them all.'**
  String get layersRules;

  /// No description provided for @tutLayers1.
  ///
  /// In en, this message translates to:
  /// **'Every row and every column was painted once, end to end, in the color of the stroke at its start. The strokes came one after another, and the last one over a cell is the one you see. When a cell\'s row and column have the same color, the cell can only be that color. Pick a color in the palette and paint the empty cells.'**
  String get tutLayers1;

  /// No description provided for @tutLayers2.
  ///
  /// In en, this message translates to:
  /// **'A shown cell tells you which of its two strokes came later. A1 has row 1\'s color, so row 1 was painted after column A. A3 has column A\'s color: column A came after row 3. C3 has row 3\'s: row 3 came after column C. So row 1 came after column C too, and C1 gets row 1\'s color. Finish the board.'**
  String get tutLayers2;

  /// No description provided for @tutLayers3.
  ///
  /// In en, this message translates to:
  /// **'A stroke with a question mark hides its color. A1 doesn\'t have column A\'s color, so row 1 was painted after column A, and A1 shows row 1\'s color. Now B1\'s row and column have the same color. Finish the board.'**
  String get tutLayers3;

  /// No description provided for @tutLayers4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Paint the cells whose row and column share a color, then follow the order around rectangles of shown cells.'**
  String get tutLayers4;

  /// No description provided for @tutLayersS1.
  ///
  /// In en, this message translates to:
  /// **'The order also runs through cells that don\'t show it. If row 2 came after column B and column B after row 5, then row 2 came after row 5, even if no cell says so. Chains like that settle cells no single rectangle reaches. Some strokes hide their color here: read it from a cell where that line came last.'**
  String get tutLayersS1;

  /// No description provided for @tutLayersS2.
  ///
  /// In en, this message translates to:
  /// **'When nothing else helps, try a color: suppose a hidden stroke had one color, or a cell one of its two, and follow the order until it runs in a circle (a stroke would come after itself) or a cell has no color left. Then it\'s the other way.'**
  String get tutLayersS2;

  /// No description provided for @exLayersSame.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: row {row} and column {col} both have {value}, so it doesn\'t matter which came last.'**
  String exLayersSame(Object cell, Object value, Object row, Object col);

  /// No description provided for @exLayersOptions.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: of the colors row {row} and column {col} can have, only {value} is left for it.'**
  String exLayersOptions(Object cell, Object value, Object row, Object col);

  /// No description provided for @exLayersSeen.
  ///
  /// In en, this message translates to:
  /// **'{cell} doesn\'t have the color of {bKind, select, row{row {b}} other{column {b}}}, so {aKind, select, row{row {a}} other{column {a}}} was painted after it.'**
  String exLayersSeen(Object cell, Object a, String aKind, Object b, String bKind);

  /// No description provided for @exLayersLater.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: {aKind, select, row{row {a}} other{column {a}}} was painted after {bKind, select, row{row {b}} other{column {b}}}, so its {value} covers the cell.'**
  String exLayersLater(Object cell, Object value, Object a, String aKind, Object b, String bKind);

  /// No description provided for @exLayersLineColor.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, row{Row {line}} other{Column {line}}} has {value}: it came after {otherKind, select, row{row {other}} other{column {other}}}, so it shows at {cell}, which is {value}.'**
  String exLayersLineColor(Object line, String kind, Object value, Object cell, Object other, String otherKind);

  /// No description provided for @exLayersRectangle.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: {aKind, select, row{row {a} was painted after column {b}, column {b} after row {c}, and row {c} after column {d}, so row {a} came after column {d}} other{column {a} was painted after row {b}, row {b} after column {c}, and column {c} after row {d}, so column {a} came after row {d}}}.'**
  String exLayersRectangle(Object cell, Object value, Object a, String aKind, Object b, Object c, Object d);

  /// No description provided for @exLayersChain.
  ///
  /// In en, this message translates to:
  /// **'{aKind, select, row{Row {a}} other{Column {a}}} was painted after {bKind, select, row{row {b}} other{column {b}}}, and {bKind, select, row{row {b}} other{column {b}}} after {cKind, select, row{row {c}} other{column {c}}}, so {aKind, select, row{row {a}} other{column {a}}} came after {cKind, select, row{row {c}} other{column {c}}} too.'**
  String exLayersChain(Object a, String aKind, Object b, String bKind, Object c, String cKind);

  /// No description provided for @exLayersOnly.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: every other color leads to a contradiction.'**
  String exLayersOnly(Object cell, Object value);

  /// No description provided for @exLayersOnlyLine.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, row{Row {line}} other{Column {line}}} has {value}: every other color leads to a contradiction.'**
  String exLayersOnlyLine(Object line, String kind, Object value);

  /// No description provided for @exLayersSupposeLine.
  ///
  /// In en, this message translates to:
  /// **'Suppose {kind, select, row{row {line}} other{column {line}}} had {value}.'**
  String exLayersSupposeLine(Object line, String kind, Object value);

  /// No description provided for @exLayersRefutedLine.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, row{Row {line}} other{Column {line}}} can\'t have {value}: it leads to a contradiction.'**
  String exLayersRefutedLine(Object line, String kind, Object value);

  /// No description provided for @exLayersFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no color fits {cell}.'**
  String exLayersFailEmpty(Object cell);

  /// No description provided for @exLayersFailLine.
  ///
  /// In en, this message translates to:
  /// **'But then no color fits {kind, select, row{row {line}} other{column {line}}}.'**
  String exLayersFailLine(Object line, String kind);

  /// No description provided for @exLayersFailCycle.
  ///
  /// In en, this message translates to:
  /// **'But then {aKind, select, row{row {a}} other{column {a}}} and {bKind, select, row{row {b}} other{column {b}}} would each have been painted after the other.'**
  String exLayersFailCycle(Object a, String aKind, Object b, String bKind);

  /// No description provided for @starsName.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get starsName;

  /// No description provided for @starsTagline.
  ///
  /// In en, this message translates to:
  /// **'Two stars per row, column and region'**
  String get starsTagline;

  /// No description provided for @starsRules.
  ///
  /// In en, this message translates to:
  /// **'• Place exactly two stars in every row, every column and every colored region.\n• Stars may not touch each other, not even diagonally.\n\nTap a cell to cycle empty → dot (your \"no star here\" note) → star. Right-click cycles back. Slide across cells to mark them all in one go. A long press puts a dot on every cell the placed stars rule out.'**
  String get starsRules;

  /// No description provided for @famCrowns.
  ///
  /// In en, this message translates to:
  /// **'Crowns'**
  String get famCrowns;

  /// No description provided for @famCrownsAbout.
  ///
  /// In en, this message translates to:
  /// **'Crowns or stars in every row, column and region, never touching'**
  String get famCrownsAbout;

  /// No description provided for @tutStars1.
  ///
  /// In en, this message translates to:
  /// **'Put exactly two stars in every row, every column and every colored region. Stars never touch, not even at the corners. Only the highlighted row still needs its stars: columns that already have two and cells next to a star are out, which leaves two cells. Tap each twice: first a dot, then a star.'**
  String get tutStars1;

  /// No description provided for @tutStars2.
  ///
  /// In en, this message translates to:
  /// **'Stars never touch, not even diagonally. Tap once to put a dot (your \"no star here\" note) on each cell around this star.'**
  String get tutStars2;

  /// No description provided for @tutStars2How.
  ///
  /// In en, this message translates to:
  /// **'Tap each highlighted cell once: they all touch the star, so each gets a dot.'**
  String get tutStars2How;

  /// No description provided for @tutStars3.
  ///
  /// In en, this message translates to:
  /// **'The other cells of this row are ruled out, leaving three free cells side by side. Two stars that may not touch only fit at both ends: place them.'**
  String get tutStars3;

  /// No description provided for @tutStars3How.
  ///
  /// In en, this message translates to:
  /// **'Two stars that may not touch fit in three cells side by side only at both ends, not in the middle. Tap each of the two end cells until its star shows.'**
  String get tutStars3How;

  /// No description provided for @tutStars4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Dot the cells you can rule out, and look for rows, columns or regions with just as many free cells as they still need stars, and for three free cells side by side, where the stars go at the ends. A long press dots everything the placed stars rule out.'**
  String get tutStars4;

  /// No description provided for @tutStarsS1.
  ///
  /// In en, this message translates to:
  /// **'Count regions in bands. When two regions lie entirely inside two neighbouring rows, they need all four stars of those rows, so every other cell of the two rows gets a dot. It works with one row or three, and with columns too. And the other way round: if only two regions reach into two rows, those regions have no stars outside them.'**
  String get tutStarsS1;

  /// No description provided for @tutStarsS2.
  ///
  /// In en, this message translates to:
  /// **'Look at what a star would do. A star dots the cells around it and counts toward its row, column and region. If that would leave some row, column or region without room for the stars it still needs, the cell gets a dot. Try it on the cells next to a small region.'**
  String get tutStarsS2;

  /// No description provided for @tutStarsS3.
  ///
  /// In en, this message translates to:
  /// **'On hard boards you sometimes have to try: suppose a cell has a star and follow the rules. If that runs into a contradiction (two stars touching, or a row with no room left), the cell gets a dot. Explain mode shows such chains step by step.'**
  String get tutStarsS3;

  /// No description provided for @exStarsSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} had a star.'**
  String exStarsSuppose(Object cell);

  /// No description provided for @exStarsRefuted.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: a star there leads to a contradiction.'**
  String exStarsRefuted(Object cell);

  /// No description provided for @exStarsTouch.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: it touches the star in {a}.'**
  String exStarsTouch(Object cell, Object a);

  /// No description provided for @exStarsFull.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: {kind, select, row{row {unit}} col{column {unit}} other{the region at {unit}}} already has both its stars.'**
  String exStarsFull(Object cell, String kind, Object unit);

  /// No description provided for @exStarsFill.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a star: {kind, select, row{row {unit}} col{column {unit}} other{the region at {unit}}} has just as many free cells left as it still needs stars.'**
  String exStarsFill(Object cell, String kind, Object unit);

  /// No description provided for @exStarsSqueeze.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a star: without it, the free cells of {kind, select, row{row {unit}} col{column {unit}} other{the region at {unit}}} can\'t hold its two stars apart.'**
  String exStarsSqueeze(Object cell, String kind, Object unit);

  /// No description provided for @exStarsAttack.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: a star there would leave {kind, select, row{row {unit}} col{column {unit}} other{the region at {unit}}} too little room for its stars.'**
  String exStarsAttack(Object cell, String kind, Object unit);

  /// No description provided for @exStarsBandIn.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: {kind, select, row{a whole region lies inside row {from}, so it takes both of the row\'s stars} rows{as many whole regions lie inside rows {from}–{to} as there are rows, so they take all the stars there} col{a whole region lies inside column {from}, so it takes both of the column\'s stars} other{as many whole regions lie inside columns {from}–{to} as there are columns, so they take all the stars there}}.'**
  String exStarsBandIn(Object cell, String kind, Object from, Object to);

  /// No description provided for @exStarsBandOut.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets a dot: {kind, select, row{only one region reaches into row {from}, so both its stars are in that row} rows{only as many regions reach into rows {from}–{to} as there are rows, so all their stars are there} col{only one region reaches into column {from}, so both its stars are in that column} other{only as many regions reach into columns {from}–{to} as there are columns, so all their stars are there}}.'**
  String exStarsBandOut(Object cell, String kind, Object from, Object to);

  /// No description provided for @exStarsFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then {kind, select, row{row {unit}} col{column {unit}} other{the region at {unit}}} has no room left for its stars.'**
  String exStarsFailEmpty(String kind, Object unit);

  /// No description provided for @exStarsFailClash.
  ///
  /// In en, this message translates to:
  /// **'But then the stars in {a} and {b} touch.'**
  String exStarsFailClash(Object a, Object b);

  /// No description provided for @exStarsFailBand.
  ///
  /// In en, this message translates to:
  /// **'But then the regions can\'t give {kind, select, row{row {from}} rows{rows {from}–{to}} col{column {from}} other{columns {from}–{to}}} the right number of stars.'**
  String exStarsFailBand(String kind, Object from, Object to);

  /// No description provided for @parcelsName.
  ///
  /// In en, this message translates to:
  /// **'Parcels'**
  String get parcelsName;

  /// No description provided for @parcelsTagline.
  ///
  /// In en, this message translates to:
  /// **'Split the land into plots of one size'**
  String get parcelsTagline;

  /// No description provided for @parcelsRules.
  ///
  /// In en, this message translates to:
  /// **'• Divide the grid into regions that all have the size shown under the board.\n• A number tells how many of its cell\'s four sides are borders. The outline of the grid counts as a border.\n• Every border lies between two different regions.\n\nTap between two dots to draw a border, tap again to mark it with a cross (your \"same region\" note), and once more to clear it. Drag from dot to dot to draw several borders, or to erase them if you start on one. A region closed off at the right size is shaded.'**
  String get parcelsRules;

  /// No description provided for @parcelsRegionCells.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Regions of {count} cell} other{Regions of {count} cells}}'**
  String parcelsRegionCells(int count);

  /// No description provided for @tutParcels1.
  ///
  /// In en, this message translates to:
  /// **'Divide the grid into regions of 4 cells. A number tells how many sides of its cell are borders, and the outline counts. This 1 already has its one border, the outline, so its other three sides are open: its region is the four cells around it. Tap between two dots to draw a border, or drag from dot to dot.'**
  String get tutParcels1;

  /// No description provided for @tutParcels2.
  ///
  /// In en, this message translates to:
  /// **'A piece that has its 4 cells is closed off by borders. Two pieces that together would have more than 4 cells get a border between them, and a piece that still needs cells but has one way out must take it. Tap a side twice for a cross: your note that both cells share a region.'**
  String get tutParcels2;

  /// No description provided for @tutParcels4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Start at the numbers, close off every piece that has its cells, and split pieces that would grow too big. The size of the regions is shown under the board.'**
  String get tutParcels4;

  /// No description provided for @tutParcels3.
  ///
  /// In en, this message translates to:
  /// **'Think of every way a piece can still grow. The 2 in the corner already has its two borders, the outline, so its region takes the cells right of it and below it. That piece needs one more cell: taking the cell with the other 2 would give that 2 three borders, so the only way left is down.'**
  String get tutParcels3;

  /// No description provided for @tutParcelsS1.
  ///
  /// In en, this message translates to:
  /// **'On a real board: for a piece that still has to grow, go through every region of the right size it could become, keeping the numbers inside it right. A side that is a border in all of them is a border, and a side inside all of them is open.'**
  String get tutParcelsS1;

  /// No description provided for @tutParcelsS2.
  ///
  /// In en, this message translates to:
  /// **'On hard boards you sometimes have to try: suppose a side is a border, or isn\'t, and follow the rules. If that leads to a contradiction, such as a number with too many borders or an area that can\'t be split into whole regions, the other choice is right. Explain mode shows such chains step by step.'**
  String get tutParcelsS2;

  /// No description provided for @exParcelsClueDone.
  ///
  /// In en, this message translates to:
  /// **'{edge} is no border: {cell} {count, plural, =0{shows 0, so none of its sides is a border} =1{already has its one border} =2{already has both of its borders} other{already has all {count} of its borders}}.'**
  String exParcelsClueDone(Object edge, Object cell, int count);

  /// No description provided for @exParcelsClueNeed.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a border: {cell} needs {count, plural, =1{a border} other{{count} borders}}, and only that many of its sides can still be one.'**
  String exParcelsClueNeed(Object edge, Object cell, int count);

  /// No description provided for @exParcelsSamePiece.
  ///
  /// In en, this message translates to:
  /// **'{edge} is no border: {a} and {b} are in one region already.'**
  String exParcelsSamePiece(Object edge, Object a, Object b);

  /// No description provided for @exParcelsPieceFull.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a border: {cells} already make a whole region of {count, plural, =1{one cell} other{{count} cells}}.'**
  String exParcelsPieceFull(Object edge, Object cells, int count);

  /// No description provided for @exParcelsTooBig.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a border: {a} and {b} together would have {total} cells, more than a region\'s {count}.'**
  String exParcelsTooBig(Object edge, Object a, Object b, int total, int count);

  /// No description provided for @exParcelsOneWayOut.
  ///
  /// In en, this message translates to:
  /// **'{edge} is no border: {cells} still need more cells to make {count}, and this is their only way out.'**
  String exParcelsOneWayOut(Object edge, Object cells, int count);

  /// No description provided for @exParcelsEveryWayBorder.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a border: every way {cells} can grow into a region of {count, plural, =1{one cell} other{{count} cells}} has a border there.'**
  String exParcelsEveryWayBorder(Object edge, Object cells, int count);

  /// No description provided for @exParcelsEveryWayOpen.
  ///
  /// In en, this message translates to:
  /// **'{edge} is no border: every way {cells} can grow into a region of {count, plural, =1{one cell} other{{count} cells}} goes through it.'**
  String exParcelsEveryWayOpen(Object edge, Object cells, int count);

  /// No description provided for @exParcelsFailClue.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} can\'t get the right number of borders.'**
  String exParcelsFailClue(Object cell);

  /// No description provided for @exParcelsFailBig.
  ///
  /// In en, this message translates to:
  /// **'But then {cells} would be one region with more than {count, plural, =1{one cell} other{{count} cells}}.'**
  String exParcelsFailBig(Object cells, int count);

  /// No description provided for @exParcelsFailInside.
  ///
  /// In en, this message translates to:
  /// **'But then a border would run inside one region, between {a} and {b}.'**
  String exParcelsFailInside(Object a, Object b);

  /// No description provided for @exParcelsFailArea.
  ///
  /// In en, this message translates to:
  /// **'But then the area with {cell} is closed off at {total} cells, which don\'t split into regions of {count}.'**
  String exParcelsFailArea(Object cell, int total, int count);

  /// No description provided for @exParcelsFailNoWay.
  ///
  /// In en, this message translates to:
  /// **'But then {cells} can\'t grow into a region of {count, plural, =1{one cell} other{{count} cells}}.'**
  String exParcelsFailNoWay(Object cells, int count);

  /// No description provided for @exParcelsSupposeBorder.
  ///
  /// In en, this message translates to:
  /// **'Suppose {edge} were a border.'**
  String exParcelsSupposeBorder(Object edge);

  /// No description provided for @exParcelsSupposeOpen.
  ///
  /// In en, this message translates to:
  /// **'Suppose {edge} were no border.'**
  String exParcelsSupposeOpen(Object edge);

  /// No description provided for @exParcelsRefutedBorder.
  ///
  /// In en, this message translates to:
  /// **'{edge} is no border: a border there leads to a contradiction.'**
  String exParcelsRefutedBorder(Object edge);

  /// No description provided for @exParcelsRefutedOpen.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a border: leaving it open leads to a contradiction.'**
  String exParcelsRefutedOpen(Object edge);

  /// No description provided for @exParcelsGoOn.
  ///
  /// In en, this message translates to:
  /// **'{edge} is a border: the border at {other} can\'t just end there, and this is the only way it can go on.'**
  String exParcelsGoOn(Object edge, Object other);

  /// No description provided for @exParcelsNoEnd.
  ///
  /// In en, this message translates to:
  /// **'{edge} is no border: the other sides meeting at its end are open, so a border there would just end.'**
  String exParcelsNoEnd(Object edge);

  /// No description provided for @exParcelsFailEnd.
  ///
  /// In en, this message translates to:
  /// **'But then a border would just end where {cells} meet.'**
  String exParcelsFailEnd(Object cells);

  /// No description provided for @tagDiagonal.
  ///
  /// In en, this message translates to:
  /// **'diagonal, diagonals, slash, slanted lines'**
  String get tagDiagonal;

  /// No description provided for @slantName.
  ///
  /// In en, this message translates to:
  /// **'Twigs'**
  String get slantName;

  /// No description provided for @slantTagline.
  ///
  /// In en, this message translates to:
  /// **'Diagonals that never close a loop'**
  String get slantTagline;

  /// No description provided for @slantRules.
  ///
  /// In en, this message translates to:
  /// **'• Draw a diagonal in every cell, from corner to corner, either way.\n• A number on a corner says how many diagonals touch it (0 to 4). Corners on the edge of the board count too.\n• The diagonals never close a loop.\n\nTap a cell to cycle empty → \\ → /. Right-click cycles back. Slide across cells to give them all the same diagonal.'**
  String get slantRules;

  /// No description provided for @tutSlant1.
  ///
  /// In en, this message translates to:
  /// **'Draw a diagonal in every cell. A number on a corner counts the diagonals that touch it. This 4 needs all four cells around it to point at it. Tap a cell to cycle through the two diagonals.'**
  String get tutSlant1;

  /// No description provided for @tutSlant2.
  ///
  /// In en, this message translates to:
  /// **'A 0 means no diagonal touches its corner, so every cell around it slants the other way. On the edge of the board a corner has only two cells, and on the board\'s own corners just one.'**
  String get tutSlant2;

  /// No description provided for @tutSlant3.
  ///
  /// In en, this message translates to:
  /// **'The diagonals never close a loop. Three sides of a diamond are already drawn, so the last cell has to slant the other way.'**
  String get tutSlant3;

  /// No description provided for @tutSlant4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start from the 0s, the 4s and the numbers on the edge, and keep an eye out for loops.'**
  String get tutSlant4;

  /// No description provided for @tutSlantS1.
  ///
  /// In en, this message translates to:
  /// **'Two numbers side by side share two cells, and each of those touches exactly one of them. So a 1 beside a 1 gets no diagonal from its other cells, and a 3 beside a 3 gets all of them. On this board, read neighbouring numbers together.'**
  String get tutSlantS1;

  /// No description provided for @tutSlantS2.
  ///
  /// In en, this message translates to:
  /// **'When nothing else helps, try a diagonal and follow where it leads. If that ends in a loop or a number that can\'t be met, the cell slants the other way.'**
  String get tutSlantS2;

  /// No description provided for @exSlantSuppose.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} had {diag}.'**
  String exSlantSuppose(Object cell, Object diag);

  /// No description provided for @exSlantRefuted.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets {diag}: the other diagonal leads to a contradiction.'**
  String exSlantRefuted(Object cell, Object diag);

  /// No description provided for @exSlantDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets {diag}: {count, plural, =0{the 0 at {corner} takes no diagonal} other{the {count} at {corner} already has all its diagonals}}.'**
  String exSlantDone(Object cell, Object diag, Object corner, int count);

  /// No description provided for @exSlantNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets {diag}: the {count} at {corner} needs every diagonal it can still get.'**
  String exSlantNeed(Object cell, Object diag, Object corner, int count);

  /// No description provided for @exSlantLoop.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets {diag}: the other diagonal would close a loop with {cells}.'**
  String exSlantLoop(Object cell, Object diag, Object cells);

  /// No description provided for @exSlantPair.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets {diag}: every way to meet the numbers at {first} and {second} together needs it.'**
  String exSlantPair(Object cell, Object diag, Object first, Object second);

  /// No description provided for @exSlantFailClue.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {corner} can\'t be met.'**
  String exSlantFailClue(Object corner, int count);

  /// No description provided for @exSlantFailLoop.
  ///
  /// In en, this message translates to:
  /// **'But then the diagonals close a loop: {cells}.'**
  String exSlantFailLoop(Object cells);

  /// No description provided for @exSlantFailStuck.
  ///
  /// In en, this message translates to:
  /// **'But then {cell} would close a loop either way.'**
  String exSlantFailStuck(Object cell);

  /// No description provided for @exSlantFailPair.
  ///
  /// In en, this message translates to:
  /// **'But then the numbers at {first} and {second} can\'t both be met.'**
  String exSlantFailPair(Object first, Object second);

  /// No description provided for @tagTriangle.
  ///
  /// In en, this message translates to:
  /// **'triangle, triangles, wedge, wedges, rectangle, rectangles, diamond'**
  String get tagTriangle;

  /// No description provided for @tagMirror.
  ///
  /// In en, this message translates to:
  /// **'mirrors, reflection, light, laser'**
  String get tagMirror;

  /// No description provided for @tagMonsters.
  ///
  /// In en, this message translates to:
  /// **'monsters, ghosts, vampires, zombies, spooky, Halloween'**
  String get tagMonsters;

  /// No description provided for @wedgesName.
  ///
  /// In en, this message translates to:
  /// **'Wedges'**
  String get wedgesName;

  /// No description provided for @wedgesTagline.
  ///
  /// In en, this message translates to:
  /// **'Cut the open space into rectangles'**
  String get wedgesTagline;

  /// No description provided for @wedgesRules.
  ///
  /// In en, this message translates to:
  /// **'• Some cells are walls. Put a wedge (half a cell, cut from corner to corner) into some of the other cells.\n• Every open area left must be a rectangle: upright, or leaning at 45° like a diamond.\n• A number on a wall says how many wedges are in the cells beside it (above, below, left and right). Walls without a number say nothing.\n\nTap a cell to cycle through the four wedges and a dot (no wedge; dots are optional). Right-click cycles back. Long-press to dot every empty cell that can\'t take a wedge any more.'**
  String get wedgesRules;

  /// No description provided for @tutWedges1.
  ///
  /// In en, this message translates to:
  /// **'Some cells are walls. Put wedges, half a cell cut from corner to corner, into other cells so that every open area left is a rectangle. A number counts the wedges beside its wall: this 1 needs one, and a lone wedge would leave corners that aren\'t square, so all four cells get one and the open area becomes a diamond. Tap a cell to cycle through the wedges.'**
  String get tutWedges1;

  /// No description provided for @tutWedges2.
  ///
  /// In en, this message translates to:
  /// **'A 0 means no wedge beside its wall, so the cell below it stays open. The 1 still needs its wedge: find where the diamond goes.'**
  String get tutWedges2;

  /// No description provided for @tutWedges3.
  ///
  /// In en, this message translates to:
  /// **'Rectangles may lean and be longer one way than the other. Every corner of an open area must be square, so a slanted side runs on until it turns.'**
  String get tutWedges3;

  /// No description provided for @tutWedges4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start from the numbers and look at the corners by walls and the edge: each corner of an open area must be square. Dots for cells without a wedge are optional.'**
  String get tutWedges4;

  /// No description provided for @tutWedgesS1.
  ///
  /// In en, this message translates to:
  /// **'Sometimes one corner alone settles nothing, but two corners one side apart do, since they share the cells on either side of it. A numbered wall works the same way: try every way to place its wedges and keep all four of its corners square.'**
  String get tutWedgesS1;

  /// No description provided for @tutWedgesS2.
  ///
  /// In en, this message translates to:
  /// **'When nothing else helps, try a wedge (or none) in a cell and follow where it leads. If that ends in a corner that can\'t be square or a number that can\'t be met, the cell takes something else.'**
  String get tutWedgesS2;

  /// No description provided for @exWedgesPoint.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, dot{{cell} needs a wedge} other{{cell} can\'t take {value}}}: an open area would get a corner at {corner} that isn\'t square.'**
  String exWedgesPoint(String kind, Object cell, Object value, Object corner);

  /// No description provided for @exWedgesDone.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets no wedge: {count, plural, =0{the 0 at {wall} takes none} other{the {count} at {wall} already has all its wedges}}.'**
  String exWedgesDone(Object cell, Object wall, int count);

  /// No description provided for @exWedgesNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} holds a wedge: the {count} at {wall} needs every cell beside it that can still take one.'**
  String exWedgesNeed(Object cell, Object wall, int count);

  /// No description provided for @exWedgesLast.
  ///
  /// In en, this message translates to:
  /// **'{cell} gets {value}: nothing else fits.'**
  String exWedgesLast(Object cell, Object value);

  /// No description provided for @exWedgesPair.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, dot{{cell} needs a wedge} other{{cell} can\'t take {value}}}: otherwise the corners {first} and {second}, one side apart, can\'t both be square.'**
  String exWedgesPair(String kind, Object cell, Object value, Object first, Object second);

  /// No description provided for @exWedgesRing.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, dot{{cell} needs a wedge} other{{cell} can\'t take {value}}}: otherwise the {count} at {wall} can\'t be met with all four of its corners square.'**
  String exWedgesRing(String kind, Object cell, Object value, Object wall, int count);

  /// No description provided for @exWedgesFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then nothing fits in {cell}.'**
  String exWedgesFailEmpty(Object cell);

  /// No description provided for @exWedgesFailPoint.
  ///
  /// In en, this message translates to:
  /// **'But then an open area would get a corner at {corner} that isn\'t square.'**
  String exWedgesFailPoint(Object corner);

  /// No description provided for @exWedgesFailClue.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {wall} can\'t be met.'**
  String exWedgesFailClue(Object wall, int count);

  /// No description provided for @exWedgesFailPair.
  ///
  /// In en, this message translates to:
  /// **'But then the corners {first} and {second} can\'t both be square.'**
  String exWedgesFailPair(Object first, Object second);

  /// No description provided for @exWedgesFailRing.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {wall} can\'t be met with all four of its corners square.'**
  String exWedgesFailRing(Object wall, int count);

  /// No description provided for @slabsName.
  ///
  /// In en, this message translates to:
  /// **'Slabs'**
  String get slabsName;

  /// No description provided for @slabsTagline.
  ///
  /// In en, this message translates to:
  /// **'Shade rectangles; the areas left must not be rectangles'**
  String get slabsTagline;

  /// No description provided for @slabsRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade some cells. Cells of one kind joined side by side form an area.\n• Every shaded area is a rectangle (or a square).\n• No unshaded area is a rectangle.\n• A number tells how many cells its area has, shaded or not. Numbered cells may be shaded too.\n\nTap a cell to cycle: shaded → dot (your \"this one stays unshaded\" note) → empty. Right-click cycles back. A long press dots the cells around every shaded rectangle that already has its number of cells. Dots are optional: the puzzle is done once the right cells are shaded.'**
  String get slabsRules;

  /// No description provided for @tutSlabs1.
  ///
  /// In en, this message translates to:
  /// **'Shade some cells. Cells of one kind joined side by side form an area: every shaded area must be a rectangle, and no unshaded area may be one. A number tells how many cells its area has. A 1 or a 2 is always shaded, since one cell, or two side by side, always make a rectangle. Each 2 here needs one more shaded cell, but the cell between them would join both into an area of three, so it stays unshaded. Finish the board.'**
  String get tutSlabs1;

  /// No description provided for @tutSlabs2.
  ///
  /// In en, this message translates to:
  /// **'Once an area has all the cells its number asks for, every cell beside it takes the other shade. The two 2s side by side already make a shaded area of two cells, so the cells around them stay unshaded. Tap a cell twice to dot it (your note that it stays unshaded), then finish the board.'**
  String get tutSlabs2;

  /// No description provided for @tutSlabs3.
  ///
  /// In en, this message translates to:
  /// **'An unshaded area must never be a rectangle. The 1 is shaded, so the corners beside it stay unshaded. On its own each corner would be a one-cell square, so it has to grow through its only way out: the cell below it. Finish the board.'**
  String get tutSlabs3;

  /// No description provided for @tutSlabs4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with the 1s and 2s, and remember that a shaded area fills the whole rectangle around it: when three cells of a 2×2 block are shaded, so is the fourth.'**
  String get tutSlabs4;

  /// No description provided for @tutSlabsS1.
  ///
  /// In en, this message translates to:
  /// **'A shaded number needs a rectangle of its size that fits. Seven cells only make a line of seven, and that doesn\'t fit a board four cells wide, so the 7 stays unshaded. In the same way, try every rectangle a shaded number could be: cells all of them cover are shaded, and cells beside all of them stay unshaded.'**
  String get tutSlabsS1;

  /// No description provided for @tutSlabsS2.
  ///
  /// In en, this message translates to:
  /// **'An unshaded number\'s area can only grow through cells that aren\'t shaded and hold no other number, and only as far as it still needs cells. If it can\'t reach enough cells, the number is shaded; if it can reach just enough, all of them stay unshaded. Use both ideas on this board.'**
  String get tutSlabsS2;

  /// No description provided for @tutSlabsS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a cell and follow on: if some area ends up the wrong size or shape, or a number has no room, that cell stays unshaded.'**
  String get tutSlabsS3;

  /// No description provided for @exSlabsSupposeKeep.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} stayed unshaded.'**
  String exSlabsSupposeKeep(Object cell);

  /// No description provided for @exSlabsRefutedShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: shading it leads to a contradiction.'**
  String exSlabsRefutedShade(Object cell);

  /// No description provided for @exSlabsRefutedKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: leaving it unshaded leads to a contradiction.'**
  String exSlabsRefutedKeep(Object cell);

  /// No description provided for @exSlabsBox.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the shaded area at {area} must be a rectangle, and this cell lies inside the rectangle around it.'**
  String exSlabsBox(Object cell, Object area);

  /// No description provided for @exSlabsFullShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the unshaded area of the {count} at {clue} already has its {count} cells.'**
  String exSlabsFullShade(Object cell, Object clue, int count);

  /// No description provided for @exSlabsFullKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the shaded area of the {count} at {clue} already has its {count} cells.'**
  String exSlabsFullKeep(Object cell, Object clue, int count);

  /// No description provided for @exSlabsGrowShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the shaded area of the {count} at {clue} needs more cells, and this is its only way out.'**
  String exSlabsGrowShade(Object cell, Object clue, int count);

  /// No description provided for @exSlabsGrowKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the unshaded area of the {count} at {clue} needs more cells, and this is its only way out.'**
  String exSlabsGrowKeep(Object cell, Object clue, int count);

  /// No description provided for @exSlabsGrowRect.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the unshaded area at {area} is a rectangle so far, so it must grow, and this is its only way out.'**
  String exSlabsGrowRect(Object cell, Object area);

  /// No description provided for @exSlabsJoinBigShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: left unshaded, it would join an area of more than {count} cells around the {count} at {clue}.'**
  String exSlabsJoinBigShade(Object cell, Object clue, int count);

  /// No description provided for @exSlabsJoinBigKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: shading it would join a shaded area of more than {count} cells around the {count} at {clue}.'**
  String exSlabsJoinBigKeep(Object cell, Object clue, int count);

  /// No description provided for @exSlabsJoinMixShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: left unshaded, it would join the different numbers at {a} and {b} into one area.'**
  String exSlabsJoinMixShade(Object cell, Object a, Object b);

  /// No description provided for @exSlabsJoinMixKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: shading it would join the different numbers at {a} and {b} into one area.'**
  String exSlabsJoinMixKeep(Object cell, Object a, Object b);

  /// No description provided for @exSlabsCorner.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: shading it would make a shaded area whose rectangle takes in the unshaded {other}.'**
  String exSlabsCorner(Object cell, Object other);

  /// No description provided for @exSlabsSmall.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: its area has only {count, plural, =1{one cell} other{two cells}}, which always make a rectangle, and an unshaded area may not be one.'**
  String exSlabsSmall(Object cell, int count);

  /// No description provided for @exSlabsNoRect.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: no rectangle of {count} cells fits here.'**
  String exSlabsNoRect(Object cell, int count);

  /// No description provided for @exSlabsRectIn.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every rectangle that fits the shaded {count} at {clue} covers it.'**
  String exSlabsRectIn(Object cell, Object clue, int count);

  /// No description provided for @exSlabsRectOut.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: every rectangle that fits the shaded {count} at {clue} lies beside it.'**
  String exSlabsRectOut(Object cell, Object clue, int count);

  /// No description provided for @exSlabsReach.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: left unshaded, its area could not reach {count} cells.'**
  String exSlabsReach(Object cell, int count);

  /// No description provided for @exSlabsReachAll.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the unshaded area of the {count} at {clue} needs every cell it can still reach.'**
  String exSlabsReachAll(Object cell, Object clue, int count);

  /// No description provided for @exSlabsFailMix.
  ///
  /// In en, this message translates to:
  /// **'But then the different numbers at {a} and {b} share one area.'**
  String exSlabsFailMix(Object a, Object b);

  /// No description provided for @exSlabsFailBig.
  ///
  /// In en, this message translates to:
  /// **'But then the area of the {count} at {clue} has more than {count} cells.'**
  String exSlabsFailBig(Object clue, int count);

  /// No description provided for @exSlabsFailSize.
  ///
  /// In en, this message translates to:
  /// **'But then the area of the {count} at {clue} is closed off with the wrong number of cells.'**
  String exSlabsFailSize(Object clue, int count);

  /// No description provided for @exSlabsFailShape.
  ///
  /// In en, this message translates to:
  /// **'But then the shaded area at {area} is not a rectangle.'**
  String exSlabsFailShape(Object area);

  /// No description provided for @exSlabsFailRect.
  ///
  /// In en, this message translates to:
  /// **'But then the unshaded area at {area} is closed off as a rectangle.'**
  String exSlabsFailRect(Object area);

  /// No description provided for @exSlabsFailNoRect.
  ///
  /// In en, this message translates to:
  /// **'But then no rectangle of {count} cells fits the shaded {count} at {clue}.'**
  String exSlabsFailNoRect(Object clue, int count);

  /// No description provided for @exSlabsFailReach.
  ///
  /// In en, this message translates to:
  /// **'But then the unshaded area of the {count} at {clue} can\'t reach {count} cells.'**
  String exSlabsFailReach(Object clue, int count);

  /// No description provided for @gladesName.
  ///
  /// In en, this message translates to:
  /// **'Glades'**
  String get gladesName;

  /// No description provided for @gladesTagline.
  ///
  /// In en, this message translates to:
  /// **'Open numbered rectangles, linked at their corners'**
  String get gladesTagline;

  /// No description provided for @gladesRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade some cells. Unshaded cells joined side by side form an area.\n• Every area is a rectangle (or a square) holding exactly one number: its count of cells.\n• No 2×2 block is all shaded.\n• All areas form one network, where touching at a corner counts. Shaded cells need not be joined.\n\nTap a cell to cycle: shaded → dot (your \"this one stays unshaded\" note) → empty. Right-click cycles back. A long press dots every area that already has its number of cells, and the last cell of every 2×2 block with three shaded. Dots are optional: the puzzle is done once the right cells are shaded.'**
  String get gladesRules;

  /// No description provided for @tutGlades1.
  ///
  /// In en, this message translates to:
  /// **'Shade some cells so that every unshaded area (cells joined side by side) is a rectangle holding exactly one number, which tells how many cells it has. A 1 is a single cell, so every cell beside it is shaded. The 2 needs one more cell, and it has only one way to grow. Finish the board.'**
  String get tutGlades1;

  /// No description provided for @tutGlades2.
  ///
  /// In en, this message translates to:
  /// **'No 2×2 block may be all shaded. When three cells of a block are shaded, the fourth stays unshaded, and it has to belong to some number\'s rectangle. Use this to find the area of the 4 at the bottom, then finish the board.'**
  String get tutGlades2;

  /// No description provided for @tutGlades3.
  ///
  /// In en, this message translates to:
  /// **'All unshaded areas must form one network, where touching at a corner counts. Each 1 in a corner is shaded in on its sides, so it can only reach the rest through the cell diagonally next to it: those cells stay unshaded. Finish the board.'**
  String get tutGlades3;

  /// No description provided for @tutGlades4.
  ///
  /// In en, this message translates to:
  /// **'An area always fills the rectangle around it. So a cell beside an area is shaded if leaving it unshaded would make that rectangle hold two numbers, more cells than its number, or a shaded cell. The cell between the 3 and the 1 would put both numbers into one area, so it is shaded. Finish the board.'**
  String get tutGlades4;

  /// No description provided for @tutGlades5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with the 1s, keep the fourth cell of every 2×2 block with three shaded, and remember that every area needs a way to reach the others, at least through a corner.'**
  String get tutGlades5;

  /// No description provided for @tutGladesS1.
  ///
  /// In en, this message translates to:
  /// **'A number\'s area is one rectangle of that many cells. Try every rectangle that could be it: it may not take in a shaded cell or another number, nor touch an unshaded cell from outside. Cells every one of them covers stay unshaded, and cells beside every one of them are shaded. Use this to place the 4.'**
  String get tutGladesS1;

  /// No description provided for @tutGladesS2.
  ///
  /// In en, this message translates to:
  /// **'Two more ideas for this board. A cell that no number\'s rectangle can reach is shaded. And if shading a cell would cut the unshaded cells into parts that can\'t meet, even through corners, it stays unshaded.'**
  String get tutGladesS2;

  /// No description provided for @tutGladesS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a cell and follow on: if a 2×2 block fills up, an area ends up the wrong size or shape, or the unshaded cells fall apart, that cell stays unshaded.'**
  String get tutGladesS3;

  /// No description provided for @exGladesPool.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the rest of the 2×2 block at {area} is shaded, and no block may be all shaded.'**
  String exGladesPool(Object cell, Object area);

  /// No description provided for @exGladesBox.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the unshaded area at {area} must be a rectangle, and this cell lies inside the rectangle around it.'**
  String exGladesBox(Object cell, Object area);

  /// No description provided for @exGladesFull.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the area of the {count} at {clue} already has {count, plural, =1{its one cell} other{all its {count} cells}}.'**
  String exGladesFull(Object cell, Object clue, int count);

  /// No description provided for @exGladesGrow.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the area of the {count} at {clue} needs more cells, and this is its only way out.'**
  String exGladesGrow(Object cell, Object clue, int count);

  /// No description provided for @exGladesGrowNone.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: the unshaded area at {area} has no number yet, and this is its only way out.'**
  String exGladesGrowNone(Object cell, Object area);

  /// No description provided for @exGladesJoinMix.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: left unshaded, its area would fill a rectangle holding both the numbers at {a} and {b}.'**
  String exGladesJoinMix(Object cell, Object a, Object b);

  /// No description provided for @exGladesJoinBig.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: left unshaded, it would make the area of the {count} at {clue} fill a rectangle of more than {count} cells.'**
  String exGladesJoinBig(Object cell, Object clue, int count);

  /// No description provided for @exGladesCorner.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: left unshaded, its area would fill a rectangle that takes in the shaded {other}.'**
  String exGladesCorner(Object cell, Object other);

  /// No description provided for @exGladesIsolated.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: shaded cells cut it off from the numbers, even through corners.'**
  String exGladesIsolated(Object cell);

  /// No description provided for @exGladesEscape.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: it is the only way, through a side or a corner, for the unshaded cells at {area} to reach the rest.'**
  String exGladesEscape(Object cell, Object area);

  /// No description provided for @exGladesCut.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: shading it would cut the unshaded cells into parts that can\'t meet, even through corners.'**
  String exGladesCut(Object cell);

  /// No description provided for @exGladesRectIn.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: every rectangle of {count} cells that fits the {count} at {clue} covers it.'**
  String exGladesRectIn(Object cell, Object clue, int count);

  /// No description provided for @exGladesRectOut.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: every rectangle that fits the {count} at {clue} lies beside it.'**
  String exGladesRectOut(Object cell, Object clue, int count);

  /// No description provided for @exGladesOrphan.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: no number\'s rectangle can reach it.'**
  String exGladesOrphan(Object cell);

  /// No description provided for @exGladesFailPool.
  ///
  /// In en, this message translates to:
  /// **'But then the 2×2 block at {area} is all shaded.'**
  String exGladesFailPool(Object area);

  /// No description provided for @exGladesFailMix.
  ///
  /// In en, this message translates to:
  /// **'But then the numbers at {a} and {b} share one area.'**
  String exGladesFailMix(Object a, Object b);

  /// No description provided for @exGladesFailBig.
  ///
  /// In en, this message translates to:
  /// **'But then the area of the {count} at {clue} has more than {count} cells.'**
  String exGladesFailBig(Object clue, int count);

  /// No description provided for @exGladesFailShape.
  ///
  /// In en, this message translates to:
  /// **'But then the unshaded area at {area} can\'t be a rectangle.'**
  String exGladesFailShape(Object area);

  /// No description provided for @exGladesFailSize.
  ///
  /// In en, this message translates to:
  /// **'But then the area of the {count} at {clue} is closed off with the wrong number of cells.'**
  String exGladesFailSize(Object clue, int count);

  /// No description provided for @exGladesFailNoNum.
  ///
  /// In en, this message translates to:
  /// **'But then the unshaded area at {area} is closed off without a number.'**
  String exGladesFailNoNum(Object area);

  /// No description provided for @exGladesFailNoRect.
  ///
  /// In en, this message translates to:
  /// **'But then no rectangle of {count} cells fits the {count} at {clue}.'**
  String exGladesFailNoRect(Object clue, int count);

  /// No description provided for @exGladesFailOrphan.
  ///
  /// In en, this message translates to:
  /// **'But then no number\'s rectangle can reach the unshaded {cell}.'**
  String exGladesFailOrphan(Object cell);

  /// No description provided for @quarryName.
  ///
  /// In en, this message translates to:
  /// **'Quarry'**
  String get quarryName;

  /// No description provided for @quarryTagline.
  ///
  /// In en, this message translates to:
  /// **'Cut every stone of the set out of the grid'**
  String get quarryTagline;

  /// No description provided for @quarryRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade the cells of every stone shown under the grid, each stone once, turned or mirrored as you like.\n• Stones never touch along a side; touching at a corner is fine.\n• A filled circle is part of a stone, a hollow circle stays unshaded.\n• All unshaded cells form one area, joined side by side.\n\nTap a cell to cycle: shaded → dot (your \"this one stays unshaded\" note) → empty. Right-click cycles back. A long press dots every cell beside a finished stone. A stone under the grid fades while the board shows an area of its shape. Dots are optional: the puzzle is done once the right cells are shaded.'**
  String get quarryRules;

  /// No description provided for @tutQuarry1.
  ///
  /// In en, this message translates to:
  /// **'Shade the stones shown under the grid, each one once, turned or mirrored as you like. A filled circle is part of a stone, a hollow circle stays unshaded. The straight stone must cover the filled circle, and the hollow circle leaves it just one way to lie. Finish the board.'**
  String get tutQuarry1;

  /// No description provided for @tutQuarry2.
  ///
  /// In en, this message translates to:
  /// **'Stones never touch along a side, only at corners. So every cell beside a placed stone stays unshaded, and the other stone has to keep its distance. Finish the board.'**
  String get tutQuarry2;

  /// No description provided for @tutQuarry3.
  ///
  /// In en, this message translates to:
  /// **'All unshaded cells form one area. A cell walled in by stones and the edge can\'t stay unshaded, so it belongs to a stone. Finish the board.'**
  String get tutQuarry3;

  /// No description provided for @tutQuarry4.
  ///
  /// In en, this message translates to:
  /// **'The unshaded cells must reach each other. The hollow circle at the top, with the cells beside it that no stone can cover, has only one way out left: the cell below it. So that cell stays unshaded, and no stone may cover it. Finish the board.'**
  String get tutQuarry4;

  /// No description provided for @tutQuarry5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Find where each stone can still go: cells all its places cover are shaded, cells beside all of them stay unshaded, and keep the unshaded cells together.'**
  String get tutQuarry5;

  /// No description provided for @tutQuarryS1.
  ///
  /// In en, this message translates to:
  /// **'Stones need room for each other. A place where one stone would leave another no spot to fit, apart and not touching, is out. Finish the board.'**
  String get tutQuarryS1;

  /// No description provided for @tutQuarryS2.
  ///
  /// In en, this message translates to:
  /// **'If shading a cell would cut the unshaded cells into parts, it stays unshaded. Finish the board.'**
  String get tutQuarryS2;

  /// No description provided for @tutQuarryS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, shade a cell and follow on: if a stone no longer fits anywhere, or the unshaded cells fall apart, that cell stays unshaded. It works the other way round too.'**
  String get tutQuarryS3;

  /// No description provided for @exQuarryFits.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: wherever the stone {piece} still fits, it covers this cell.'**
  String exQuarryFits(Object cell, Object piece);

  /// No description provided for @exQuarryBeside.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: wherever the stone {piece} still fits, it lies beside this cell, and stones never touch.'**
  String exQuarryBeside(Object cell, Object piece);

  /// No description provided for @exQuarryOnly.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: only the stone {piece} can still cover the shaded {other}, and wherever it does, it covers this cell.'**
  String exQuarryOnly(Object cell, Object piece, Object other);

  /// No description provided for @exQuarryOnlyBeside.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: only the stone {piece} can still cover the shaded {other}, and wherever it does, it lies beside this cell.'**
  String exQuarryOnlyBeside(Object cell, Object piece, Object other);

  /// No description provided for @exQuarryOrphan.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: no stone fits over it any more.'**
  String exQuarryOrphan(Object cell);

  /// No description provided for @exQuarryIsolated.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: shaded cells cut it off from the unshaded {other}.'**
  String exQuarryIsolated(Object cell, Object other);

  /// No description provided for @exQuarryRoom.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: wherever the stone {piece} fits and still leaves the other stones room, it covers this cell.'**
  String exQuarryRoom(Object cell, Object piece);

  /// No description provided for @exQuarryRoomBeside.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays unshaded: wherever the stone {piece} fits and still leaves the other stones room, it lies beside this cell.'**
  String exQuarryRoomBeside(Object cell, Object piece);

  /// No description provided for @exQuarryFailNoRoom.
  ///
  /// In en, this message translates to:
  /// **'But then the stone {piece} fits nowhere.'**
  String exQuarryFailNoRoom(Object piece);

  /// No description provided for @exQuarryFailNoPiece.
  ///
  /// In en, this message translates to:
  /// **'But then no stone fits over the shaded {cell}.'**
  String exQuarryFailNoPiece(Object cell);

  /// No description provided for @betweenName.
  ///
  /// In en, this message translates to:
  /// **'Brackets'**
  String get betweenName;

  /// No description provided for @betweenTagline.
  ///
  /// In en, this message translates to:
  /// **'Add up the numbers between the shaded cells'**
  String get betweenTagline;

  /// No description provided for @betweenRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade exactly two cells in every row and column.\n• Fill the other cells with the numbers 1 to N−2 (N = grid size), each once per row and column.\n• A number left of a row or above a column is the sum of the numbers between its two shaded cells (0 when they touch).\n\nPick the shade or a number in the palette and tap cells to place it, or tap a cell first and then a value. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get betweenRules;

  /// No description provided for @tutBetween1.
  ///
  /// In en, this message translates to:
  /// **'Every row and column has two shaded cells and the numbers 1, 2 and 3 once each. Pick the shade or a number in the palette and fill the empty cells.'**
  String get tutBetween1;

  /// No description provided for @tutBetween2.
  ///
  /// In en, this message translates to:
  /// **'A number left of a row or above a column is the sum of the numbers between its two shaded cells. A 0 puts them side by side. The biggest sum, 1 + 2 + 3 = 6, needs every number between them, so they sit at both ends. Finish the board.'**
  String get tutBetween2;

  /// No description provided for @tutBetween3.
  ///
  /// In en, this message translates to:
  /// **'Once the shaded cells of a row are known, its clue tells which numbers lie between them, and the other numbers go outside. Finish the board.'**
  String get tutBetween3;

  /// No description provided for @tutBetween4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. Ask where the shaded cells can lie so that the numbers between them can make the clue, and note what a cell can still hold with the pencil.'**
  String get tutBetween4;

  /// No description provided for @tutBetweenS1.
  ///
  /// In en, this message translates to:
  /// **'Stuck? Take a row or column with a clue and go through every way to place its shaded cells and the numbers between them that fits your notes. A value that never lands in a cell can be crossed off there.'**
  String get tutBetweenS1;

  /// No description provided for @tutBetweenS2.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three values (shaded counts as one) and follow on; if that runs into a contradiction, cross the value off.'**
  String get tutBetweenS2;

  /// No description provided for @exBetweenTwoShaded.
  ///
  /// In en, this message translates to:
  /// **'{cell} isn\'t shaded: {kind, select, row{row {line}} other{column {line}}} already has its two shaded cells.'**
  String exBetweenTwoShaded(Object cell, Object line, String kind);

  /// No description provided for @exBetweenNaked.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: everything else is ruled out there.'**
  String exBetweenNaked(Object cell, Object value);

  /// No description provided for @exBetweenHidden.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in {kind, select, row{row {line}} other{column {line}}}.'**
  String exBetweenHidden(Object cell, Object value, Object line, String kind);

  /// No description provided for @exBetweenShadePair.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: it\'s one of the only two cells of {kind, select, row{row {line}} other{column {line}}} left that can be.'**
  String exBetweenShadePair(Object cell, Object line, String kind);

  /// No description provided for @exBetweenSpan.
  ///
  /// In en, this message translates to:
  /// **'{cell} isn\'t shaded: {kind, select, row{row {line}} other{column {line}}} has {sum} between its shaded cells, and no cell that could be shaded lies at a distance from it that leaves room for that.'**
  String exBetweenSpan(Object cell, Object line, String kind, Object sum);

  /// No description provided for @exBetweenSumOut.
  ///
  /// In en, this message translates to:
  /// **'To make {sum} between the shaded cells of {kind, select, row{row {line}} other{column {line}}}, the cells between can only hold {digits}, so {cell} can\'t be {gone}.'**
  String exBetweenSumOut(Object line, String kind, Object sum, Object digits, Object cell, Object gone);

  /// No description provided for @exBetweenSumIn.
  ///
  /// In en, this message translates to:
  /// **'Every way to make {sum} between the shaded cells of {kind, select, row{row {line}} other{column {line}}} uses {gone}, so {cell}, outside them, can\'t be {gone}.'**
  String exBetweenSumIn(Object line, String kind, Object sum, Object cell, Object gone);

  /// No description provided for @exBetweenLine.
  ///
  /// In en, this message translates to:
  /// **'No way to fill {kind, select, row{row {line}} other{column {line}}} with {sum} between its shaded cells puts {gone} into {cell}.'**
  String exBetweenLine(Object line, String kind, Object sum, Object cell, Object gone);

  /// No description provided for @exBetweenFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then nothing is left for {cell}.'**
  String exBetweenFailEmpty(Object cell);

  /// No description provided for @exBetweenFailNoPlace.
  ///
  /// In en, this message translates to:
  /// **'But then {value} has no place left in {kind, select, row{row {line}} other{column {line}}}.'**
  String exBetweenFailNoPlace(Object value, Object line, String kind);

  /// No description provided for @exBetweenFailShade.
  ///
  /// In en, this message translates to:
  /// **'But then {kind, select, row{row {line}} other{column {line}}} can\'t have two shaded cells.'**
  String exBetweenFailShade(Object line, String kind);

  /// No description provided for @exBetweenFailLine.
  ///
  /// In en, this message translates to:
  /// **'But then {kind, select, row{row {line}} other{column {line}}} can no longer have {sum} between its shaded cells.'**
  String exBetweenFailLine(Object line, String kind, Object sum);

  /// No description provided for @straightsName.
  ///
  /// In en, this message translates to:
  /// **'Ladders'**
  String get straightsName;

  /// No description provided for @straightsTagline.
  ///
  /// In en, this message translates to:
  /// **'Fill every run with consecutive numbers'**
  String get straightsTagline;

  /// No description provided for @straightsRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill the empty cells with the numbers 1 to N (N = grid size), never the same number twice in a row or column.\n• Walls split the rows and columns into runs of cells. Every run holds consecutive numbers in any order, like 4, 2, 3.\n• A number on a wall belongs to no run, but it still counts for its row and column: that number can\'t appear there again.\n\nPick a number in the palette and tap cells to place it, or tap a cell first and then a number. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get straightsRules;

  /// No description provided for @tutStraights1.
  ///
  /// In en, this message translates to:
  /// **'Fill the empty cells with 1 to 4, never a number twice in a row or column. Walls split the lines into runs, and every run holds consecutive numbers in any order, like 3, 1, 2.'**
  String get tutStraights1;

  /// No description provided for @tutStraights2.
  ///
  /// In en, this message translates to:
  /// **'A number on a wall belongs to no run, but it still counts for its row and column. Here the 4 keeps 4 out of the top row, so its run of three holds 1, 2 and 3. Finish the board.'**
  String get tutStraights2;

  /// No description provided for @tutStraights3.
  ///
  /// In en, this message translates to:
  /// **'Some numbers are in every stretch a run can hold: four cells out of 1 to 5 hold 1–4 or 2–5, so always 2, 3 and 4. Those numbers can\'t be anywhere else in the run\'s row or column. Finish the board.'**
  String get tutStraights3;

  /// No description provided for @tutStraights4.
  ///
  /// In en, this message translates to:
  /// **'Now a whole board. For every run, ask which stretches of consecutive numbers still fit it, and note what a cell can still hold with the pencil.'**
  String get tutStraights4;

  /// No description provided for @tutStraightsS1.
  ///
  /// In en, this message translates to:
  /// **'Stuck? Look for two cells of a row or column that can only hold the same two numbers between them (or three cells with three numbers): those numbers can\'t go anywhere else in that line. And try every way to fill a run with your notes: a number that never fits a cell can be crossed off there.'**
  String get tutStraightsS1;

  /// No description provided for @tutStraightsS2.
  ///
  /// In en, this message translates to:
  /// **'The hardest boards need a guess you can disprove. Suppose a cell holds one of its last two or three numbers and follow on; if that runs into a contradiction, cross the number off.'**
  String get tutStraightsS2;

  /// No description provided for @exStraightsNaked.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: everything else is ruled out there.'**
  String exStraightsNaked(Object cell, Object value);

  /// No description provided for @exStraightsRange.
  ///
  /// In en, this message translates to:
  /// **'The run {run} holds consecutive numbers, and with what its cells can still hold, only {digits} can be among them, so {cell} can\'t be {gone}.'**
  String exStraightsRange(Object run, Object digits, Object cell, Object gone);

  /// No description provided for @exStraightsSure.
  ///
  /// In en, this message translates to:
  /// **'Whatever consecutive numbers the run {run} holds, they include {gone}, so {cell}, elsewhere in {kind, select, row{row {line}} other{column {line}}}, can\'t be {gone}.'**
  String exStraightsSure(Object run, Object gone, Object cell, Object line, String kind);

  /// No description provided for @exStraightsHidden.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: the run {run} needs a {value}, and no other cell of it can hold one.'**
  String exStraightsHidden(Object cell, Object value, Object run);

  /// No description provided for @exStraightsSubset.
  ///
  /// In en, this message translates to:
  /// **'{cells} can only hold {digits} between them, so {cell}, elsewhere in {kind, select, row{row {line}} other{column {line}}}, can\'t be {gone}.'**
  String exStraightsSubset(Object cells, Object digits, Object cell, Object line, String kind, Object gone);

  /// No description provided for @exStraightsFill.
  ///
  /// In en, this message translates to:
  /// **'No way to fill the run {run} with different consecutive numbers that fit its cells puts {gone} into {cell}.'**
  String exStraightsFill(Object run, Object gone, Object cell);

  /// No description provided for @exStraightsFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then nothing is left for {cell}.'**
  String exStraightsFailEmpty(Object cell);

  /// No description provided for @exStraightsFailRun.
  ///
  /// In en, this message translates to:
  /// **'But then the run {run} can\'t hold consecutive numbers.'**
  String exStraightsFailRun(Object run);

  /// No description provided for @ripplesName.
  ///
  /// In en, this message translates to:
  /// **'Echoes'**
  String get ripplesName;

  /// No description provided for @ripplesTagline.
  ///
  /// In en, this message translates to:
  /// **'Equal numbers keep their distance'**
  String get ripplesTagline;

  /// No description provided for @ripplesRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill every cell with a number.\n• A region of k cells holds each number from 1 to k exactly once (a region of one cell holds a 1).\n• When the same number N appears twice in a row or column, there are at least N cells between them: two 1s never sit side by side, two 2s have two or more cells between them, and so on.\n• Given numbers are fixed.\n\nPick a number in the palette and tap cells to place it, or tap a cell first and then a number. The pencil button toggles small notes. Long-press / right-click clears a cell.'**
  String get ripplesRules;

  /// No description provided for @tutRipples1.
  ///
  /// In en, this message translates to:
  /// **'Every region of k cells holds the numbers 1 to k once each. Each highlighted cell is the last gap in its region: pick the missing number in the palette, then tap the cell.'**
  String get tutRipples1;

  /// No description provided for @tutRipples2.
  ///
  /// In en, this message translates to:
  /// **'Equal numbers in a row or column need room: at least as many cells between them as the number itself. So two 1s never sit side by side. Each highlighted cell is next to a 1, so it takes the 2 of its two-cell region. Finish the board.'**
  String get tutRipples2;

  /// No description provided for @tutRipples3.
  ///
  /// In en, this message translates to:
  /// **'Bigger numbers need more room: two 3s need at least three cells between them, two 4s four. The highlighted cell is too close to a 1, a 2 and a 4 in its row and column, so it holds the 3 its region still needs. Finish the board.'**
  String get tutRipples3;

  /// No description provided for @tutRipples4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with small regions and with big numbers, which rule out the most cells around them. Pencil notes help.'**
  String get tutRipples4;

  /// No description provided for @tutRipplesS1.
  ///
  /// In en, this message translates to:
  /// **'Pointing: note where a region can still put a number. When one cell outside the region is too close to all those spots in their rows and columns, it can\'t hold that number. And two cells of a region that can only hold the same two numbers keep them from the rest of the region.'**
  String get tutRipplesS1;

  /// No description provided for @tutRipplesS2.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When nothing else works, pick a cell with just two possible numbers and try one: if it soon leaves a region with no place for a number, the other one is right.'**
  String get tutRipplesS2;

  /// No description provided for @exRipplesNaked.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: every other number is already in its region or too close in its row or column.'**
  String exRipplesNaked(Object cell, Object value);

  /// No description provided for @exRipplesHidden.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be {value}: it\'s the only place left for {value} in its region.'**
  String exRipplesHidden(Object cell, Object value);

  /// No description provided for @exRipplesPointing.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: it is too close, in a row or column, to every cell where the region at {region} can still put its {value}.'**
  String exRipplesPointing(Object cell, Object value, Object region);

  /// No description provided for @exRipplesPair.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b} share {v1} and {v2}, so no other cell of their region can hold them.'**
  String exRipplesPair(Object a, Object b, Object v1, Object v2);

  /// No description provided for @exRipplesFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then no number is left for {cell}.'**
  String exRipplesFailEmpty(Object cell);

  /// No description provided for @exRipplesFailNoPlace.
  ///
  /// In en, this message translates to:
  /// **'But then the region at {region} has no place left for {value}.'**
  String exRipplesFailNoPlace(Object region, Object value);

  /// No description provided for @exRipplesAlone.
  ///
  /// In en, this message translates to:
  /// **'{cell} must be 1: its region is just this one cell.'**
  String exRipplesAlone(Object cell);

  /// No description provided for @ninesName.
  ///
  /// In en, this message translates to:
  /// **'Moss'**
  String get ninesName;

  /// No description provided for @ninesTagline.
  ///
  /// In en, this message translates to:
  /// **'Shade the cells so each number counts the shaded ones around it'**
  String get ninesTagline;

  /// No description provided for @ninesRules.
  ///
  /// In en, this message translates to:
  /// **'• Shade some cells.\n• A number tells how many cells are shaded in the 3×3 block around it, its own cell included: up to nine, up to six at an edge and up to four in a corner.\n• Cells with numbers may be shaded too. A number says nothing special about its own cell, it just counts it like the others.\n\nTap a cell to cycle: shaded → dot (your \"this one stays unshaded\" note) → empty. Right-click cycles back. A long press on a number finishes its block once it is clear: it dots the rest when the number has all its shaded cells, and shades the rest when it needs every one. Dots are optional: the puzzle is done once the right cells are shaded.'**
  String get ninesRules;

  /// No description provided for @tutNines1.
  ///
  /// In en, this message translates to:
  /// **'Each number counts the shaded cells in the 3×3 block around it, its own cell included. In a corner that block has only four cells, so the 4 needs all of them. Shade them, numbers and all, and check the other corners: each of them then has its count, so nothing else is shaded.'**
  String get tutNines1;

  /// No description provided for @tutNines2.
  ///
  /// In en, this message translates to:
  /// **'A 0 has no shaded cells around it, and its own cell isn\'t shaded either. Tap a cell twice to dot it, your note that it stays unshaded. That leaves the 5 in the middle just five cells, so it needs all of them.'**
  String get tutNines2;

  /// No description provided for @tutNines3.
  ///
  /// In en, this message translates to:
  /// **'At an edge a block has six cells, so the 6 needs them all. Then both 2s already have their shaded cells, and the rest of their blocks stays unshaded. A long press on a number finishes a block like that for you: try it on the 6 and then on the 2s.'**
  String get tutNines3;

  /// No description provided for @tutNines4.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with big numbers at the edges and in the corners, with 9s and 0s, then look at the numbers next to the cells you\'ve settled.'**
  String get tutNines4;

  /// No description provided for @tutNinesS1.
  ///
  /// In en, this message translates to:
  /// **'Compare two numbers whose blocks overlap. The whole block of the 1 on the left lies inside the block of the 4 in the middle. The 1 allows one shaded cell there, so the 4 finds its other three in the right column, the only cells it doesn\'t share. Shade that column and finish the board.'**
  String get tutNinesS1;

  /// No description provided for @tutNinesS2.
  ///
  /// In en, this message translates to:
  /// **'Comparing works both ways. If a number needs more than its neighbour allows in the shared cells, the difference goes to the cells only it counts; when it is as big as that group, shade the whole group. And if the neighbour already puts all the number needs into the shared cells, the cells only the number counts stay unshaded.'**
  String get tutNinesS2;

  /// No description provided for @tutNinesS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When comparing numbers gets you no further, suppose a cell is shaded and follow on: if some number then gets too many shaded cells or can\'t get enough, that cell stays unshaded. It works the other way round too.'**
  String get tutNinesS3;

  /// No description provided for @exNinesFull.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the {count} at {clue} needs every cell still open in its block.'**
  String exNinesFull(Object cell, Object clue, int count);

  /// No description provided for @exNinesDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{{cell} stays: the 0 at {clue} has no shaded cells in its block.} =1{{cell} stays: the 1 at {clue} already has its shaded cell.} other{{cell} stays: the {count} at {clue} already has its {count} shaded cells.}}'**
  String exNinesDone(Object cell, Object clue, int count);

  /// No description provided for @exNinesPairShade.
  ///
  /// In en, this message translates to:
  /// **'{cell} is shaded: the {count} at {clue} still needs {need}, and the {count2} at {other} allows at most {most} in the cells they share. So the {count} needs all the open cells they don\'t share.'**
  String exNinesPairShade(Object cell, Object clue, int count, Object other, int count2, int need, int most);

  /// No description provided for @exNinesPairKeep.
  ///
  /// In en, this message translates to:
  /// **'{cell} stays: the {count2} at {other} needs at least {least} more in the cells it shares with the {count} at {clue}, and the {count} needs no more than that. So the open cells they don\'t share stay.'**
  String exNinesPairKeep(Object cell, Object clue, int count, Object other, int count2, int least);

  /// No description provided for @exNinesFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} has more than {count} shaded cells in its block.'**
  String exNinesFailMany(Object clue, int count);

  /// No description provided for @exNinesFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} can\'t get {count} shaded cells any more.'**
  String exNinesFailFew(Object clue, int count);

  /// No description provided for @exNinesFailPair.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} and the {count2} at {other} can\'t both be right: the cells they share would need more shaded cells for one than the other allows.'**
  String exNinesFailPair(Object clue, int count, Object other, int count2);

  /// No description provided for @cavernName.
  ///
  /// In en, this message translates to:
  /// **'Grotto'**
  String get cavernName;

  /// No description provided for @cavernTagline.
  ///
  /// In en, this message translates to:
  /// **'Fill in rock from the edge until each number sees as many open cells as it says'**
  String get cavernTagline;

  /// No description provided for @cavernRules.
  ///
  /// In en, this message translates to:
  /// **'• Fill some cells with rock. The outline moves in with it and shows what is still open.\n• Each number tells how many open cells it sees across and down, itself included: along its row and column, out to the first rock or the edge.\n• Cells with numbers are never rock.\n• The open cells form one area, joined side by side.\n• Every rock reaches the edge of the board through other rock, side by side. There is no loose rock inside.\n\nTap a cell to cycle: rock → dot (your \"this one is open\" note) → empty. Right-click cycles back. Slide to fill several cells. A long press dots every cell a number sees once rock closes its view at its count, and fills the cells that rock cuts off from the numbers. Dots are optional: the puzzle is done once the right cells are rock.'**
  String get cavernRules;

  /// No description provided for @tutCavern1.
  ///
  /// In en, this message translates to:
  /// **'Each number counts the open cells it sees along its row and column, itself included, up to the first rock or the edge. Numbers are never rock themselves. The 4 already sees four cells: itself, the 2 beside it and the two 3s below. So its view stops on the left: tap that cell to fill it with rock. The other numbers have enough too, so close their views.'**
  String get tutCavern1;

  /// No description provided for @tutCavern2.
  ///
  /// In en, this message translates to:
  /// **'Count how far a number can see at most. The 5 could see five cells at most: itself and the four around it. So all of those are open. Now each 3 sees its three cells, and rock closes its view at the corners. Finish the board.'**
  String get tutCavern2;

  /// No description provided for @tutCavern3.
  ///
  /// In en, this message translates to:
  /// **'The open cells form one area, joined side by side. Fill in rock beside the 3s first. No number sees the bottom-right corner then, but rock cuts it off from the open cells, so it is rock too.'**
  String get tutCavern3;

  /// No description provided for @tutCavern4.
  ///
  /// In en, this message translates to:
  /// **'Every rock must reach the edge of the board through other rock, side by side. Once the 2 has closed its view, the rock above the lower row of numbers has only one way left to the edge: the highlighted cell. Finish the board.'**
  String get tutCavern4;

  /// No description provided for @tutCavern5.
  ///
  /// In en, this message translates to:
  /// **'Now a real board. Start with numbers that can barely see far enough, and with numbers that already see all they may. Then look for rock with one way left to the edge.'**
  String get tutCavern5;

  /// No description provided for @tutCavernS1.
  ///
  /// In en, this message translates to:
  /// **'Open cells never meet only corner to corner, and neither does rock: the way round that joins two of them would shut in one of the other two cells. So when two cells across a corner are open and one of the cells between them is rock, the other one is open. The same goes for rock. Watch for it around the highlighted cells.'**
  String get tutCavernS1;

  /// No description provided for @tutCavernS2.
  ///
  /// In en, this message translates to:
  /// **'Try every way to split a number\'s count among its four directions, each view ending at the edge or at a cell that can be rock. A cell every way sees is open, a cell where every way stops is rock. Also look for narrow spots: a cell that would cut the open cells in two is open, and a cell that is some rock\'s only way to the edge is rock.'**
  String get tutCavernS2;

  /// No description provided for @tutCavernS3.
  ///
  /// In en, this message translates to:
  /// **'A hard board. When stuck, fill in a cell and follow on: if a number then sees too few or too many cells, some open cells get cut off, or some rock gets shut in, that cell is open.'**
  String get tutCavernS3;

  /// No description provided for @exCavernSupposeRock.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were rock.'**
  String exCavernSupposeRock(Object cell);

  /// No description provided for @exCavernSupposeOpen.
  ///
  /// In en, this message translates to:
  /// **'Suppose {cell} were open.'**
  String exCavernSupposeOpen(Object cell);

  /// No description provided for @exCavernRefutedRock.
  ///
  /// In en, this message translates to:
  /// **'{cell} is open: rock there leads to a contradiction.'**
  String exCavernRefutedRock(Object cell);

  /// No description provided for @exCavernRefutedOpen.
  ///
  /// In en, this message translates to:
  /// **'{cell} is rock: leaving it open leads to a contradiction.'**
  String exCavernRefutedOpen(Object cell);

  /// No description provided for @exCavernReach.
  ///
  /// In en, this message translates to:
  /// **'{cell} is open: the {count} at {clue} can\'t see enough cells in the other directions, so it sees at least this far.'**
  String exCavernReach(Object cell, Object clue, int count);

  /// No description provided for @exCavernClose.
  ///
  /// In en, this message translates to:
  /// **'{cell} is rock: the {count} at {clue} already sees as many cells as it may this way, so its view stops here.'**
  String exCavernClose(Object cell, Object clue, int count);

  /// No description provided for @exCavernCornerOpen.
  ///
  /// In en, this message translates to:
  /// **'{cell} is open: otherwise the open cells {a} and {b} would meet only corner to corner here, and the way round that joins them would shut in one of the rocks between them.'**
  String exCavernCornerOpen(Object cell, Object a, Object b);

  /// No description provided for @exCavernCornerRock.
  ///
  /// In en, this message translates to:
  /// **'{cell} is rock: otherwise the rocks {a} and {b} would meet only corner to corner here, and the open cells between them, joined the other way round, would shut one of them in.'**
  String exCavernCornerRock(Object cell, Object a, Object b);

  /// No description provided for @exCavernExitOpen.
  ///
  /// In en, this message translates to:
  /// **'{cell} is open: it is the only way left from {other} to the other open cells.'**
  String exCavernExitOpen(Object cell, Object other);

  /// No description provided for @exCavernExitRock.
  ///
  /// In en, this message translates to:
  /// **'{cell} is rock: it is the only way left from the rock at {other} to the edge.'**
  String exCavernExitRock(Object cell, Object other);

  /// No description provided for @exCavernSealedOpen.
  ///
  /// In en, this message translates to:
  /// **'{cell} is open: open cells cut it off from the edge, and rock must reach the edge.'**
  String exCavernSealedOpen(Object cell);

  /// No description provided for @exCavernSealedRock.
  ///
  /// In en, this message translates to:
  /// **'{cell} is rock: rock already cuts it off from the other open cells.'**
  String exCavernSealedRock(Object cell);

  /// No description provided for @exCavernWaysOpen.
  ///
  /// In en, this message translates to:
  /// **'{cell} is open: every way for the {count} at {clue} to see exactly {count} cells sees it.'**
  String exCavernWaysOpen(Object cell, Object clue, int count);

  /// No description provided for @exCavernWaysRock.
  ///
  /// In en, this message translates to:
  /// **'{cell} is rock: every way for the {count} at {clue} to see exactly {count} cells stops its view here.'**
  String exCavernWaysRock(Object cell, Object clue, int count);

  /// No description provided for @exCavernCutOpen.
  ///
  /// In en, this message translates to:
  /// **'{cell} is open: rock there would cut the open cells in two.'**
  String exCavernCutOpen(Object cell);

  /// No description provided for @exCavernCutRock.
  ///
  /// In en, this message translates to:
  /// **'{cell} is rock: if it were open, some rock could no longer reach the edge.'**
  String exCavernCutRock(Object cell);

  /// No description provided for @exCavernFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} sees more than {count} cells.'**
  String exCavernFailMany(Object clue, int count);

  /// No description provided for @exCavernFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} can\'t see {count} cells.'**
  String exCavernFailFew(Object clue, int count);

  /// No description provided for @exCavernFailCorner.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} meet only corner to corner, and so do {c} and {d}: one of the rocks is shut in, or the open cells are cut apart.'**
  String exCavernFailCorner(Object a, Object b, Object c, Object d);

  /// No description provided for @exCavernFailWays.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {clue} can\'t see exactly {count} cells: no view of the right length ends at the edge or at a cell that can be rock.'**
  String exCavernFailWays(Object clue, int count);

  /// No description provided for @exCavernFailApart.
  ///
  /// In en, this message translates to:
  /// **'But then {a} and {b} are cut off from each other.'**
  String exCavernFailApart(Object a, Object b);

  /// No description provided for @exCavernFailShut.
  ///
  /// In en, this message translates to:
  /// **'But then the rock at {a} can\'t reach the edge.'**
  String exCavernFailShut(Object a);

  /// No description provided for @hauntName.
  ///
  /// In en, this message translates to:
  /// **'Haunt'**
  String get hauntName;

  /// No description provided for @hauntTagline.
  ///
  /// In en, this message translates to:
  /// **'Find the ghosts, vampires and zombies in a maze of mirrors'**
  String get hauntTagline;

  /// No description provided for @hauntRules.
  ///
  /// In en, this message translates to:
  /// **'• Put a ghost, a vampire or a zombie into every cell without a mirror.\n• Each number at the edge looks into the grid along its row or column and round every mirror it meets. It counts the monsters it sees along this line of sight.\n• A vampire is only seen directly, before the first mirror. A ghost is only seen in a mirror, after at least one. A zombie is always seen.\n• When a line of sight passes a cell twice, its monster counts each time it is seen.\n• The numbers below the grid tell how many monsters of each kind there are.\n\nTap a number to see its line of sight: solid where it looks directly, dashed after a mirror. A long press pencils into every empty cell the monsters that the numbers still allow there, one number at a time.'**
  String get hauntRules;

  /// No description provided for @tutHaunt1.
  ///
  /// In en, this message translates to:
  /// **'Every cell gets a ghost, a vampire or a zombie: tap a cell to go through them. A number at the edge counts the monsters it sees along its row or column. Looked at directly, vampires and zombies are seen, ghosts are not. The first column shows 0, so both of its cells hold ghosts. Below the grid you see how many monsters of each kind there are: no vampires here, so the rest are zombies.'**
  String get tutHaunt1;

  /// No description provided for @tutHaunt2.
  ///
  /// In en, this message translates to:
  /// **'Mirrors bend the view. After a mirror everything turns around: ghosts are seen, vampires are not. Zombies are always seen. Tap a number to see its line of sight: solid where it looks directly, dashed after a mirror. The highlighted cell is seen directly from the right and in the mirror from above, and both numbers are 1: only a zombie is seen both ways. Fill in the rest.'**
  String get tutHaunt2;

  /// No description provided for @tutHaunt3.
  ///
  /// In en, this message translates to:
  /// **'Count with the totals below the grid. Once all monsters of a kind are placed, no other cell can hold one. And when only just enough cells are left for a kind, they all hold it. A total fades when it is met. Fill in the grid.'**
  String get tutHaunt3;

  /// No description provided for @tutHaunt4.
  ///
  /// In en, this message translates to:
  /// **'Three mirrors in a square send a view back through the cell it came from. The highlighted cell is passed twice by the numbers above and left of it: first directly, then in the mirrors. A zombie there counts twice, a ghost or a vampire only once. Tap those numbers to see it, then fill in the grid.'**
  String get tutHaunt4;

  /// No description provided for @tutHaunt5.
  ///
  /// In en, this message translates to:
  /// **'Now a real grid. Start with numbers that are 0 or as big as they can get. Pencil marks help: a long press notes the monsters each cell can still hold.'**
  String get tutHaunt5;

  /// No description provided for @tutHauntS1.
  ///
  /// In en, this message translates to:
  /// **'The numbers at the two ends of a line of sight look at the same cells, but see them differently: a vampire before the first mirror counts at one end only, and so does a ghost. Cells between two mirrors are seen in a mirror from both ends. So don\'t stop at one number: go through the ways to fill the cells that meet both at once, and rule out every monster that fits none of them.'**
  String get tutHauntS1;

  /// No description provided for @tutHauntS2.
  ///
  /// In en, this message translates to:
  /// **'A hard grid. When stuck, take a cell with two monsters left and suppose one of them. If a number then sees too many or too few monsters, or a total can\'t be met, it is the other one.'**
  String get tutHauntS2;

  /// No description provided for @exHauntMany.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: the {count} at {end} would see too many monsters.'**
  String exHauntMany(Object cell, Object value, int count, Object end);

  /// No description provided for @exHauntFew.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: the {count} at {end} would see too few monsters.'**
  String exHauntFew(Object cell, Object value, int count, Object end);

  /// No description provided for @exHauntTotalDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{There is no {value} on this grid.} other{All {value} are placed ({count}): no other cell holds one.}}'**
  String exHauntTotalDone(Object value, int count);

  /// No description provided for @exHauntTotalNeed.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: only just enough cells are left for all {value} ({count}).'**
  String exHauntTotalNeed(Object cell, Object value, int count);

  /// No description provided for @exHauntLast.
  ///
  /// In en, this message translates to:
  /// **'{cell} is {value}: nothing else is left.'**
  String exHauntLast(Object cell, Object value);

  /// No description provided for @exHauntFill.
  ///
  /// In en, this message translates to:
  /// **'{cell} can\'t be {value}: no way to fill this line of sight meets both the {count} at {end} and the {count2} at {end2} with it there.'**
  String exHauntFill(Object cell, Object value, int count, Object end, int count2, Object end2);

  /// No description provided for @exHauntFailEmpty.
  ///
  /// In en, this message translates to:
  /// **'But then nothing fits in {cell}.'**
  String exHauntFailEmpty(Object cell);

  /// No description provided for @exHauntFailMany.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {end} sees too many monsters.'**
  String exHauntFailMany(int count, Object end);

  /// No description provided for @exHauntFailFew.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {end} sees too few monsters.'**
  String exHauntFailFew(int count, Object end);

  /// No description provided for @exHauntFailTotalMany.
  ///
  /// In en, this message translates to:
  /// **'But then there are too many {value} (there should be {count}).'**
  String exHauntFailTotalMany(Object value, int count);

  /// No description provided for @exHauntFailTotalFew.
  ///
  /// In en, this message translates to:
  /// **'But then there are too few cells left for all {value} (there should be {count}).'**
  String exHauntFailTotalFew(Object value, int count);

  /// No description provided for @exHauntFailFill.
  ///
  /// In en, this message translates to:
  /// **'But then the {count} at {end} and the {count2} at {end2} can\'t both be met.'**
  String exHauntFailFill(int count, Object end, int count2, Object end2);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en', 'pl', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
