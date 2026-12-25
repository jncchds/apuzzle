// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get settings => 'Налаштування';

  @override
  String get dailyTitle => 'Щоденні виклики';

  @override
  String get dailyCalendar => 'Календар';

  @override
  String dailyProgress(int done, int total) {
    return 'Розв’язано $done з $total';
  }

  @override
  String get dailyDayComplete => 'День завершено!';

  @override
  String get dailyNext => 'Наступна';

  @override
  String get dailyToday => 'Сьогодні';

  @override
  String get dailyChoose => 'Вибрати ігри';

  @override
  String dailyChooseHint(int count) {
    return 'Щодня випадає $count з вибраних ігор. Зміна діє від сьогодні, попередні дні зберігають свої ігри.';
  }

  @override
  String dailyChooseMin(int count) {
    return 'Виберіть щонайменше $count гри';
  }

  @override
  String get dailyChooseAll => 'Усі ігри';

  @override
  String get save => 'Зберегти';

  @override
  String get playCode => 'Грати за кодом головоломки';

  @override
  String get playCodeMenu => 'Грати за кодом…';

  @override
  String get inProgress => 'Триває';

  @override
  String get catNumbers => 'Числа';

  @override
  String get catGrids => 'Логічні сітки';

  @override
  String get catPaths => 'Шляхи та петлі';

  @override
  String get catCasual => 'Для відпочинку';

  @override
  String get searchHint => 'Пошук ігор';

  @override
  String get searchNone => 'Ігор не знайдено. Перегляньте категорії:';

  @override
  String searchAlternatives(String query) {
    return 'У нас немає «$query», але може сподобатися:';
  }

  @override
  String get yourGames => 'Ваші ігри';

  @override
  String gamesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гри',
      many: '$count ігор',
      few: '$count гри',
      one: '$count гра',
    );
    return '$_temp0';
  }

  @override
  String get pinGame => 'Закріпити у ваших іграх';

  @override
  String get unpinGame => 'Відкріпити з ваших ігор';

  @override
  String pinnedToast(String name) {
    return '$name закріплено у ваших іграх';
  }

  @override
  String unpinnedToast(String name) {
    return '$name відкріплено';
  }

  @override
  String get famFlood => 'Заливка';

  @override
  String get famFloodAbout => 'Перефарбовуйте поле, доки воно не стане одного кольору, за якомога менше ходів';

  @override
  String get tagShade => 'зафарбувати клітинки, затінити';

  @override
  String get tagLoop => 'намалювати петлю, цикл, замкнена лінія';

  @override
  String get tagPath => 'намалювати шлях, лінія, маршрут';

  @override
  String get tagNumbers => 'розставити числа, цифри';

  @override
  String get tagRegions => 'поділити на області, ділянки, регіони';

  @override
  String get tagSums => 'суми, додавання, арифметика, математика';

  @override
  String get tagLatin => 'латинський квадрат';

  @override
  String get tagCompare => 'порівняння, порівняти, більше, менше, нерівність, знаки';

  @override
  String get tagDots => 'крапки, кружки, кружок, удвічі, подвоєння, послідовні';

  @override
  String get tagPlace => 'розставити об’єкти';

  @override
  String get tagPieces => 'деталі, фігури, плитки, блоки, вкласти, пазл';

  @override
  String get tagConnect => 'з’єднати, поєднати, мости';

  @override
  String get tagColors => 'кольори, фарби';

  @override
  String get tagGuess => 'вгадати, вгадування';

  @override
  String get tagSlide => 'пересувати плитки, злиття';

  @override
  String get tagArcade => 'аркада, екшн, реакція';

  @override
  String get tagSymmetry => 'симетрія, симетричний';

  @override
  String get tagBinary => 'два символи, бінарна';

  @override
  String get tagMaze => 'лабіринт';

  @override
  String get size => 'Розмір';

  @override
  String get difficulty => 'Складність';

  @override
  String get difficultyEasy => 'Легко';

  @override
  String get difficultyMedium => 'Середньо';

  @override
  String get difficultyHard => 'Складно';

  @override
  String get difficultyExpert => 'Експерт';

  @override
  String notSolvedYet(Object difficulty) {
    return 'Ще не розв\'язано на рівні «$difficulty»';
  }

  @override
  String statsScore(Object count, Object score, Object time) {
    return 'Зіграно $count× · найкращий рахунок $score · найкращий час $time';
  }

  @override
  String statsTime(Object average, Object best, Object count) {
    return 'Розв\'язано $count× · найкраще $best · у середньому $average';
  }

  @override
  String get continueGame => 'Продовжити';

  @override
  String get newPuzzle => 'Нова головоломка';

  @override
  String get highlightErrors => 'Підсвічувати помилки під час гри';

  @override
  String get highlightErrorsHint => 'Вимкнено: помилки видно лише після натискання «Перевірити»';

  @override
  String get autoClearMarks => 'Автоматично прибирати позначки';

  @override
  String get autoClearMarksHint => 'Поставлене число прибирає цю позначку з рядка, стовпця й блоку';

  @override
  String get haptics => 'Вібровідгук';

  @override
  String get theme => 'Тема';

  @override
  String get themeSystem => 'Системна';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeDark => 'Темна';

  @override
  String get language => 'Мова';

  @override
  String get languageSystem => 'Як у системі';

  @override
  String get aboutLicenses => 'Про застосунок і ліцензії';

  @override
  String get releaseNotes => 'Що нового';

  @override
  String get aboutCredits => 'Написано за допомогою Claude Code і моделі Claude Opus 5.5';

  @override
  String get linksTitle => 'Відкривати посилання на головоломки в застосунку';

  @override
  String get linksOn => 'Надіслані посилання на головоломки відкриваються в APuzzle';

  @override
  String linksOff(Object host) {
    return 'Вимкнено: торкніться й додайте $host у «Відкривати підтримувані посилання»';
  }

  @override
  String linksUnknown(Object host) {
    return 'Виберіть APuzzle для посилань $host';
  }

  @override
  String get couldNotOpenSettings => 'Не вдалося відкрити системні налаштування';

  @override
  String get transferTitle => 'Перенести на інший пристрій';

  @override
  String get transferHint =>
      'Експортуйте тут, імпортуйте на іншому пристрої. Імпорт об’єднує дані: перемоги, найкращий час і щоденні результати обох пристроїв зберігаються, а з двох збережених ігор лишається новіша.';

  @override
  String get transferExportFile => 'Експорт у файл';

  @override
  String get transferImportFile => 'Імпорт із файлу';

  @override
  String get transferCopy => 'Скопіювати як текст';

  @override
  String get transferPaste => 'Вставити текст';

  @override
  String get transferCopied => 'Прогрес скопійовано. Вставте його на іншому пристрої.';

  @override
  String get transferSaved => 'Прогрес збережено у файл';

  @override
  String transferImported(int count) {
    return 'Прогрес об’єднано. Оновлено записів: $count';
  }

  @override
  String get transferNothingNew => 'Нічого нового: на цьому пристрої вже все є';

  @override
  String get transferBadData => 'Це не прогрес APuzzle, або дані пошкоджені';

  @override
  String get transferSaveFailed => 'Не вдалося зберегти файл';

  @override
  String get transferCopyFailed => 'Не вдалося скопіювати в буфер обміну';

  @override
  String get installApp => 'Встановити застосунок';

  @override
  String get installAppHint => 'Додайте APuzzle на головний екран; він відкриватиметься в окремому вікні';

  @override
  String get installAppIos => 'Торкніться кнопки «Поділитися» в браузері, а потім «На початковий екран».';

  @override
  String get submitConflicts => 'Деякі клітинки порушують правила';

  @override
  String get submitIncomplete => 'Ще не завершено';

  @override
  String get submitWrong => 'Не зовсім так';

  @override
  String get restartTitle => 'Почати спочатку?';

  @override
  String get restartBody => 'Усі ваші ходи буде стерто. Це можна скасувати.';

  @override
  String get cancel => 'Скасувати';

  @override
  String get restart => 'Спочатку';

  @override
  String get gotIt => 'Зрозуміло';

  @override
  String get rules => 'Правила';

  @override
  String get copyShareLink => 'Копіювати посилання';

  @override
  String get shareLinkCopied => 'Посилання скопійовано';

  @override
  String get couldNotGenerate => 'Не вдалося створити головоломку';

  @override
  String get tryAgain => 'Спробувати ще';

  @override
  String get generating => 'Створюємо головоломку…';

  @override
  String get generatingSlow => 'Пошук гарного поля може тривати кілька секунд.';

  @override
  String get tapToCycle => 'Перебір дотиком';

  @override
  String get palette => 'Палітра';

  @override
  String get undo => 'Скасувати';

  @override
  String get redo => 'Повторити';

  @override
  String get hint => 'Підказка';

  @override
  String get submit => 'Перевірити';

  @override
  String get erase => 'Стерти';

  @override
  String get pencilMarks => 'Позначки олівцем';

  @override
  String get solved => 'Розв\'язано!';

  @override
  String scoreValue(Object score) {
    return 'Рахунок $score';
  }

  @override
  String get newBest => 'новий рекорд!';

  @override
  String bestValue(Object value) {
    return 'рекорд $value';
  }

  @override
  String hintsUsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count підказки',
      many: '$count підказок',
      few: '$count підказки',
      one: '$count підказка',
    );
    return '$_temp0';
  }

  @override
  String get home => 'Головна';

  @override
  String get copyResult => 'Копіювати результат';

  @override
  String get resultCopied => 'Результат скопійовано, надішліть його другові';

  @override
  String shareSolved(int hints, Object name, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      hints,
      locale: localeName,
      other: '«$name»: розв\'язано за $time з $hints підказки.',
      many: '«$name»: розв\'язано за $time з $hints підказками.',
      few: '«$name»: розв\'язано за $time з $hints підказками.',
      one: '«$name»: розв\'язано за $time з $hints підказкою.',
      zero: '«$name»: розв\'язано за $time.',
    );
    return '$_temp0';
  }

  @override
  String shareScored(int hints, Object score, Object name, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      hints,
      locale: localeName,
      other: '«$name»: рахунок $score за $time з $hints підказки.',
      many: '«$name»: рахунок $score за $time з $hints підказками.',
      few: '«$name»: рахунок $score за $time з $hints підказками.',
      one: '«$name»: рахунок $score за $time з $hints підказкою.',
      zero: '«$name»: рахунок $score за $time.',
    );
    return '$_temp0';
  }

  @override
  String get shareChallenge => 'Зможеш краще?';

  @override
  String get paste => 'Вставити';

  @override
  String get play => 'Грати';

  @override
  String couldNotOpenLink(Object error) {
    return 'Не вдалося відкрити посилання: $error';
  }

  @override
  String codeExpected(Object example) {
    return 'Очікується код на зразок $example';
  }

  @override
  String codeUnknownPuzzle(Object id) {
    return 'Невідома головоломка «$id»';
  }

  @override
  String codeNoSize(Object name, Object size) {
    return '«$name» не має розміру $size';
  }

  @override
  String codeNoDifficulty(Object level, Object name) {
    return '«$name» не має складності «$level»';
  }

  @override
  String codeBadSeed(Object seed) {
    return 'Неправильне зерно «$seed»';
  }

  @override
  String codeBadVersion(Object version) {
    return 'Неправильна версія «$version»';
  }

  @override
  String get codeOtherVersion => 'Цей код з іншої версії застосунку, тож головоломка не збіглася б';

  @override
  String codeNoOption(Object choice, Object name) {
    return '«$name» не має параметра «$choice»';
  }

  @override
  String codeNoChoice(Object choice, Object name, Object option) {
    return '«$name»: параметр «$option» не має варіанта «$choice»';
  }

  @override
  String get valueSun => 'Сонце';

  @override
  String get valueMoon => 'Місяць';

  @override
  String get valueDot => 'Крапка';

  @override
  String get valueCrown => 'Корона';

  @override
  String get valueShade => 'Зафарбувати';

  @override
  String get valueGrass => 'Трава';

  @override
  String get valueTent => 'Намет';

  @override
  String get valueSea => 'Море';

  @override
  String get valueLamp => 'Лампа';

  @override
  String get valueGhost => 'Привид';

  @override
  String get valueVampire => 'Вампір';

  @override
  String get valueZombie => 'Зомбі';

  @override
  String get colorBlue => 'Синій';

  @override
  String get colorPink => 'Рожевий';

  @override
  String get colorYellow => 'Жовтий';

  @override
  String get colorGreen => 'Зелений';

  @override
  String get outOfMoves => 'Ходи скінчилися: скасуйте хід або почніть спочатку';

  @override
  String movesOfLimit(Object moves, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '$limit ходу',
      many: '$limit ходів',
      few: '$limit ходи',
      one: '$limit хід',
    );
    return '$moves / $_temp0';
  }

  @override
  String get bondsCantCross => 'Зв\'язки не можуть перетинатися';

  @override
  String get mamboName => 'Сонце й Місяць';

  @override
  String get mamboTagline => 'Урівноважте сонця й місяці';

  @override
  String get mamboRules =>
      '• Заповніть кожну клітинку сонцем або місяцем.\n• Не більше 2 однакових символів поспіль у рядку чи стовпці.\n• У кожному рядку й стовпці порівну сонць і місяців.\n• «=» між двома клітинками: у них однаковий символ.\n• «×» між двома клітинками: у них різні символи.\n• Заблоковані клітинки задано наперед.\n\nТоркніться клітинки, щоб перебрати: порожньо → сонце → місяць. Довге натискання / правий клік — у зворотному порядку.';

  @override
  String get sudokuName => 'Судоку';

  @override
  String get sudokuTagline => 'Кожне число раз у рядку, стовпці й блоці';

  @override
  String get sudokuRules =>
      '• Заповніть кожну клітинку числом від 1 до N (N — розмір сітки).\n• Кожне число трапляється рівно один раз у кожному рядку, кожному стовпці й кожному блоці.\n• Задані числа змінювати не можна.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім числа. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get kingsName => 'Корони';

  @override
  String get kingsTagline => 'Одна корона в рядку, стовпці й області';

  @override
  String get kingsRules =>
      '• Поставте рівно одну корону в кожен рядок, кожен стовпець і кожну кольорову область.\n• Корони не можуть торкатися одна одної, навіть по діагоналі.\n\nТоркніться клітинки, щоб перебрати: порожньо → крапка (ваша позначка «тут корони немає») → корона. Правий клік — у зворотному порядку. Проведіть пальцем по клітинках, щоб позначити їх усі одразу. Довге натискання ставить крапки в усіх клітинках, де через поставлені корони корони вже бути не може.';

  @override
  String get huesName => 'Відтінки';

  @override
  String get huesTagline => 'Порахуйте однакові кольори навколо чисел';

  @override
  String get huesRules =>
      '• Розфарбуйте кожну порожню клітинку кольорами з палітри.\n• Кожна клітинка з числом показує, скільки порожніх клітинок навколо неї (усі 8 сусідів, разом із діагональними) мають бути того самого кольору, що й вона.\n• Число зменшується, коли ви фарбуєте відповідних сусідів, тож воно показує, скільки ще бракує.\n• Самі клітинки з числами не враховуються.\n\nВиберіть колір у палітрі й торкайтеся клітинок, щоб фарбувати (повторний дотик очищає), або торкайтеся клітинки, щоб перебирати кольори.';

  @override
  String get mosaicName => 'Мозаїка';

  @override
  String get mosaicTagline => 'Залийте поле одним кольором';

  @override
  String get mosaicRules =>
      '• Кольорова область у верхньому лівому куті — ваша.\n• Виберіть колір: ваша область набуває цього кольору й поглинає всі сусідні клітинки такого ж кольору.\n• Зафарбуйте все поле одним кольором, не перевищивши ліміт ходів.\n\nТоркніться кольору в палітрі або будь-якої клітинки, щоб узяти її колір.';

  @override
  String get mosaicHintWhy =>
      'Ваша область росте з виділеного кута. Колір, який вибирає цей хід, починає найкоротший знайдений шлях зафарбувати все поле одним кольором.';

  @override
  String get blendName => 'Злиття';

  @override
  String get blendTagline => 'Перефарбовуйте плями, доки не лишиться один колір';

  @override
  String get blendRules =>
      '• Поле складається з кольорових плям (сусідніх клітинок одного кольору).\n• Виберіть колір і торкніться будь-якої плями, щоб перефарбувати її. Вона зливається з усіма сусідніми плямами цього кольору.\n• Зробіть усе поле одного кольору, не перевищивши ліміт ходів.\n\nКолір у палітрі лишається вибраним, тож можна перефарбувати кілька плям поспіль.';

  @override
  String get blendHintWhy =>
      'Цей хід перефарбовує виділену пляму: він починає найкоротший знайдений шлях зафарбувати все поле одним кольором.';

  @override
  String get popName => 'Бульбашки';

  @override
  String get popTagline => 'Лопайте великі групи — отримуйте багато очок';

  @override
  String get popRules =>
      '• Торкніться групи з 2 або більше сусідніх бульбашок одного кольору, щоб виділити її; торкніться ще раз, щоб лопнути.\n• Група з n бульбашок дає n × (n − 1) очок, тож великі групи варто збирати.\n• Бульбашки згори падають униз, а порожні стовпці зсуваються праворуч.\n\nРежими\n• Звичайний: лише це.\n• Зсув: кожен рядок також зсувається праворуч, закриваючи проміжки.\n• Безкінечний: коли звільняється місце, зліва з\'являються нові стовпці.\n• Мега: Зсув і Безкінечний разом.\n\nЦілі\n• Очистити поле: лопніть усі бульбашки (лише Звичайний режим; розв\'язок завжди є).\n• Цільовий рахунок: наберіть потрібну кількість очок, поки є ходи.\n• Вільна гра: без мети, просто побийте свій рекорд.\n\nГра закінчується, коли не лишається жодної групи з 2 бульбашок.';

  @override
  String get popHintWhy =>
      'Лопніть виділену групу: з випробуваних способів грати далі вона починає той, що дає найбільше очок.';

  @override
  String get popMode => 'Режим';

  @override
  String get popModeStandard => 'Звичайний';

  @override
  String get popModeStandardHint => 'Бульбашки падають униз; порожні стовпці зсуваються праворуч.';

  @override
  String get popModeShifter => 'Зсув';

  @override
  String get popModeShifterHint => 'Рядки також зсуваються праворуч, закриваючи всі проміжки.';

  @override
  String get popModeContinuous => 'Безкінечний';

  @override
  String get popModeContinuousHint => 'Коли звільняється місце, зліва з\'являються нові стовпці.';

  @override
  String get popModeMega => 'Мега';

  @override
  String get popModeMegaHint => 'Зсув і Безкінечний разом.';

  @override
  String get popGoal => 'Мета';

  @override
  String get popGoalClear => 'Очистити поле';

  @override
  String get popGoalClearHint => 'Лопніть усі бульбашки. Розв\'язок завжди є.';

  @override
  String get popGoalTarget => 'Цільовий рахунок';

  @override
  String get popGoalTargetHint => 'Наберіть потрібний рахунок, поки лишаються ходи.';

  @override
  String get popGoalFree => 'Вільна гра';

  @override
  String get popGoalFreeHint => 'Без мети: грайте до кінця й побийте свій рекорд.';

  @override
  String get popCleared => 'Очищено!';

  @override
  String get popTargetReached => 'Мети досягнуто!';

  @override
  String get popGameOver => 'Гру закінчено';

  @override
  String popStuckBubbles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ходів немає, на полі $count бульбашки: скасуйте хід або почніть спочатку',
      many: 'Ходів немає, на полі $count бульбашок: скасуйте хід або почніть спочатку',
      few: 'Ходів немає, на полі $count бульбашки: скасуйте хід або почніть спочатку',
      one: 'Ходів немає, на полі $count бульбашка: скасуйте хід або почніть спочатку',
    );
    return '$_temp0';
  }

  @override
  String popStuckPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ходів немає, бракує $count очка: скасуйте хід або почніть спочатку',
      many: 'Ходів немає, бракує $count очок: скасуйте хід або почніть спочатку',
      few: 'Ходів немає, бракує $count очок: скасуйте хід або почніть спочатку',
      one: 'Ходів немає, бракує $count очка: скасуйте хід або почніть спочатку',
    );
    return '$_temp0';
  }

  @override
  String popPoints(Object score) {
    return '$score оч.';
  }

  @override
  String popLeft(Object count) {
    return 'лишилось $count';
  }

  @override
  String popColumns(Object count) {
    return '+$count стовп.';
  }

  @override
  String get mergeName => '2048';

  @override
  String get mergeTagline => 'Зсувай плитки, зливай пари, збирай найбільшу';

  @override
  String get mergeRules =>
      '• Проведи пальцем (або натисни стрілку), щоб усі плитки з’їхали в той бік до упору.\n• Дві плитки з однаковим числом, що зіткнулися, зливаються в одну з їхньою сумою. За один хід плитка зливається лише раз.\n• Після кожного ходу на порожній клітинці з’являється нова 2 (іноді 4).\n• Кожне злиття дає стільки очок, скільки на новій плитці.\n\nЦілі\n• Збери плитку: досягни цільової плитки (вона залежить від розміру поля та складності).\n• Вільна гра: грай, доки поле не заблокується, і побий свій рекорд.\n\nГра закінчується, коли поле заповнене і жодні сусіди не збігаються.';

  @override
  String get mergeHintWhy =>
      'Якщо дивитися на два ходи вперед, цей зсув лишає найбільше місця для злиттів. Виділені плитки при цьому зливаються.';

  @override
  String get mergeGoalTarget => 'Збери плитку';

  @override
  String get mergeGoalTargetHint => 'Досягни цільової плитки, доки поле не заблоковане.';

  @override
  String get mergeGoalFreeHint => 'Без мети: грай, доки поле не заблокується, і побий свій рекорд.';

  @override
  String mergeReached(int tile) {
    return '$tile!';
  }

  @override
  String get mergeStuck => 'Ходів немає: скасуй хід або почни знову';

  @override
  String mergeBest(int tile) {
    return 'Макс. $tile';
  }

  @override
  String get snakeName => 'Змійка';

  @override
  String get snakeTagline => 'Їж яблука, рости й не кусай себе за хвіст';

  @override
  String get snakeRules =>
      '• Змійка повзе сама. Проведи пальцем (або натисни стрілку), щоб повернути її.\n• Кожне яблуко подовжує її на одну клітинку і дає очко. Що довша змійка, то вона трохи швидша.\n• Удар об стіну чи об себе завершує гру.\n• Торкнися поля (або натисни пробіл), щоб поставити паузу, і проведи пальцем, щоб продовжити.\n\nЦілі\n• Вільна гра: з’їж якомога більше яблук і побий свій рекорд.\n• Ціль за яблуками: з’їж задану кількість яблук (більше на великих полях і вищій складності) і не розбийся.\n\nСкладність задає швидкість.';

  @override
  String get snakeGoalTarget => 'Ціль за яблуками';

  @override
  String get snakeGoalTargetHint => 'З’їж задану кількість яблук і не розбийся.';

  @override
  String get snakeGoalFreeHint => 'Без мети: з’їж якомога більше яблук, поки не розіб’єшся.';

  @override
  String snakeFed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count яблука!',
      many: '$count яблук!',
      few: '$count яблука!',
      one: '$count яблуко!',
    );
    return '$_temp0';
  }

  @override
  String get snakeFull => 'Поле заповнене!';

  @override
  String snakeApples(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count яблука',
      many: '$count яблук',
      few: '$count яблука',
      one: '$count яблуко',
    );
    return '$_temp0';
  }

  @override
  String snakeLength(int count) {
    return 'Довжина $count';
  }

  @override
  String get snakeStart => 'Проведи пальцем, щоб почати';

  @override
  String get snakePaused => 'Пауза: проведи пальцем, щоб продовжити';

  @override
  String get snakeCrashed => 'Аварія! Торкнися, щоб спробувати ще';

  @override
  String get junctionName => 'Стрілочник';

  @override
  String get junctionTagline => 'Перемикай стрілки й відправ кожен потяг на його станцію';

  @override
  String get junctionRules =>
      '• Потяги по одному виїжджають з тунелю і самі їдуть колією.\n• Кожен потяг має символ, і його станція має такий самий.\n• На стрілці колія розходиться надвоє. Торкнися стрілки, щоб перевести її: важіль показує гілку, якою поїде наступний потяг. Потяг їде тією гілкою, на яку переведена стрілка, коли він її проїжджає.\n• Потяг, що доїхав до своєї станції, приносить очко; потяг на чужій станції — промах.\n• Торкнися поля деінде (або натисни пробіл), щоб поставити паузу, і торкнися, щоб продовжити.\n\nЦілі\n• 20 потягів: проведи задану кількість потягів і доправ якомога більше на їхні станції.\n• На час: доправ якомога більше потягів на їхні станції за дві хвилини.\n\nСкладність задає швидкість, як часто вирушають потяги і скільки є станцій; на більших полях більше стрілок.';

  @override
  String junctionGoalTrains(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count потяга',
      many: '$count потягів',
      few: '$count потяги',
      one: '$count потяг',
    );
    return '$_temp0';
  }

  @override
  String get junctionGoalTrainsHint => 'Проведи задану кількість потягів і доправ якомога більше на їхні станції.';

  @override
  String junctionGoalTimed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини',
      many: '$count хвилин',
      few: '$count хвилини',
      one: '$count хвилина',
    );
    return '$_temp0';
  }

  @override
  String get junctionGoalTimedHint => 'Доправ якомога більше потягів на їхні станції, поки не вийшов час.';

  @override
  String junctionFinished(int count, int total) {
    return '$count з $total потягів на своїх станціях';
  }

  @override
  String get junctionTimeUp => 'Час вийшов!';

  @override
  String junctionArrived(int count) {
    return 'Доїхали: $count';
  }

  @override
  String junctionMisses(int count) {
    return 'Промахи: $count';
  }

  @override
  String get junctionStart => 'Торкнися, щоб почати';

  @override
  String get junctionPaused => 'Пауза: торкнися, щоб продовжити';

  @override
  String get junctionWrong => 'Не та станція! Торкнися, щоб спробувати ще';

  @override
  String get turnaboutName => 'Круговерть';

  @override
  String get turnaboutTagline => 'Випередь суперника до зірки в лабіринті, що весь час обертається';

  @override
  String get turnaboutRules =>
      '• Ти й суперник стартуєте в протилежних кутах лабіринту, а між вами зірка, однаково далеко від обох.\n• Проведи пальцем (або натисни стрілку), щоб перейти на одну клітинку; веди палець далі, щоб іти далі. Суперник біжить найкоротшим шляхом у своєму темпі.\n• Що кілька секунд увесь лабіринт повертається на чверть оберту (на складному рівні іноді на пів оберту). Стрілка попереджає перед поворотом. Напрямки лишаються екранними: вгору — завжди вгору на екрані.\n• Хто першим дістанеться зірки, виграє раунд. Кожен раунд — новий лабіринт.\n• Торкнися поля (або натисни пробіл), щоб поставити на паузу.\n\nЦілі\n• 5 раундів: виграй якомога більше раундів.\n• 3 життя: грай, доки суперник не виграє три раунди; з твоїми перемогами він трохи пришвидшується.\n\nСкладність задає швидкість суперника, лабіринти і як часто вони повертаються.';

  @override
  String get turnaboutGoalRoundsHint => 'Зіграй задану кількість раундів і виграй якомога більше.';

  @override
  String turnaboutGoalLivesHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раунду',
      many: '$count раундів',
      few: '$count раунди',
      one: '$count раунд',
    );
    return 'Грай, доки суперник не виграє $_temp0; з твоїми перемогами він пришвидшується. Побий свій рекорд.';
  }

  @override
  String turnaboutFinished(int count, int total) {
    return 'Виграно раундів: $count з $total';
  }

  @override
  String turnaboutStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раунду виграно',
      many: '$count раундів виграно',
      few: '$count раунди виграно',
      one: '$count раунд виграно',
      zero: 'Жодного виграного раунду',
    );
    return '$_temp0';
  }

  @override
  String turnaboutRound(int round) {
    return 'Раунд $round';
  }

  @override
  String turnaboutScore(int wins, int losses) {
    return 'Ти $wins : $losses Суперник';
  }

  @override
  String get turnaboutStart => 'Проведи пальцем, щоб почати';

  @override
  String get turnaboutPaused => 'Пауза: проведи пальцем, щоб продовжити';

  @override
  String get turnaboutWon => 'Зірка твоя! Проведи пальцем, щоб почати наступний раунд';

  @override
  String get turnaboutLost => 'Суперник був швидшим. Проведи пальцем, щоб почати наступний раунд';

  @override
  String get turnaboutLostPractice => 'Суперник був швидшим! Торкнися, щоб спробувати ще';

  @override
  String get pipesName => 'Труби';

  @override
  String get pipesTagline => 'З\'єднайте всі труби з джерелом';

  @override
  String get pipesRules =>
      '• Повертайте плитки так, щоб кожна труба була з\'єднана з джерелом (плитка з кільцем).\n• Жоден кінець труби не може лишатися відкритим, а мережа не може мати петель.\n• Вода тече всім, що вже з\'єднано з джерелом.\n• Плитки з крапкою в куті закріплені й уже стоять на місці.\n\nТоркніться плитки, щоб повернути її за годинниковою стрілкою; довге натискання / правий клік повертає назад.';

  @override
  String get pipesHintWhy => 'Цей хід повертає виділену плитку так, як вона лежить у мережі, що з\'єднує всі труби.';

  @override
  String get famPlumbing => 'Водопровід';

  @override
  String get famPlumbingAbout => 'Повертайте плитки з трубами, доки вода не потече куди треба';

  @override
  String get channelName => 'Канал';

  @override
  String get channelTagline => 'Проведіть воду від джерела до стоку';

  @override
  String get channelRules =>
      '• Повертайте плитки так, щоб одна труба несла воду від джерела (плитка з кільцем) до стоку (плитка з квадратом).\n• Інші плитки не мають значення, а кінці труб можуть лишатися відкритими.\n• Вода виходить із плитки всіма іншими кінцями, але через міст (перехрестя) йде лише прямо, тож труба може пройти мостом двічі.\n• Плитки з крапкою в куті закріплені й уже стоять на місці.\n\nТоркніться плитки, щоб повернути її за годинниковою стрілкою; довге натискання / правий клік повертає назад.';

  @override
  String get channelHintWhy =>
      'Цей хід повертає виділену плитку, щоб вода пройшла на плитку далі вздовж труби, для якої треба повернути найменше плиток.';

  @override
  String get shikakuName => 'Сікаку';

  @override
  String get shikakuTagline => 'Поділіть сітку на прямокутники з числами';

  @override
  String get shikakuRules =>
      '• Поділіть усю сітку на прямокутники (квадрати теж рахуються).\n• У кожному прямокутнику рівно одне число.\n• Це число дорівнює площі прямокутника в клітинках.\n\nПроведіть від одного кута до протилежного, щоб намалювати прямокутник. Торкніться прямокутника, щоб прибрати його.';

  @override
  String get trailName => 'Стежка';

  @override
  String get trailTagline => 'Один шлях через усі клітинки, числа по порядку';

  @override
  String get trailRules =>
      '• Намалюйте один шлях, що починається з 1 і проходить через кожну клітинку рівно один раз.\n• Шлях рухається вгору, вниз, ліворуч або праворуч (без діагоналей).\n• Він має проходити числа по порядку (1 → 2 → 3 → …) і закінчуватися на останньому числі.\n\nПроводьте, щоб малювати. Поверніться назад шляхом, щоб скасувати кроки, або торкніться клітинки шляху, щоб обрізати його там.';

  @override
  String get atomsName => 'Атоми';

  @override
  String get atomsTagline => 'З\'єднайте атоми відповідно до їхніх чисел';

  @override
  String get atomsRules =>
      '• З\'єднайте атоми горизонтальними або вертикальними зв\'язками.\n• Кожен атом має мати рівно стільки зв\'язків, скільки вказує його число.\n• Два атоми можуть мати один або два спільні зв\'язки.\n• Зв\'язки не можуть перетинатися чи проходити крізь атоми.\n• Усі атоми мають бути з\'єднані в одну молекулу.\n\nПроведіть від атома до сусіда, щоб додати зв\'язок (1 → 2 → нічого). Також можна торкнутися проміжку між двома атомами.';

  @override
  String get litsName => 'Тетра';

  @override
  String get litsTagline => 'Одне тетраміно в кожній області';

  @override
  String get litsRules =>
      '• Зафарбуйте рівно 4 з\'єднані клітинки в кожній обведеній області, щоб вийшла фігура L, I, T або S (повороти й віддзеркалення дозволено).\n• Усі зафарбовані клітинки разом утворюють одну зв\'язну область.\n• Жоден блок 2×2 не може бути зафарбований повністю.\n• Дві однакові фігури не можуть торкатися одна одної через межу області.\n\nТоркніться клітинки, щоб перебрати: порожньо → зафарбовано → крапка (ваша позначка «не зафарбовано»).';

  @override
  String get labyrinthName => 'Лабіринт';

  @override
  String get labyrinthTagline => 'Знайдіть шлях з кута в кут';

  @override
  String get labyrinthRules =>
      '• Знайдіть шлях крізь лабіринт від входу в лівому верхньому куті до виходу в правому нижньому.\n• Крізь стіни проходити не можна.\n\nПроводьте від кінця шляху, щоб іти далі. Проведіть назад, щоб повернутися, або торкніться клітинки шляху, щоб відступити до неї.';

  @override
  String get labyrinthHintWhy => 'Цей хід веде шлях виділеними клітинками до виходу, аж до наступного розгалуження.';

  @override
  String get labyrinthHintBack =>
      'Шлях зійшов із дороги до виходу: цей хід обрізає його до місця, де це сталося, і веде далі виділеними клітинками до наступного розгалуження.';

  @override
  String get tagDrive => 'їхати, машина, авто, таксі, забрати, доставити, тварини, улюбленці, пальне, маршрут';

  @override
  String get homewardName => 'Додому';

  @override
  String get homewardTagline => 'Розвезіть усіх тварин додому, поки не скінчилося пальне';

  @override
  String get homewardRules =>
      '• Їдьте машиною дорогами. Кожна дорога між двома перехрестями коштує одну одиницю пального.\n• Під\'їдьте до тварини, щоб забрати її, а тоді до дому з таким самим значком, щоб її висадити. Це стається само собою.\n• Місць у машині небагато: тварина, до якої ви під\'їхали, коли всі місця зайняті, чекає далі. Якщо місце є, вона завжди сідає.\n• Привезіть усіх тварин додому, поки не скінчилося пальне.\n\nТоркніться перехрестя поруч із машиною або далі по прямій дорозі, щоб поїхати туди. Або проводьте пальцем уздовж доріг. Якщо пальне скінчилося, скасуйте хід або почніть спочатку.';

  @override
  String get homewardHintWhy =>
      'Їдьте до виділеного перехрестя: це перша дорога найкоротшого плану, що доставляє всіх тварин додому з пальним, яке лишилося.';

  @override
  String get homewardHintBack =>
      'Звідси пального вже не вистачить, тож цей хід повертає маршрут туди, де його ще досить, а тоді їде до виділеного перехрестя.';

  @override
  String homewardFuel(int left, int limit) {
    return 'Пальне $left / $limit';
  }

  @override
  String get homewardOutOfFuel => 'Пальне скінчилося: скасуйте хід або почніть спочатку';

  @override
  String get tutHomeward1 =>
      'Торкніться перехрестя поруч із машиною, щоб поїхати туди. Кожна дорога коштує одну одиницю пального. Під\'їдьте до тварини, щоб забрати її, і відвезіть до дому з таким самим значком.';

  @override
  String get tutHomeward2 =>
      'У цій машині одне місце. Тварина, до якої ви під\'їхали, коли місце зайняте, чекає далі, тож відвезіть одну додому, перш ніж їхати по наступну. Привезіть обох додому.';

  @override
  String get tutHomeward3 =>
      'Тепер пального впритул, а в машині два місця. Мчати до найближчої тварини не завжди найкраще: сплануйте шлях, що забирає обох, а потім проходить повз обидва доми.';

  @override
  String get tutHomeward4 =>
      'Тепер справжнє поле. Перш ніж рушати, подивіться, де живе кожна тварина, і сплануйте шлях, що дорогою проходить повз тварин і доми.';

  @override
  String get tutHomewardS1 =>
      'Зв\'язуйте поїздки: плануйте так, щоб кожна висадка була дорогою до наступної тварини, і забирайте тварину раніше, якщо її дім лежить на шляху, яким ви все одно поїдете. На цьому полі пального впритул.';

  @override
  String get tutHomewardS2 =>
      'На складних полях пального впритул, а в машині лише два місця. Сплануйте весь шлях до першої дороги: місце, зайняте зарано, змусить проїхати повз потрібну тварину, тож іноді об\'їдьте тварину іншою дорогою.';

  @override
  String get blockadeName => 'Блокада';

  @override
  String get blockadeTagline => 'Прослизніть повз патрульні кораблі до гавані';

  @override
  String get blockadeRules =>
      '• Доведіть човен до гавані. За хід човен пересувається на одну клітинку (вгору, вниз, ліворуч або праворуч) або чекає на місці. Скелі заступають шлях.\n• Після кожного ходу кожен патрульний корабель пливе на одну клітинку своїм маршрутом: туди й назад уздовж лінії або по колу. Маршрут намальовано на полі, а кільце показує, де корабель буде після вашого наступного ходу.\n• Не попадіться: ніколи не закінчуйте хід у клітинці корабля і не міняйтеся з кораблем місцями. Жоден корабель не заходить на старт і в гавань.\n• Дістаньтеся гавані за ходи, що у вас є.\n\nТоркніться клітинки поруч із човном, щоб попливти туди, або проводьте пальцем. Торкніться човна або «Чекати», щоб пропустити хід. На клавіатурі — стрілки й пробіл. Якщо вас спіймали або ходи скінчилися, скасуйте хід або почніть спочатку.';

  @override
  String get blockadeHintWhy =>
      'Ведіть човен на виділену клітинку (або чекайте там): це перший хід найшвидшого шляху, на якому човна не спіймає жоден патруль.';

  @override
  String get blockadeHintBack =>
      'Звідси вже не дістатися гавані безпечно за ходи, що лишилися, тож цей хід повертає ходи туди, де ще можна, а тоді йде на виділену клітинку.';

  @override
  String blockadeTurn(int turn, int limit) {
    return 'Хід $turn / $limit';
  }

  @override
  String get blockadeWait => 'Чекати';

  @override
  String get blockadeCaught => 'Патруль спіймав човен: скасуйте хід або почніть спочатку';

  @override
  String get blockadeOutOfTurns => 'Ходи скінчилися: скасуйте хід або почніть спочатку';

  @override
  String get tutBlockade1 =>
      'Торкніться клітинки поруч із човном, щоб попливти туди: одна клітинка за хід. Скелі заступають шлях. Допливіть до гавані.';

  @override
  String get tutBlockade2 =>
      'Після кожного вашого ходу кожен патрульний корабель пливе на одну клітинку своїм маршрутом, а кільце показує, куди він попливе далі. Не закінчуйте хід там, де буде корабель, і не міняйтеся з ним місцями. Торкніться човна або «Чекати», щоб пропустити хід.';

  @override
  String get tutBlockade3 =>
      'Цей корабель кружляє довкола острова, а зайвих ходів немає: лічильник показує, скільки їх у вас. Короткий шлях веде просто назустріч кораблю, а чекати ніколи. Обпливіть острів з іншого боку, слідом за кораблем.';

  @override
  String get tutBlockade4 =>
      'Тепер справжнє поле. Перш ніж рушати, простежте, куди пливе кожен корабель, і сплануйте, коли проминути кожен.';

  @override
  String get tutBlockadeS1 =>
      'Корабель ніколи не заскочить вас зненацька: точки показують увесь його маршрут, а кільце — де він буде після вашого ходу. У клітинку, яку корабель саме покидає, пливти можна, якщо він не пливе в клітинку, яку покидаєте ви. Тут зайвих ходів немає: рахуйте такт кораблів і прослизайте в проміжки.';

  @override
  String get tutBlockadeS2 =>
      'На складних полях зайвих ходів немає. Сплануйте весь шлях до першого ходу: якщо треба чекати, чекайте там, куди не запливає жоден корабель, а обхід слідом за кораблем часто кращий, ніж чекання на нього.';

  @override
  String get campName => 'Кемпінг';

  @override
  String get campTagline => 'Поставте намет біля кожного дерева';

  @override
  String get campRules =>
      '• Поставте по одному намету на кожне дерево, поруч із ним (вгорі, внизу, ліворуч або праворуч).\n• У кожного дерева свій намет, і кожен намет належить одному сусідньому дереву.\n• Намети не торкаються один одного, навіть по діагоналі.\n• Числа за межами сітки показують, скільки наметів у кожному рядку та стовпці.\n\nТоркніться клітинки, щоб перебрати: порожньо → трава (ваша позначка «тут намету немає») → намет. Правий клік — у зворотному порядку. Проведіть пальцем по клітинках, щоб позначити їх усі одразу. Довге натискання кладе траву в усіх клітинках, де через поставлені намети намету вже бути не може.';

  @override
  String get islandsName => 'Острови';

  @override
  String get islandsTagline => 'Затопіть море навколо островів із числами';

  @override
  String get islandsRules =>
      '• Зафарбуйте море так, щоб незафарбовані клітинки утворили острови.\n• На кожному острові рівно одне число, і воно дорівнює розміру острова в клітинках.\n• Острови межують лише з морем, а не один з одним (кутами по діагоналі можна).\n• Усе море з\'єднане в одне ціле, і в ньому немає блоків 2×2.\n\nТоркніться клітинки, щоб перебрати: порожньо → море → крапка (ваша позначка «суходіл»). Довге натискання / правий клік — у зворотному порядку.';

  @override
  String get minesName => 'Міни';

  @override
  String get minesTagline => 'Знайдіть усі міни, лише логікою';

  @override
  String get minesRules =>
      '• Відкрийте всі клітинки без мін.\n• Число показує, скільки мін у 8 клітинках навколо нього.\n• Вгадувати ніколи не доведеться: кожне поле можна розчистити логікою.\n• Якщо навколо відкритої клітинки мін немає, її сусіди відкриваються теж.\n\nТоркніться клітинки, щоб копати, довге натискання / правий клік ставить прапорець (або ввімкніть «Прапорець» внизу). Торкніться числа, біля якого стоять усі прапорці, щоб розкопати решту навколо нього. Якщо копнути міну, вона вибухне й отримає прапорець, а гра триває.';

  @override
  String get minesDig => 'Копати';

  @override
  String get minesFlag => 'Прапорець';

  @override
  String get minesBoom => 'Бум! Це була міна, тепер вона позначена';

  @override
  String get lampsName => 'Лампи';

  @override
  String get lampsTagline => 'Освітіть усі клітинки, лампи не світять одна на одну';

  @override
  String get lampsRules =>
      '• Ставте лампи в порожні клітинки (не на стіни). Лампа освітлює свою клітинку, а також рядок і стовпець до найближчої стіни.\n• Кожна порожня клітинка має бути освітлена.\n• Жодна лампа не може світити на іншу лампу.\n• Число на стіні показує, скільки ламп стоїть поруч із нею (вгорі, внизу, ліворуч або праворуч).\n\nТоркніться клітинки, щоб перебрати: порожньо → крапка (ваша позначка «лампи немає») → лампа. Довге натискання / правий клік — у зворотному порядку.';

  @override
  String get fenceName => 'Паркан';

  @override
  String get fenceTagline => 'Одна петля навколо чисел';

  @override
  String get fenceRules =>
      '• Намалюйте одну замкнену петлю по пунктирних лініях.\n• Петля ніде не перетинає й не торкається сама себе.\n• Число показує, скільки з чотирьох сторін його клітинки проходить петля. Клітинки без числа можуть мати будь-яку кількість.\n\nТоркніться між двома точками, щоб провести лінію, ще раз — щоб позначити її хрестиком, і ще раз — щоб очистити. Проводьте від точки до точки, щоб малювати кілька ліній, або стирати їх, якщо почати на лінії.';

  @override
  String get pearlsName => 'Перли';

  @override
  String get pearlsTagline => 'Протягніть одну петлю крізь усі перлини';

  @override
  String get pearlsRules =>
      '• Намалюйте одну замкнену петлю через центри клітинок. Вона не перетинає й не торкається сама себе і не мусить проходити через кожну клітинку.\n• Петля проходить через кожну перлину.\n• На чорній перлині петля повертає, а в клітинках до і після неї йде прямо.\n• Через білу перлину петля йде прямо, а в клітинці до або після неї (чи в обох) повертає.\n\nПроводьте по клітинках, щоб малювати петлю, або вздовж неї, щоб стирати. Торкніться між двома клітинками, щоб перебрати: лінія → хрестик → порожньо.';

  @override
  String get railsName => 'Рейки';

  @override
  String get railsTagline => 'Прокладіть одну колію від входу до виходу';

  @override
  String get railsRules =>
      '• Прокладіть одну колію через центри клітинок, від входу на лівому краї до виходу на нижньому.\n• Колія не розгалужується, не перетинає себе й не замикається в петлю, і не мусить проходити через кожну клітинку.\n• Числа над полем і праворуч від нього показують, скільки клітинок кожного стовпця й рядка займає колія.\n• Відрізки, що вже є на полі, закріплені: колія проходить через них саме так, як показано.\n\nПроводьте по клітинках, щоб класти колію, або вздовж неї, щоб стирати. Торкніться центру клітинки, щоб перебрати: порожньо → позначка колії → крапка (ваша позначка «тут колії немає»), або торкніться між двома клітинками, щоб перебрати: колія → хрестик → порожньо.';

  @override
  String get blocksName => 'Блоки';

  @override
  String get blocksTagline => 'Числа від 1 до k у кожній області з k клітинок';

  @override
  String get blocksRules =>
      '• Заповніть кожну клітинку числом.\n• Область із k клітинок містить кожне число від 1 до k рівно один раз (в області з однієї клітинки стоїть 1).\n• Однакові числа ніколи не торкаються, навіть по діагоналі.\n• Задані числа змінювати не можна.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім числа. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get pairsName => 'Пари';

  @override
  String get pairsTagline => 'Дві зафарбовані клітинки поруч у кожній області';

  @override
  String get pairsRules =>
      '• Зафарбуйте рівно дві клітинки в кожній обведеній області.\n• Кожна зафарбована клітинка торкається стороною рівно однієї іншої зафарбованої, тож зафарбовані клітинки йдуть парами.\n• Пари ніколи не торкаються одна одної сторонами (кутами можна).\n\nТоркніться клітинки, щоб перебрати: порожньо → зафарбовано → крапка (ваша позначка «не зафарбовано»). Правий клік — у зворотному порядку. Проведіть пальцем по клітинках, щоб позначити їх усі одразу. Довге натискання ставить крапки в усіх клітинках, які вже не можна зафарбувати через готові пари.';

  @override
  String get plotsName => 'Ділянки';

  @override
  String get plotsTagline => 'Поділіть поле на ділянки завбільшки з їхні числа';

  @override
  String get plotsRules =>
      '• Заповніть кожну клітинку числом.\n• Однакові числа, що торкаються сторонами, утворюють ділянку, і в ділянці рівно стільки клітинок, скільки каже її число: 3 лежить у ділянці з трьох клітинок.\n• Дві ділянки однакового розміру ніколи не торкаються сторонами (інакше це була б одна ділянка).\n• У деяких ділянках немає жодного заданого числа.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб заповнити їх, або спершу торкніться клітинки, а потім числа. Між різними числами з\'являються лінії, тож видно, як складаються ділянки.';

  @override
  String get linksName => 'Зв\'язки';

  @override
  String get linksTagline => 'З\'єднайте пари й заповніть поле';

  @override
  String get linksRules =>
      '• З\'єднайте кожну пару однакових кружків шляхом через сусідні клітинки (не по діагоналі).\n• Шляхи не перетинаються, не розгалужуються й не займають спільних клітинок.\n• Разом шляхи заповнюють кожну клітинку поля.\n\nПроводьте від кружка, щоб намалювати його шлях; шлях поверх іншого перерізає той. Торкніться кружка, щоб стерти його шлях, або клітинки шляху, щоб обрізати шлях у ній.';

  @override
  String get arrowsName => 'Стрілки';

  @override
  String get arrowsTagline => 'Зафарбуйте те, що рахують стрілки, а решту обійдіть петлею';

  @override
  String get arrowsRules =>
      '• Зафарбуйте деякі клітинки. Зафарбовані клітинки ніколи не торкаються сторонами.\n• Намалюйте одну замкнену петлю через центри всіх інших клітинок. Вона не розгалужується й не перетинає себе.\n• Клітинки з підказками (число й стрілка) не зафарбовані й не на петлі. Число підказки рахує зафарбовані клітинки в напрямку її стрілки, аж до краю.\n\nПроводьте по клітинках, щоб малювати петлю, або вздовж неї, щоб стирати. Торкніться центру клітинки, щоб перебрати: порожньо → зафарбовано → крапка (ваша позначка «на петлі»), або торкніться між двома клітинками, щоб перебрати: лінія → хрестик → порожньо.';

  @override
  String get learnTitle => 'Як грати';

  @override
  String get learnIntro => 'Короткі інтерактивні уроки: кожен крок — маленьке поле, що показує одне правило чи прийом.';

  @override
  String learnSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кроку',
      many: '$count кроків',
      few: '$count кроки',
      one: '$count крок',
    );
    return '$_temp0';
  }

  @override
  String get learnDone => 'Вивчено';

  @override
  String tutorialOfferTitle(String name) {
    return 'Вперше граєте в «$name»?';
  }

  @override
  String get tutorialOfferBody =>
      'Пройти спершу короткий інтерактивний урок? Кілька маленьких полів покажуть усі правила.';

  @override
  String get tutorialOfferNo => 'Ні, дякую';

  @override
  String get tutorialOfferYes => 'Покажіть';

  @override
  String tutorialTitle(String name) {
    return 'Як грати в «$name»';
  }

  @override
  String tutorialStep(int step, int total) {
    return 'Крок $step з $total';
  }

  @override
  String get tutorialNice => 'Чудово!';

  @override
  String get tutorialNext => 'Далі';

  @override
  String get tutorialFinish => 'Готово';

  @override
  String get tutorialShowMe => 'Покажіть';

  @override
  String get tutorialLessonTrick => 'Прийом із цього уроку';

  @override
  String get tutorialHintMove => 'Ось добрий хід: подивіться на виділені клітинки.';

  @override
  String get tutorialPrevious => 'Попередній крок';

  @override
  String get tutorialReset => 'Почати крок заново';

  @override
  String get tutorialFinishedTitle => 'Ви все зрозуміли!';

  @override
  String tutorialFinishedBody(String name) {
    return 'Це все, що треба знати, щоб грати в «$name».';
  }

  @override
  String get tutorialPlay => 'Грати';

  @override
  String get tutorialAgain => 'Спочатку';

  @override
  String get tutorialClose => 'Закрити';

  @override
  String get tutorialStrategies => 'Вивчити стратегії';

  @override
  String strategiesTitle(String name) {
    return '$name: стратегії';
  }

  @override
  String strategiesFinishedBody(String name) {
    return 'Ви знаєте головні прийоми для гри $name.';
  }

  @override
  String get learnBasicsTab => 'Основи';

  @override
  String get learnStrategiesTab => 'Стратегії';

  @override
  String get learnStrategiesIntro =>
      'Для тих, хто вже знає правила: кожен урок показує прийом досвідчених гравців на полі, де без нього не обійтися.';

  @override
  String get tutMambo1 =>
      'Заповніть кожну клітинку сонцем або місяцем. Ніколи не ставте три однакові поспіль: після двох сонць поруч іде місяць. Торкніться виділеної клітинки, щоб перебрати: порожньо → сонце → місяць.';

  @override
  String get tutMambo2 =>
      'У кожному рядку й стовпці порівну сонць і місяців. У верхньому рядку вже є обидва сонця, тож решта клітинок — місяці. Правий стовпець так само.';

  @override
  String get tutMambo3 =>
      '«=» між двома клітинками означає, що в них однаковий символ. Поставте у виділені клітинки те саме, що в сусідів.';

  @override
  String get tutMambo4 => '«×» означає, що клітинки різні: одне сонце й один місяць.';

  @override
  String get tutMambo5 =>
      'Тепер ціле поле: застосуйте всі правила разом. Порада: кнопка палітри вгорі дає ставити один символ у багато клітинок, а довге натискання (чи правий клік) перебирає у зворотному порядку.';

  @override
  String get tutMamboS1 =>
      'Коли жодне правило не спрацьовує напряму, спитайте себе «а що, як?». Виділена пара з\'єднана знаком =, тож обидві клітинки однакові. Два сонця дали б верхньому рядку три сонця з чотирьох, тож обидві — місяці.';

  @override
  String get tutMamboS2 =>
      'Складніше поле, де цей прийом знадобиться часто: спробуйте символ у клітинці й пройдіть за правилами кілька кроків. Якщо щось ламається, правильний інший символ. Пара з × завжди містить по одному, тож у своєму рядку вона рахується як одне сонце й один місяць.';

  @override
  String get tutSudoku1 =>
      'У кожному рядку, стовпці й блоці (товсті рамки) кожне число від 1 до 4 трапляється один раз. У цьому рядку бракує одного числа: виберіть його в палітрі й торкніться порожньої клітинки.';

  @override
  String get tutSudoku2 =>
      'За рядком ці дві клітинки можуть бути 3 або 4. Вирішують стовпці: у кожному бракує лише одного числа.';

  @override
  String get tutSudoku3 =>
      'Блоки теж рахуються: у кожному блоці мають бути 1–4 по одному разу. Заповніть останній блок.';

  @override
  String get tutSudoku4 =>
      'Ще не певні? Робіть позначки. Увімкніть олівець біля палітри, виберіть виділену клітинку й позначте всі числа, які там ще можливі.';

  @override
  String get tutSudoku4How =>
      'Увімкніть олівець, виберіть виділену клітинку й торкніться 2 і 4: усі інші числа вже є в її рядку, стовпці чи квадраті.';

  @override
  String get tutSudoku5 =>
      'Тепер цілий пазл. Вибрана клітинка підсвічує свій рядок, стовпець і блок, а також таке саме число деінде. У налаштуваннях можна ввімкнути автоматичне прибирання позначок.';

  @override
  String get tutSudokuS1 =>
      'Дивіться на одне число, а не на одну клітинку. Виділеному блоку потрібна 1: одиниці в його стовпцях і в другому рядку виключають усі клітинки, крім однієї. Далі розв\'яжіть поле так само.';

  @override
  String get tutSudokuS2 =>
      'Ще два прийоми. Пари: дві клітинки лінії чи блоку, де можливі лише ті самі два числа, забирають їх собі. Вказівка: якщо місця для числа в блоці лежать на одній лінії, у решті цієї лінії його немає.';

  @override
  String get tutSudokuS3 =>
      'Приховані пари: коли два числа поміщаються лише в ті самі дві клітинки рядка, стовпця чи блоку, ці клітинки належать їм, тож усі інші нотатки в них можна прибрати. Так само працюють три числа в трьох клітинках.';

  @override
  String get tutSudokuS4 =>
      'Ікс-крило: у двох рядках число поміщається лише в ті самі два стовпці. Один рядок займе ліве місце, другий — праве, тож у решті обох стовпців його немає. З трьома рядками й стовпцями це «Рибка-меч».';

  @override
  String get tutSudokuS5 =>
      'Ігрек-крило: клітинка, де може бути x або y, бачить одну клітинку з x або z і одну з y або z. Хоч би що було в першій, в одній з інших буде z, тож z немає там, де їх бачать обидві.';

  @override
  String get tutSudokuS6 =>
      'Два зв\'язки: якщо число має в рядку лише два місця, в одному з них воно й буде. Візьміть два такі рядки, де по одному кінцю стоять в одному стовпці: ці два кінці не можуть обидва мати число, тож його має один з двох інших, і клітинки, що бачать обидва інші, його не мають. Рядок і стовпець, кінці яких в одному блоці, працюють так само.';

  @override
  String get tutSudokuS7 =>
      'W-крило: дві віддалені клітинки, де може бути лише x або y. Якщо x має лише два місця в якійсь лінії чи блоці і кожне бачить одну з клітинок, обидві клітинки не можуть бути x. Тож одна з них — y, і y немає там, де їх бачать обидві.';

  @override
  String get tutKings1 =>
      'Поставте рівно одну корону в кожен рядок, кожен стовпець і кожну кольорову область. Три вже стоять, а для останньої лишилося одне місце. Торкніться його двічі: спершу крапка, потім корона.';

  @override
  String get tutKings2 =>
      'Корони ніколи не торкаються, навіть кутами. Торкніться один раз, щоб поставити крапку (позначку «тут корони немає») на кожну клітинку навколо цієї корони.';

  @override
  String get tutKings2How =>
      'Торкніться кожної виділеної клітинки один раз: усі вони торкаються корони, тож кожна отримує крапку.';

  @override
  String get tutKings3 =>
      'Рядки корон і правило дотику лишають у виділеній області лише одну клітинку без крапки. Поставте туди корону.';

  @override
  String get tutKings3How =>
      'Кожна інша клітинка виділеної області торкається корони або стоїть з нею в одному рядку, тож корона області стає в єдину вільну клітинку. Торкайтеся її, доки не з\'явиться корона.';

  @override
  String get tutKings4 =>
      'Тепер ціле поле. Ставте крапки там, де корони бути не може, і шукайте рядки, стовпці чи області з єдиною вільною клітинкою.';

  @override
  String get tutKingsS1 =>
      'Шукайте область, що вміщується в одному рядку чи стовпці. Виділена область лежить цілком у нижньому рядку, тож корона цього рядка — в ній: поставте крапки в інших клітинках нижнього рядка й продовжуйте.';

  @override
  String get tutKingsS2 =>
      'Ще один прийом: якщо корона в клітинці виключила б усі клітинки іншої області (рядком, стовпцем чи дотиком), у цій клітинці корони бути не може. Поставте крапку. Так само з двома областями, втиснутими у два рядки.';

  @override
  String get tutHues1 =>
      'Розфарбуйте кожну порожню клітинку. Число рахує порожні клітинки навколо (і по діагоналі), які будуть його кольору. Синя 3 має рівно три порожні сусідні клітинки, тож усі вони сині. Виберіть колір у палітрі й торкайтеся клітинок.';

  @override
  String get tutHues2 =>
      'Числа зменшуються, коли ви фарбуєте: вони показують, скільки ще бракує. 0 означає, що жодна порожня сусідка не має його кольору, а клітинки з числами не рахуються. Почніть із синьої 3, а потім подивіться, чого ще бракує рожевій 2.';

  @override
  String get tutHues3 => 'Тепер справжнє поле. Почніть із чисел, яким потрібні всі порожні сусіди або жоден.';

  @override
  String get tutHuesS1 =>
      'Виключайте кольори. Кожна виділена клітинка торкається синього 0, тож не може бути синьою, і рожевого 0, тож не може бути рожевою. Лишається тільки жовтий.';

  @override
  String get tutHuesS2 =>
      'Складніше поле. Порівнюйте числа зі спільними порожніми сусідами: те, чого бракує одному, може вже вичерпати інше. Коли застрягли, спробуйте колір у клітинці й перевірте, чи не ламається якесь число.';

  @override
  String get tutMosaic1 =>
      'Пляма в лівому верхньому куті — ваша. Виберіть колір унизу: пляма набуде його й поглине всі сусідні клітинки цього кольору. Зробіть усе поле одного кольору.';

  @override
  String get tutMosaic2 =>
      'Стежте за лімітом ходів: вибирайте колір, що найбільше збільшить пляму. Дотик до клітинки на полі теж вибирає її колір.';

  @override
  String get tutMosaic3 => 'Тепер справжнє поле з кількома запасними ходами.';

  @override
  String get tutMosaicS1 =>
      'Плануйте наперед. Рано дістаньтеся до середини поля, бо тоді ваша пляма торкається більшої кількості кольорів, а коли можете, обирайте колір, що повністю зникає з поля.';

  @override
  String get tutBlend1 =>
      'Поле складається з плям — сусідніх клітинок одного кольору. Виберіть колір унизу й торкніться плями, щоб перефарбувати її. Вона зіллється із сусідніми плямами цього кольору. Перефарбуйте середню пляму.';

  @override
  String get tutBlend2 =>
      'Один хід може злити багато плям. Середня пляма межує з чотирма іншими: перефарбуйте її, щоб їх об\'єднати, а потім завершіть. У вас лише 2 ходи.';

  @override
  String get tutBlend3 => 'Тепер справжнє поле. Вибраний колір лишається, тож можна фарбувати кілька плям поспіль.';

  @override
  String get tutBlendS1 =>
      'Виберіть одну пляму посередині й перефарбовуйте саме її: кожен хід поглинає всі дотичні плями нового кольору. Обирайте колір, який мають більшість її сусідів.';

  @override
  String get tutPop1 =>
      'Торкніться групи з двох або більше сусідніх бульбашок одного кольору, щоб виділити її, і ще раз, щоб лопнути. Очистіть поле.';

  @override
  String get tutPop2 =>
      'Бульбашки згори падають у порожнечі, тож утворюються нові групи. Порядок важливий: спершу лопніть виділену групу.';

  @override
  String get tutPop3 =>
      'Коли стовпець спорожніє, стовпці ліворуч від нього зсуваються праворуч. Лопніть середину, щоб з\'єднати краї.';

  @override
  String get tutPop4 =>
      'Група з n бульбашок дає n × (n − 1) очок: 2 бульбашки — 2 очки, 5 — 20. Зберіть велику групу, щоб набрати 20 очок.';

  @override
  String get tutPop5 =>
      'Інші режими: у «Зсуві» кожен рядок теж зсувається праворуч, у «Безкінечному» зліва з\'являються нові стовпці, а «Мега» поєднує обидва. Цілі: очистити поле, набрати цільовий рахунок або вільна гра на рекорд. Гра закінчується, коли не лишається жодної групи з 2.';

  @override
  String get tutPopS1 =>
      'Очищення поля потребує плану. Перш ніж лопати, подумайте, що впаде в проміжок: лопайте групи, які зводять разом кульки одного кольору, і ніколи не лишайте кульку якогось кольору саму.';

  @override
  String get tutPopS2 =>
      'Гонитва за очками: група з n кульок дає n × (n − 1), тож одна група з 8 (56) краща за чотири групи з 2 (8). Спершу лопайте інші кольори, щоб зібрати один колір у велику групу.';

  @override
  String get tutMerge1 =>
      'Проведи пальцем (або натисни стрілку), щоб усі плитки з\'їхали до упору. Дві однакові плитки, що зіткнулися, зливаються в їхню суму. Збери 4.';

  @override
  String get tutMerge2 =>
      'За хід плитка зливається лише раз: 4, 4, 8 стають 8, 8, а не 16. Після кожного ходу з\'являється нова 2 (іноді 4). Збери 16.';

  @override
  String get tutMerge3 => 'Тримай найбільшу плитку в куті й нарощуй її крок за кроком. Збери 32.';

  @override
  String get tutMergeS1 =>
      'Будуйте ланцюжок: тримайте плитки по порядку вздовж одного рядка, найбільшу в куті, як 64, 32, 16, 8. Тоді одна нова 8 у кінці котиться аж до початку. Зберіть 128.';

  @override
  String get tutSnake1 =>
      'Змійка повзе сама: проведи пальцем (або натисни стрілку), щоб повернути її. Розвернутися назад вона не може. Доведи її до яблука.';

  @override
  String get tutSnake2 =>
      'Кожне яблуко подовжує змійку на одну клітинку. Не врізайся в стіну чи у власне тіло. З’їж 3 яблука.';

  @override
  String get tutSnake3 =>
      'Справжнє поле: з’їж 5 яблук. Торкнися поля, щоб поставити паузу, і проведи пальцем, щоб продовжити.';

  @override
  String get tutSnakeS1 =>
      'Довгій змійці потрібне місце. Перш ніж хапати яблуко, переконайся, що зможеш вибратися: клітинки, які звільняє хвіст, завжди вільні, тож повзти за хвостом безпечно. З’їж 3 яблука.';

  @override
  String get tutJunction1 =>
      'Потяги виїжджають з тунелю і їдуть самі. Торкнися стрілки, щоб перевести її: важіль показує, куди поїде наступний потяг. Відправ кожен потяг на станцію з його символом. Торкнися поля, щоб почати.';

  @override
  String get tutJunction2 =>
      'Потяг їде тією гілкою, на яку переведена стрілка, коли він її проїжджає, тож переводь кожну стрілку заздалегідь, а для наступного потяга, якщо треба, переведи назад. Торкнися поля подалі від стрілок, щоб поставити паузу.';

  @override
  String get tutJunction3 =>
      'Справжнє поле: доправ 6 потягів на їхні станції. Стеж за потягами з тунелю і переводь стрілки перед ними.';

  @override
  String get tutTurnabout1 =>
      'Проведи пальцем (або натисни стрілку), щоб перевести свого бігуна, круглу фішку, на одну клітинку. Веди палець далі, щоб іти далі. Стіни не пускають. Дійди до зірки.';

  @override
  String get tutTurnabout2 =>
      'Що кілька секунд увесь лабіринт повертається, а перед поворотом з\'являється кругова стрілка. Напрямки на екрані не змінюються: вгору — завжди вгору, тож шлях до зірки тепер може вести в інший бік. Дійди до зірки.';

  @override
  String get tutTurnabout3 =>
      'Перегони: суперник, ромб, біжить до зірки найкоротшим шляхом. Дістанься туди раніше за нього! Раунд починається з твого першого руху; торкнися поля, щоб поставити на паузу.';

  @override
  String get tutPipes1 =>
      'Торкніться плитки, щоб повернути її за годинниковою стрілкою (довге натискання чи правий клік — назад). З\'єднайте всі труби з джерелом — плиткою з кільцем. Вода показує, що вже з\'єднано.';

  @override
  String get tutPipes2 =>
      'Жоден кінець труби не лишається відкритим, тож труби не можуть дивитися за край поля. Плитки з крапкою в куті закріплені й уже на місці. Починайте з країв і кутів, де плитки мають найменше варіантів.';

  @override
  String get tutPipes3 => 'Тепер справжнє поле. Мережа не може мати петель.';

  @override
  String get tutPipesS1 =>
      'Рухайтеся від краю всередину. Пряма на краю мусить іти вздовж нього, у куті може бути лише коліно, звернене всередину, а трійник на краю повертається плоским боком до краю. Кожна встановлена плитка обмежує сусідів.';

  @override
  String get tutPipesS2 =>
      'Складне поле. Мережа не може мати петель: якщо поворот плитки замкнув би петлю, вона мусить дивитися в інший бік. А два тупики ніколи не дивляться один на одного, бо утворили б пару, відрізану від решти.';

  @override
  String get tutChannel1 =>
      'Торкніться плитки, щоб повернути її за годинниковою стрілкою (довге натискання чи правий клік — назад). Проведіть воду від джерела, плитки з кільцем, до стоку, плитки з квадратом.';

  @override
  String get tutChannel2 =>
      'Важить лише труба від джерела до стоку: інші плитки можуть дивитися куди завгодно, а кінці — лишатися відкритими. Вода виходить із плитки всіма іншими кінцями, тож трійник несе її далі, навіть якщо третій кінець веде в нікуди.';

  @override
  String get tutChannel3 =>
      'Перехрестя — це міст: вода йде через нього прямо й ніколи там не повертає, тож труба може пройти ним двічі: раз уздовж і раз упоперек.';

  @override
  String get tutChannel4 => 'Тепер справжнє поле. Багато плиток тут лише для того, щоб збити вас зі шляху.';

  @override
  String get tutChannelS1 =>
      'Рухайтеся з обох кінців. Стік теж закріплений, тож ведіть трубу й назад від нього: пряма мусить іти далі, коліно — повертати, а край поля відтинає шляхи. З\'єднайте два відрізки там, де вони можуть зустрітися.';

  @override
  String get tutChannelS2 =>
      'Складне поле, з мостами. Коли шлях упирається в тупик, край поля чи плитки, що не приймуть воду, поверніться до останньої плитки, де був вибір, і спробуйте інший шлях.';

  @override
  String get tutShikaku1 =>
      'Поділіть сітку на прямокутники. У кожному рівно одне число, що дорівнює його площі в клітинках. Проведіть від одного кута до протилежного, щоб намалювати прямокутник.';

  @override
  String get tutShikaku2 =>
      '1 — це прямокутник сам по собі: просто торкніться його. Торкніться намальованого прямокутника, щоб прибрати його. Тут 6 вміщується лише одним способом.';

  @override
  String get tutShikaku3 => 'Тепер справжнє поле. Великі числа біля країв зазвичай мають найменше варіантів.';

  @override
  String get tutShikakuS1 =>
      'Питайте, які числа можуть дістатися до клітинки. Лівий нижній кут задалеко, щоб 4 чи 6 накрили його прямокутником свого розміру, тож він належить 2.';

  @override
  String get tutShikakuS2 =>
      'Складне поле. Перелічіть кілька прямокутників, які може зайняти велике число: клітинки, які накривають усі вони, належать йому, а клітинка, до якої дістає лише одне число, належить саме йому.';

  @override
  String get tutTrail1 =>
      'Проведіть від 1 один шлях через кожну клітинку: вгору, вниз, ліворуч або праворуч. Він закінчується на останньому числі.';

  @override
  String get tutTrail2 =>
      'Шлях має проходити числа по порядку: 1 → 2 → 3 → 4. Проведіть назад шляхом, щоб скасувати кроки, або торкніться його клітинки, щоб обрізати там.';

  @override
  String get tutTrail3 =>
      'Тепер справжнє поле. У кутову клітинку можна увійти й вийти лише двома шляхами, тож шлях використовує обидва.';

  @override
  String get tutTrailS1 =>
      'Клітинки лише з двома вільними сусідами треба проходити наскрізь: шлях заходить з одного боку й виходить з іншого. Стежте за клітинками, які ваш шлях щойно затиснув.';

  @override
  String get tutTrailS2 =>
      'Складне поле. Ніколи не розрізайте вільні клітинки на дві частини: шлях не зможе повернутися по другу. А клітинка лише з одним вільним сусідом — глухий кут, дозволений тільки для останнього числа.';

  @override
  String get tutLabyrinth1 =>
      'Проведіть від старту в лівому верхньому куті до прапорця в правому нижньому. Стіни не пускають.';

  @override
  String get tutLabyrinth2 =>
      'Лабіринт більший. Глухий кут? Проведіть назад своїм шляхом або торкніться будь-якої його клітинки, щоб повернутися туди. Швидкий рух іде прямими коридорами.';

  @override
  String get tutLabyrinthS1 =>
      'Заблукали? Тримайтеся рукою за стіну: завжди обирайте крайній правий прохід. У такому лабіринті це завжди виводить, хоч і не найкоротшим шляхом.';

  @override
  String get tutLabyrinthS2 =>
      'Або йдіть від кінця: простежте шлях від прапорця до старту й шукайте, де зустрінуться два маршрути. Так глухі кути біля прапорця відпадають швидко.';

  @override
  String get tutAtoms1 =>
      'З\'єднайте атоми зв\'язками. Кожному атому потрібно стільки зв\'язків, скільки його число, а два атоми можуть мати один або два спільні. Проведіть від атома до сусіда, щоб додати зв\'язок (1 → 2 → нічого).';

  @override
  String get tutAtoms2 =>
      'Усі атоми мають утворити одну молекулу, а зв\'язки не перетинаються. Зв\'язок від лівої верхньої 1 униз лишив би дві окремі пари. Куди ж він іде?';

  @override
  String get tutAtoms3 => 'Тепер справжнє поле. Почніть з атомів, які можуть отримати зв\'язки лише одним способом.';

  @override
  String get tutAtomsS1 =>
      'Порівнюйте число атома з його сусідами. У 4 в куті лише два сусіди, а пара може мати щонайбільше два зв\'язки, тож обидва зв\'язки подвійні. Так само 3 з двома сусідами отримує щонайменше по одному зв\'язку до кожного.';

  @override
  String get tutAtomsS2 =>
      'Складне поле. Тримайте молекулу цілою: дві одиниці ніколи не з\'єднуються між собою, а дві двійки не мають подвійного зв\'язку, якщо вони не єдині атоми. Коли застрягли, спробуйте зв\'язок і подивіться, чи не відрізається частина поля.';

  @override
  String get tutLits1 =>
      'Зафарбуйте рівно 4 клітинки в кожній обведеній області, щоб вийшла фігура L, I, T або S. У верхній області рівно 4 клітинки, тож зафарбуйте всі. Торкніться клітинки, щоб зафарбувати її.';

  @override
  String get tutLits2 =>
      'Жоден блок 2×2 не може бути зафарбований повністю, а однакові фігури не торкаються через межу. Ліву область завершує лише одна клітинка. Яка?';

  @override
  String get tutLits3 =>
      'Тепер справжнє поле. Усі зафарбовані клітинки мають бути зв\'язними. Торкніться двічі, щоб поставити крапку — позначку, що клітинка лишається порожньою.';

  @override
  String get tutLitsS1 =>
      'Перелічіть фігури, які ще вміщує кожна область. Клітинки, які накриває кожна можлива фігура, зафарбовані, а ті, яких не накриває жодна, лишаються порожніми. Найменше варіантів у малих областях і тих, що стиснуті правилом 2×2.';

  @override
  String get tutLitsS2 =>
      'Складніше поле. Коли застрягли, спробуйте одну фігуру в області: якщо вона утворює блок 2×2, розрізає зафарбовану частину надвоє або ставить дві однакові фігури поруч, вона неправильна.';

  @override
  String get tutCamp1 =>
      'Поставте намет поруч із кожним деревом: вгорі, внизу, ліворуч або праворуч, не по діагоналі. Числа ззовні показують, скільки наметів у рядку й стовпці. Торкніться клітинки двічі: трава, потім намет.';

  @override
  String get tutCamp2 =>
      'Намети ніколи не торкаються, навіть по діагоналі. Один намет уже стоїть. Куди можна поставити намет для другого дерева?';

  @override
  String get tutCamp3 =>
      'Тепер справжнє поле. 0 означає, що весь рядок чи стовпець — трава, і в кожного дерева свій намет.';

  @override
  String get tutCampS1 =>
      'Рахуйте проміжки. Верхньому рядку потрібні 2 намети, і поставити їх можна лише в три виділені клітинки. Два намети в трьох клітинках, що не можуть торкатися, стоять по краях.';

  @override
  String get tutCampS2 =>
      'Складне поле, і деякі числа приховані. Коли застрягли, спробуйте поставити намет: якщо якомусь дереву не лишається місця для свого намету, там трава.';

  @override
  String get tutIslands1 =>
      'Зафарбуйте море так, щоб незафарбовані клітинки утворили острови. Кожне число — це острів рівно з такої кількості клітинок. Тут 1 — острів сам по собі: торкніться решти клітинок, щоб зробити їх морем.';

  @override
  String get tutIslands2 =>
      'Острови ніколи не торкаються. Клітинка між двома числами має бути морем, інакше вона з\'єднала б їх в один острів.';

  @override
  String get tutIslands2How =>
      'Виділена клітинка торкається двох чисел. Як суходіл вона з\'єднала б їхні острови в один, тож це море: позначте її як море.';

  @override
  String get tutIslands3 =>
      'Море має бути з\'єднаним і без басейнів 2×2. Виростіть 3 так, щоб не порушити жодне з цього. Торкніться двічі, щоб поставити крапку — позначку суходолу.';

  @override
  String get tutIslands4 => 'Тепер справжнє поле. На кожному острові рівно одне число.';

  @override
  String get tutIslandsS1 =>
      'Шукайте клітинки, до яких не дотягнеться жоден острів. 3 росте щонайбільше на два кроки від свого числа, 2 — на один, а 1 — ні на який. Виділені клітинки недосяжні для всіх островів, тож це море.';

  @override
  String get tutIslandsS2 =>
      'Складне поле. Пам\'ятайте про море: воно має лишатися з\'єднаним, тож морська клітинка з одним виходом продовжується туди, і воно не може утворити ставок 2×2. Коли застрягли, спробуйте клітинку як суходіл і подивіться, чи щось не ламається.';

  @override
  String get tutLamps1 =>
      'Ставте лампи в порожні клітинки: торкніться двічі (крапка, потім лампа). Темні клітинки — це стіни. Лампа освітлює свій рядок і стовпець до стін. Освітіть усі порожні клітинки.';

  @override
  String get tutLamps2 =>
      'Число на стіні показує, скільки ламп її торкається (вгорі, внизу, ліворуч або праворуч). Цій 3 потрібна лампа з кожного вільного боку.';

  @override
  String get tutLamps3 =>
      'Лампи ніколи не світять одна на одну, а 0 означає, що поруч немає жодної лампи. Куди йде друга лампа?';

  @override
  String get tutLamps4 => 'Тепер справжнє поле. Крапками позначайте клітинки, де лампи бути не може.';

  @override
  String get tutLampsS1 =>
      'Деякі клітинки можна освітити лише одним способом. Лівий верхній кут освітлюється тільки з нього самого або з двох сусідів, а 0 виключає сусідів: лампа стоїть у куті. Потім подивіться на 1.';

  @override
  String get tutLampsS2 =>
      'Складне поле. Коли застрягли, спробуйте лампу в клітинці й простежте, до чого це веде: якщо якусь клітинку вже не освітити або число не виконати, у цій клітинці крапка.';

  @override
  String get tutFence1 =>
      'Намалюйте одну замкнену петлю по пунктирних лініях. Число показує, скільки сторін його клітинки проходить петля. Торкніться між двома точками, щоб провести лінію, або проведіть від точки до точки.';

  @override
  String get tutFence2 =>
      'Навколо 0 ліній немає. Торкніться лінії ще раз, щоб перетворити її на хрестик — позначку, що лінії там немає. Клітинки без числа можуть мати будь-яку кількість.';

  @override
  String get tutFence3 =>
      'Петля не розгалужується й не перетинає себе: у кожній точці або жодної лінії, або дві. Числа біля краю поля — добрий початок.';

  @override
  String get tutFence4 => 'Тепер справжнє поле. Почніть із 0 і 3.';

  @override
  String get tutFenceS1 =>
      'Вивчіть кілька шаблонів. Між двома трійками поруч завжди є лінія, і ще по лінії на їхніх дальніх сторонах: інакше одній з них забракне. 0 зверху теж допомагає.';

  @override
  String get tutFenceS2 =>
      'Кути дають багато. 1 у куті ніколи не використовує двох зовнішніх сторін: петля мусила б там повернути й зайняти обидві. 3 у куті завжди використовує обидві.';

  @override
  String get tutFenceS3 =>
      'Складне поле. Коли застрягли, спробуйте лінію на одному ребрі й простежте її: якщо вона веде в глухий кут, до числа, яке не виконати, або до малої петлі, що лишає інші поза нею, на цьому ребрі хрестик.';

  @override
  String get tutPearls1 =>
      'Проводьте по клітинках, щоб намалювати одну замкнену петлю. На чорній перлині петля повертає, а потім іде прямо через наступну клітинку з обох боків.';

  @override
  String get tutPearls2 =>
      'Через білу перлину петля йде прямо, а повертає в клітинці одразу перед нею чи після неї (або в обох).';

  @override
  String get tutPearls3 =>
      'Тепер справжнє поле. Петля не мусить проходити через кожну клітинку й ніколи не перетинає й не торкається себе.';

  @override
  String get tutPearlsS1 =>
      'Чорна перлина не може повернути до надто близького краю: петлі потрібні дві прямі клітинки з кожного боку. Обидві чорні перлини тут надто близько до двох країв, тож їхні напрямки визначені.';

  @override
  String get tutPearlsS2 =>
      'Складне поле. Три білі перлини поспіль не можуть лежати на одній прямій ділянці (середній потрібен поворот поруч), тож петля перетинає їх упоперек. Коли застрягли, спробуйте лінію й подивіться, чи не ламається якась перлина.';

  @override
  String get tutRails1 =>
      'Проводьте по клітинках, щоб прокласти одну колію від входу ліворуч до виходу внизу. Числа згори й праворуч рахують клітинки колії в кожному стовпці й рядку.';

  @override
  String get tutRails2 =>
      'Відрізки, що вже є на полі, закріплені: колія проходить через них саме так, як показано. 0 означає, що в цьому рядку чи стовпці колії немає зовсім.';

  @override
  String get tutRails3 =>
      'Тепер справжнє поле. Колія не розгалужується й не перетинає себе і не мусить проходити через кожну клітинку.';

  @override
  String get tutRailsS1 =>
      'Почніть із ліній, де число не лишає вибору. Другому рядку потрібно 4 клітинки колії, і в ньому їх лише 4; правому стовпцю так само. Потім з\'єднайте кінці.';

  @override
  String get tutRailsS2 =>
      'Складне поле. Вичерпане число блокує решту своєї лінії, а клітинці колії завжди потрібні рівно два сусіди з колією. Коли застрягли, спробуйте шматок колії й перевірте, чи числа ще сходяться.';

  @override
  String get tutBlocks1 =>
      'Кожна область із k клітинок містить числа від 1 до k по одному разу. Кожна виділена клітинка — остання порожня у своїй області: виберіть число, якого бракує, у палітрі й торкніться клітинки.';

  @override
  String get tutBlocks2 =>
      'Однакові числа ніколи не торкаються, навіть кутами. Області вгорі ліворуч потрібні 1 і 2, а одна з її клітинок уже торкається двійки. Так само заповніть нижній рядок.';

  @override
  String get tutBlocks3 =>
      'Тепер справжнє поле. Почніть із малих областей і клітинок, чиї сусіди виключають більшість чисел. Позначки олівцем допомагають.';

  @override
  String get tutBlocksS1 =>
      'Вказівка: позначте, де кожна область ще може поставити число. Якщо всі ці клітинки торкаються однієї клітинки поза областю, у ній цього числа бути не може, бо вона б його торкалася. Нотатки олівцем допоможуть це побачити.';

  @override
  String get tutBlocksS2 =>
      'Складне поле. Коли більше нічого не працює, виберіть клітинку лише з двома можливими числами й спробуйте одне: якщо незабаром якійсь області ніде поставити число, правильне інше.';

  @override
  String get tutPairs1 =>
      'Зафарбуйте рівно дві клітинки в кожній області так, щоб кожна зафарбована торкалася рівно однієї іншої: зафарбовані клітинки йдуть парами. У виділеній області лише дві клітинки, тож зафарбуйте обидві.';

  @override
  String get tutPairs2 =>
      'Пари ніколи не торкаються одна одної сторонами. Верхня пара готова, тож виділені клітинки поруч із нею не зафарбовуються: поставте там крапки (торкніться двічі), а потім розв\'яжіть поле до кінця.';

  @override
  String get tutPairs3 =>
      'Тепер справжнє поле. Малі області й клітинки, затиснуті крапками, — гарні місця для початку.';

  @override
  String get tutPairsS1 =>
      'Переберіть усі способи завершити невелику область: клітинка, зафарбована в кожному з них, зафарбована, а та, що не зафарбована в жодному, отримує крапку. Наприклад, у куточку з трьох клітинок завжди зафарбований кут.';

  @override
  String get tutPairsS2 =>
      'Складне поле. Коли застрягли, зафарбуйте клітинку й ідіть за правилами: якщо якась область уже не може отримати свої дві клітинки або дві пари торкнулися б, ця клітинка не зафарбовується.';

  @override
  String get tutPlots1 =>
      'Заповніть кожну клітинку числом. Однакові числа, що торкаються сторонами, утворюють ділянку рівно з такої кількості клітинок. Виділеній трійці потрібні ще дві клітинки для ділянки.';

  @override
  String get tutPlots2 =>
      'Дві ділянки однакового розміру не можуть торкатися: вони злилися б в одну завелику ділянку. Виділена клітинка торкається двох ділянок по 2, тож двійкою вона бути не може.';

  @override
  String get tutPlots3 =>
      'Тепер справжнє поле. У деяких ділянках немає жодного числа: визначте їхній розмір за вільним місцем.';

  @override
  String get tutPlotsS1 =>
      'Шукайте кишені. Дві виділені клітинки оточені завершеними ділянками, тож можуть об\'єднатися лише одна з одною. Дві одиниці не можуть торкатися, тож разом вони — ділянка з 2.';

  @override
  String get tutPlotsS2 =>
      'Складне поле. Коли нічого не певно, виберіть клітинку лише з двома-трьома можливими числами й перевірте кожне: число, через яке якась ділянка не може набрати свій розмір, не підходить.';

  @override
  String get tutLinks1 =>
      'Проведіть від кружка до його пари, щоб з\'єднати їх. Шляхи йдуть через сусідні клітинки, ніколи не по діагоналі.';

  @override
  String get tutLinks2 =>
      'Шляхи не перетинаються, а разом заповнюють кожну клітинку, тож деяким доводиться йти в обхід.';

  @override
  String get tutLinks3 => 'Тепер справжнє поле. У кутах і на краях найменше варіантів, тож почніть звідти.';

  @override
  String get tutLinksS1 =>
      'Спершу заповнюйте тісні місця. У порожнього кута лише два сусіди, тож шлях через нього використовує обидва. Так само з будь-якою клітинкою, якій лишилося два вільні сусіди.';

  @override
  String get tutLinksS2 =>
      'Складне поле. У головоломці з однією відповіддю шлях ніколи не згортається поруч сам із собою (він міг би зрізати), тож жоден квадрат 2×2 не належить одному шляху. І не лишайте порожньої клітинки, до якої вже не дістанеться жоден шлях.';

  @override
  String get tutArrows1 =>
      'Намалюйте одну петлю через центри всіх порожніх клітинок: проводьте від клітинки до клітинки. Клітинка з підказкою посередині ніколи не на петлі. Її 0 каже, що над нею нічого не зафарбовано, тож тут зафарбовувати нічого.';

  @override
  String get tutArrows2 =>
      'Тепер дві клітинки треба зафарбувати. Кожна підказка рахує зафарбовані клітинки в напрямку своєї стрілки: знайдіть їх і торкніться їхніх центрів, щоб зафарбувати. Зафарбовані клітинки не торкаються сторонами. Потім намалюйте петлю через усі інші клітинки.';

  @override
  String get tutArrows3 =>
      'Тепер справжнє поле. Клітинки поруч із зафарбованою завжди на петлі, а клітинці петлі потрібні два виходи.';

  @override
  String get tutArrowsS1 =>
      'Шукайте тісні підказки. У 2 в середньому рядку праворуч лише три клітинки, а дві зафарбовані не можуть торкатися, тож займають першу й останню. З 2 у верхньому рядку ще простіше: у неї лише дві вільні клітинки.';

  @override
  String get tutArrowsS2 =>
      'Складне поле. Кожна клітинка, що не зафарбована й не підказка, лежить на петлі, тож у клітинки лише з двома вільними сусідами шлях визначений. Коли застрягли, спробуйте зафарбувати клітинку й подивіться, чи не лишилося клітинці петлі менше двох виходів.';

  @override
  String get tutMines1 =>
      'Число рахує міни у 8 клітинках навколо. Кожна 1 тут торкається лише однієї закритої клітинки, тож там міна. Поставте прапорець: довге натискання чи правий клік, або ввімкніть «Прапорець» внизу й торкніться.';

  @override
  String get tutMines1How =>
      'Виділена клітинка — єдина закрита поруч з одиницями, тож міна саме там. Натисніть і втримайте її або клацніть правою кнопкою, щоб поставити прапорець.';

  @override
  String get tutMines2 =>
      'Міну цієї 1 уже позначено, тож усі інші клітинки навколо безпечні. Розкопайте їх або торкніться самої 1, щоб розкопати всі одразу.';

  @override
  String get tutMines3 => 'Клітинка без мін навколо сама відкриває своїх сусідів. Копайте виділений кут.';

  @override
  String get tutMines4 =>
      'Тепер справжнє поле. Вгадувати ніколи не доведеться. Якщо випадково копнете міну, вона просто отримає прапорець, і гра триває.';

  @override
  String get tutMinesS1 =>
      'Порівнюйте сусідні числа. 2 бачить три закриті клітинки, а 1 ліворуч — лише перші дві, тож третя — міна. Те саме працює справа. Тоді середня клітинка безпечна.';

  @override
  String get tutMinesS2 =>
      'Складне поле. Далі порівнюйте числа зі спільними закритими клітинками. Під кінець рахуйте, що лишилося: лічильник мін може розв\'язати останні закриті клітинки.';

  @override
  String get explain => 'Пояснити';

  @override
  String get explainTooltip => 'Пояснити наступний крок';

  @override
  String get explainClose => 'Закрити';

  @override
  String get explainApply => 'Зробити';

  @override
  String get explainWhy => 'Чому?';

  @override
  String get explainNone => 'Пояснювати більше нічого.';

  @override
  String exWrong(Object cell) {
    return '$cell не збігається з розв\'язком. Спершу очистьте цю клітинку.';
  }

  @override
  String exFallback(Object cell) {
    return 'Логічного кроку тут не знайдено, тож $cell заповнено з розв\'язку.';
  }

  @override
  String exSuppose(Object cell, Object value) {
    return 'Припустімо, що в $cell стоїть $value.';
  }

  @override
  String exRefutedBinary(Object cell, Object value, Object other) {
    return 'У $cell має бути $value: $other там веде до суперечності.';
  }

  @override
  String exRefuted(Object cell, Object value) {
    return 'У $cell не може бути $value: це веде до суперечності.';
  }

  @override
  String exMamboPair(Object cell, Object value, Object a, Object b, Object other) {
    return 'У $cell має бути $value: інакше $a, $b і $cell були б трьома $other поспіль.';
  }

  @override
  String exMamboGap(Object cell, Object value, Object a, Object b, Object other) {
    return 'У $cell має бути $value: вона між $a і $b, а там обидві $other.';
  }

  @override
  String exMamboHalfRow(Object cell, Object value, Object row, Object count, Object other) {
    return 'У $cell має бути $value: у рядку $row уже є всі $count $other.';
  }

  @override
  String exMamboHalfCol(Object cell, Object value, Object col, Object count, Object other) {
    return 'У $cell має бути $value: у стовпці $col уже є всі $count $other.';
  }

  @override
  String exMamboSame(Object cell, Object value, Object a) {
    return 'У $cell має бути $value: знак = пов\'язує її з $a, де $value.';
  }

  @override
  String exMamboDiff(Object cell, Object value, Object a, Object other) {
    return 'У $cell має бути $value: знак × пов\'язує її з $a, де $other.';
  }

  @override
  String exMamboFailThree(Object a, Object b, Object c, Object value) {
    return 'Але тоді $a, $b і $c — три $value поспіль.';
  }

  @override
  String exMamboFailHalfRow(Object row, Object count, Object value) {
    return 'Але тоді в рядку $row більше ніж $count $value.';
  }

  @override
  String exMamboFailHalfCol(Object col, Object count, Object value) {
    return 'Але тоді в стовпці $col більше ніж $count $value.';
  }

  @override
  String exMamboFailSame(Object a, Object b) {
    return 'Але тоді $a і $b різні, хоча між ними знак =.';
  }

  @override
  String exMamboFailDiff(Object a, Object b) {
    return 'Але тоді $a і $b однакові, хоча між ними знак ×.';
  }

  @override
  String exSudokuNaked(Object cell, Object value) {
    return 'У $cell має бути $value: усі інші цифри вже є в її рядку, стовпці чи блоці.';
  }

  @override
  String exSudokuHiddenRow(Object cell, Object value, Object row) {
    return 'У $cell має бути $value: це єдине місце для $value у рядку $row.';
  }

  @override
  String exSudokuHiddenCol(Object cell, Object value, Object col) {
    return 'У $cell має бути $value: це єдине місце для $value у стовпці $col.';
  }

  @override
  String exSudokuHiddenBox(Object cell, Object value, Object box) {
    return 'У $cell має бути $value: це єдине місце для $value у блоці $box.';
  }

  @override
  String exSudokuPointingRow(Object box, Object value, Object row) {
    return 'У блоці $box цифра $value може бути лише в рядку $row, тож в решті рядка $row її бути не може.';
  }

  @override
  String exSudokuPointingCol(Object box, Object value, Object col) {
    return 'У блоці $box цифра $value може бути лише в стовпці $col, тож в решті стовпця $col її бути не може.';
  }

  @override
  String exSudokuClaimingRow(Object row, Object value, Object box) {
    return 'У рядку $row цифра $value може бути лише в блоці $box, тож в решті цього блоку її бути не може.';
  }

  @override
  String exSudokuClaimingCol(Object col, Object value, Object box) {
    return 'У стовпці $col цифра $value може бути лише в блоці $box, тож в решті цього блоку її бути не може.';
  }

  @override
  String exSudokuPair(Object a, Object b, Object v1, Object v2, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядка $unit',
        'col': 'стовпця $unit',
        'other': 'блоку $unit',
      },
    );
    return 'У $a і $b можуть бути лише $v1 і $v2, тож в решті $_temp0 цих цифр бути не може.';
  }

  @override
  String exSudokuTriple(Object cells, Object v1, Object v2, Object v3, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядка $unit',
        'col': 'стовпця $unit',
        'other': 'блоку $unit',
      },
    );
    return 'У $cells разом можуть бути лише $v1, $v2 і $v3, тож в решті $_temp0 цих цифр бути не може.';
  }

  @override
  String exSudokuHiddenPair(Object a, Object b, Object v1, Object v2, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $unit',
        'col': 'стовпці $unit',
        'other': 'блоці $unit',
      },
    );
    return 'У $_temp0 цифри $v1 і $v2 можуть бути лише в $a і $b, тож інших цифр у цих клітинках бути не може.';
  }

  @override
  String exSudokuHiddenTriple(Object cells, Object v1, Object v2, Object v3, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $unit',
        'col': 'стовпці $unit',
        'other': 'блоці $unit',
      },
    );
    return 'У $_temp0 цифри $v1, $v2 і $v3 можуть бути лише в $cells, тож інших цифр у цих клітинках бути не може.';
  }

  @override
  String exSudokuXWing(Object value, String kind, Object b1, Object b2, Object c1, Object c2) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row':
            'У рядках $b1 і $b2 цифра $value може бути лише в стовпцях $c1 і $c2. Кожен із цих стовпців отримає її з одного з рядків, тож в решті стовпців $c1 і $c2 її бути не може.',
        'other':
            'У стовпцях $b1 і $b2 цифра $value може бути лише в рядках $c1 і $c2. Кожен із цих рядків отримає її з одного зі стовпців, тож в решті рядків $c1 і $c2 її бути не може.',
      },
    );
    return '$_temp0';
  }

  @override
  String exSudokuSwordfish(
    Object value,
    String kind,
    Object b1,
    Object b2,
    Object b3,
    Object c1,
    Object c2,
    Object c3,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row':
            'У рядках $b1, $b2 і $b3 цифра $value може бути лише в стовпцях $c1, $c2 і $c3. Ці три рядки заповнять усі три стовпці, тож у решті цих стовпців її бути не може.',
        'other':
            'У стовпцях $b1, $b2 і $b3 цифра $value може бути лише в рядках $c1, $c2 і $c3. Ці три стовпці заповнять усі три рядки, тож у решті цих рядків її бути не може.',
      },
    );
    return '$_temp0';
  }

  @override
  String exSudokuXyWing(Object pivot, Object x, Object y, Object a, Object b, Object z) {
    return 'У $pivot буде $x або $y. Якщо $x, то в $a буде $z; якщо $y, то в $b буде $z. Так чи так одна з них — $z, тож клітинка, яка бачить обидві, не може бути $z.';
  }

  @override
  String exSudokuXyzWing(Object pivot, Object x, Object y, Object a, Object b, Object z) {
    return 'У $pivot буде $x, $y або $z, у $a — $x або $z, у $b — $y або $z. Одна з трьох неодмінно $z, тож клітинка, яка бачить усі три, не може бути $z.';
  }

  @override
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
  ) {
    String _temp0 = intl.Intl.selectLogic(
      kind1,
      {
        'row': 'рядку $unit1',
        'col': 'стовпці $unit1',
        'other': 'блоці $unit1',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      kind2,
      {
        'row': 'рядку $unit2',
        'col': 'стовпці $unit2',
        'other': 'блоці $unit2',
      },
    );
    return 'У $_temp0 цифра $value може бути лише в $a1 або $a2; у $_temp1 — лише в $b1 або $b2. У $a1 і $b1 водночас її бути не може, тож вона в $a2 або $b2, і клітинка, яка бачить обидві, не може бути $value.';
  }

  @override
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
  ) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $unit',
        'col': 'стовпці $unit',
        'other': 'блоці $unit',
      },
    );
    return 'У блоці $box цифра $value може бути лише в рядку $row або стовпці $col. У $_temp0 вона може бути лише в $a або $b. Якби $cell була $value, то $b не могла б, тож $a була б $value, і в блоці $box для неї не лишилося б місця.';
  }

  @override
  String exSudokuFinnedXWing(
    Object value,
    String kind,
    Object b1,
    Object b2,
    Object c1,
    Object c2,
    Object fins,
    Object box,
  ) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row':
            'У рядках $b1 і $b2 цифра $value може бути лише в стовпцях $c1 і $c2, крім $fins. Якщо її немає в жодній із них, рядки утворюють Ікс-крило; так чи так клітинки блоку $box у стовпцях $c1 і $c2 не можуть бути $value.',
        'other':
            'У стовпцях $b1 і $b2 цифра $value може бути лише в рядках $c1 і $c2, крім $fins. Якщо її немає в жодній із них, стовпці утворюють Ікс-крило; так чи так клітинки блоку $box у рядках $c1 і $c2 не можуть бути $value.',
      },
    );
    return '$_temp0';
  }

  @override
  String exSudokuWWing(Object p, Object q, Object x, Object y, String kind, Object unit, Object a, Object b) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $unit',
        'col': 'стовпці $unit',
        'other': 'блоці $unit',
      },
    );
    return 'У $p і $q може бути лише $x або $y. У $_temp0 цифра $x може бути лише в $a або $b, а вони бачать $p і $q. Тож $p і $q не можуть обидві бути $x: одна з них — $y, і клітинка, яка бачить обидві, не може бути $y.';
  }

  @override
  String exSudokuFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодної цифри.';
  }

  @override
  String exSudokuFailNoPlaceRow(Object value, Object row) {
    return 'Але тоді для $value не лишається місця в рядку $row.';
  }

  @override
  String exSudokuFailNoPlaceCol(Object value, Object col) {
    return 'Але тоді для $value не лишається місця в стовпці $col.';
  }

  @override
  String exSudokuFailNoPlaceBox(Object value, Object box) {
    return 'Але тоді для $value не лишається місця в блоці $box.';
  }

  @override
  String exSudokuFailClash(Object a, Object b, Object value) {
    return 'Але тоді і в $a, і в $b стоїть $value.';
  }

  @override
  String exKingsSuppose(Object cell) {
    return 'Припустімо, що в $cell корона.';
  }

  @override
  String exKingsRefuted(Object cell) {
    return 'У $cell крапка: корона там веде до суперечності.';
  }

  @override
  String exKingsSingleRow(Object cell, Object row) {
    return 'У $cell корона: це остання вільна клітинка в рядку $row.';
  }

  @override
  String exKingsSingleCol(Object cell, Object col) {
    return 'У $cell корона: це остання вільна клітинка в стовпці $col.';
  }

  @override
  String exKingsSingleRegion(Object cell) {
    return 'У $cell корона: це остання вільна клітинка її області.';
  }

  @override
  String exKingsRuledOut(Object cell, Object a) {
    return 'У $cell крапка: вона торкається корони в $a або має з нею спільний рядок, стовпець чи область.';
  }

  @override
  String exKingsConfineRow(Object cell, Object row, Object region) {
    return 'У $cell крапка: корона рядка $row мусить бути в області з $region, тож іншої корони в цій області немає.';
  }

  @override
  String exKingsConfineCol(Object cell, Object col, Object region) {
    return 'У $cell крапка: корона стовпця $col мусить бути в області з $region, тож іншої корони в цій області немає.';
  }

  @override
  String exKingsConfineRegionRow(Object cell, Object region, Object row) {
    return 'У $cell крапка: корона області з $region мусить бути в рядку $row, тож іншої корони в рядку $row немає.';
  }

  @override
  String exKingsConfineRegionCol(Object cell, Object region, Object col) {
    return 'У $cell крапка: корона області з $region мусить бути в стовпці $col, тож іншої корони в стовпці $col немає.';
  }

  @override
  String exKingsAttackRow(Object cell, Object row) {
    return 'У $cell крапка: корона там не лишила б жодної вільної клітинки в рядку $row.';
  }

  @override
  String exKingsAttackCol(Object cell, Object col) {
    return 'У $cell крапка: корона там не лишила б жодної вільної клітинки в стовпці $col.';
  }

  @override
  String exKingsAttackRegion(Object cell, Object region) {
    return 'У $cell крапка: корона там не лишила б жодної вільної клітинки в області з $region.';
  }

  @override
  String exKingsFailRow(Object row) {
    return 'Але тоді в рядку $row не лишається місця для корони.';
  }

  @override
  String exKingsFailCol(Object col) {
    return 'Але тоді в стовпці $col не лишається місця для корони.';
  }

  @override
  String exKingsFailRegion(Object region) {
    return 'Але тоді в області з $region не лишається місця для корони.';
  }

  @override
  String exKingsFailClash(Object a, Object b) {
    return 'Але тоді корони в $a і $b конфліктують.';
  }

  @override
  String exHuesFull(Object cell, Object value, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'є всі $count сусіда кольору $value',
      many: 'є всі $count сусідів кольору $value',
      few: 'є всі $count сусіди кольору $value',
      one: 'є її один сусід кольору $value',
    );
    return '$cell не може бути $value: у $clue вже $_temp0.';
  }

  @override
  String exHuesNeed(Object cell, Object value, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сусідів кольору $value',
      one: 'одного сусіда кольору $value',
    );
    return '$cell має бути $value: $clue потребує $_temp0, і саме стільки клітинок ще можуть ним бути.';
  }

  @override
  String exHuesSingle(Object cell, Object value) {
    return '$cell має бути $value: усі інші кольори тут виключено.';
  }

  @override
  String exHuesFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодного кольору.';
  }

  @override
  String exHuesFailMany(Object clue, Object value) {
    return 'Але тоді в $clue забагато сусідів кольору $value.';
  }

  @override
  String exHuesFailFew(Object clue, Object value) {
    return 'Але тоді $clue не набере досить сусідів кольору $value.';
  }

  @override
  String exBlocksNaked(Object cell, Object value) {
    return 'У $cell має бути $value: усі інші числа вже є в її області або в клітинках, яких вона торкається.';
  }

  @override
  String exBlocksHidden(Object cell, Object value) {
    return 'У $cell має бути $value: це єдине місце для $value в її області.';
  }

  @override
  String exBlocksPointing(Object cell, Object value, Object region) {
    return 'У $cell не може бути $value: вона торкається всіх клітинок, де область з $region ще може мати $value.';
  }

  @override
  String exBlocksPair(Object a, Object b, Object v1, Object v2) {
    return '$a і $b ділять між собою $v1 і $v2, тож інші клітинки їхньої області їх не мають.';
  }

  @override
  String exBlocksFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодного числа.';
  }

  @override
  String exBlocksFailNoPlace(Object region, Object value) {
    return 'Але тоді в області з $region не лишається місця для $value.';
  }

  @override
  String exBlocksAlone(Object cell) {
    return 'У $cell має бути 1: її область — лише ця одна клітинка.';
  }

  @override
  String exPlotsClosed(Object cell, Object value, Object group) {
    return 'У $cell не може бути $value: ділянка $value з $group уже завершена.';
  }

  @override
  String exPlotsExit(Object cell, Object value, Object group) {
    return 'У $cell має бути $value: ділянці $value з $group ще бракує клітинок, і це її єдиний вихід.';
  }

  @override
  String exPlotsMerge(Object cell, Object value) {
    return 'У $cell не може бути $value: вона з\'єднала б ділянки $value в одну, завелику.';
  }

  @override
  String exPlotsRoom(Object cell, Object value) {
    return 'У $cell не може бути $value: довкола немає місця для ділянки з $value клітинок.';
  }

  @override
  String exPlotsOnly(Object cell, Object value) {
    return 'У $cell має бути $value: усі інші числа тут виключено.';
  }

  @override
  String exPlotsFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодного числа.';
  }

  @override
  String exPlotsFailBig(Object value, Object group) {
    return 'Але тоді в ділянці $value з $group забагато клітинок.';
  }

  @override
  String exPlotsFailShut(Object value, Object group) {
    return 'Але тоді ділянка $value з $group замкнена, ще не завершившись.';
  }

  @override
  String exPlotsFailRoom(Object value, Object group) {
    return 'Але тоді ділянці $value з $group нікуди рости.';
  }

  @override
  String exPairsSupposeShade(Object cell) {
    return 'Припустімо, що $cell зафарбована.';
  }

  @override
  String exPairsSupposeDot(Object cell) {
    return 'Припустімо, що $cell не зафарбована.';
  }

  @override
  String exPairsRefutedShade(Object cell) {
    return '$cell зафарбована: якщо її не зафарбувати, виникає суперечність.';
  }

  @override
  String exPairsRefutedDot(Object cell) {
    return 'У $cell крапка: зафарбувати її означає дійти суперечності.';
  }

  @override
  String exPairsRegionDone(Object cell, Object region) {
    return 'У $cell крапка: в області з $region уже є дві зафарбовані клітинки.';
  }

  @override
  String exPairsRegionNeed(Object cell, Object region) {
    return '$cell зафарбована: в області з $region лишилося лише дві клітинки, які можна зафарбувати.';
  }

  @override
  String exPairsPartnered(Object cell, Object a) {
    return 'У $cell крапка: сусідня $a вже має пару, а пари не торкаються.';
  }

  @override
  String exPairsOneWay(Object cell, Object a) {
    return '$cell зафарбована: лише тут $a ще може знайти собі пару.';
  }

  @override
  String exPairsCrowd(Object cell) {
    return 'У $cell крапка: вона торкається двох зафарбованих, і зафарбувавши її, ми отримали б більше ніж пару.';
  }

  @override
  String exPairsAlone(Object cell) {
    return 'У $cell крапка: поруч не лишилося клітинки, з якою вона склала б пару.';
  }

  @override
  String exPairsEveryShade(Object cell, Object region) {
    return '$cell зафарбована: її зафарбовує кожен спосіб завершити область з $region.';
  }

  @override
  String exPairsEveryDot(Object cell, Object region) {
    return 'У $cell крапка: жоден спосіб завершити область з $region її не зафарбовує.';
  }

  @override
  String exPairsFailMany(Object region) {
    return 'Але тоді в області з $region більше ніж дві зафарбовані клітинки.';
  }

  @override
  String exPairsFailFew(Object region) {
    return 'Але тоді в області з $region не набереться двох зафарбованих клітинок.';
  }

  @override
  String exPairsFailCrowd(Object cell) {
    return 'Але тоді зафарбована $cell торкається двох зафарбованих.';
  }

  @override
  String exPairsFailAlone(Object cell) {
    return 'Але тоді зафарбованій $cell не лишається пари.';
  }

  @override
  String exPairsFailNoWay(Object region) {
    return 'Але тоді область з $region вже ніяк не завершити.';
  }

  @override
  String exCampSupposeTent(Object cell) {
    return 'Припустімо, що в $cell намет.';
  }

  @override
  String exCampSupposeGrass(Object cell) {
    return 'Припустімо, що в $cell трава.';
  }

  @override
  String exCampRefutedTent(Object cell) {
    return 'У $cell намет: трава там веде до суперечності.';
  }

  @override
  String exCampRefutedGrass(Object cell) {
    return 'У $cell трава: намет там веде до суперечності.';
  }

  @override
  String exCampNearTent(Object cell, Object a) {
    return 'У $cell трава: вона торкається намету в $a, а намети не торкаються.';
  }

  @override
  String exCampRowDone(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'є всі $count намету',
      many: 'є всі $count наметів',
      few: 'є всі $count намети',
      one: 'є його намет',
    );
    return 'У $cell трава: у рядку $row уже $_temp0.';
  }

  @override
  String exCampColDone(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'є всі $count намету',
      many: 'є всі $count наметів',
      few: 'є всі $count намети',
      one: 'є його намет',
    );
    return 'У $cell трава: у стовпці $col уже $_temp0.';
  }

  @override
  String exCampRowNeed(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count намету',
      many: '$count наметів',
      few: '$count намети',
      one: 'один намет',
    );
    return 'У $cell намет: рядку $row потрібно $_temp0, і саме стільки клітинок лишилося.';
  }

  @override
  String exCampColNeed(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count намету',
      many: '$count наметів',
      few: '$count намети',
      one: 'один намет',
    );
    return 'У $cell намет: стовпцю $col потрібно $_temp0, і саме стільки клітинок лишилося.';
  }

  @override
  String exCampTotalDone(Object cell) {
    return 'У $cell трава: кожне дерево вже має свій намет.';
  }

  @override
  String exCampTotalNeed(Object cell) {
    return 'У $cell намет: деревам потрібні всі клітинки, що лишилися.';
  }

  @override
  String exCampTreeOnly(Object cell, Object tree) {
    return 'У $cell намет: це єдина вільна клітинка біля дерева в $tree.';
  }

  @override
  String exCampFailTouch(Object a, Object b) {
    return 'Але тоді намети в $a і $b торкаються.';
  }

  @override
  String exCampFailRowMany(Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count намету',
      many: '$count наметів',
      few: '$count намети',
      one: 'один намет',
    );
    return 'Але тоді в рядку $row більше ніж $_temp0.';
  }

  @override
  String exCampFailColMany(Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count намету',
      many: '$count наметів',
      few: '$count намети',
      one: 'один намет',
    );
    return 'Але тоді в стовпці $col більше ніж $_temp0.';
  }

  @override
  String exCampFailRowFew(Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'своїх $count наметів',
      one: 'свого намету',
    );
    return 'Але тоді рядок $row не набере $_temp0.';
  }

  @override
  String exCampFailColFew(Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'своїх $count наметів',
      one: 'свого намету',
    );
    return 'Але тоді стовпець $col не набере $_temp0.';
  }

  @override
  String get exCampFailTotal => 'Але тоді наметів не буде стільки ж, скільки дерев.';

  @override
  String exCampFailTree(Object tree) {
    return 'Але тоді дереву в $tree не лишається вільної клітинки для намету.';
  }

  @override
  String get exCampFailPairing => 'Але тоді дерева й намети не розбиваються на пари.';

  @override
  String exIslandsSupposeSea(Object cell) {
    return 'Припустімо, що $cell — море.';
  }

  @override
  String exIslandsSupposeLand(Object cell) {
    return 'Припустімо, що $cell — суходіл.';
  }

  @override
  String exIslandsRefutedSea(Object cell) {
    return '$cell — море: суходіл там веде до суперечності.';
  }

  @override
  String exIslandsRefutedLand(Object cell) {
    return '$cell — суходіл: море там веде до суперечності.';
  }

  @override
  String exIslandsTotalSea(Object cell) {
    return '$cell — море: острови вже мають увесь свій суходіл.';
  }

  @override
  String exIslandsTotalLand(Object cell) {
    return '$cell — суходіл: море більше не може прийняти клітинок.';
  }

  @override
  String exIslandsPool(Object cell) {
    return '$cell — суходіл: море там утворило б басейн 2×2.';
  }

  @override
  String exIslandsComplete(Object cell, Object island, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'має всі $count клітинки',
      many: 'має всі $count клітинок',
      few: 'має всі $count клітинки',
      one: 'має свою одну клітинку',
    );
    return '$cell — море: острів з $island уже $_temp0.';
  }

  @override
  String exIslandsExit(Object cell, Object island) {
    return '$cell — суходіл: острову з $island ще бракує клітинок, і це його єдиний вихід.';
  }

  @override
  String exIslandsBetween(Object cell) {
    return '$cell — море: вона торкається двох різних островів із числами.';
  }

  @override
  String exIslandsUnreachable(Object cell) {
    return '$cell — море: жоден острів до неї не дотягнеться.';
  }

  @override
  String exIslandsSeaExit(Object cell, Object sea) {
    return '$cell — море: у моря з $sea немає іншого виходу, а море з\'єднане в одне ціле.';
  }

  @override
  String get exIslandsFailTotal => 'Але тоді суходіл і море не сходяться.';

  @override
  String get exIslandsFailInvalid => 'Але тоді заповнене поле порушує правило.';

  @override
  String exIslandsFailPool(Object cell) {
    return 'Але тоді море утворює басейн 2×2 у $cell.';
  }

  @override
  String exIslandsFailTwoClues(Object a, Object b) {
    return 'Але тоді числа в $a і $b опиняються на одному острові.';
  }

  @override
  String exIslandsFailBig(Object island, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: 'одну клітинку',
    );
    return 'Але тоді острів з $island має більше ніж $_temp0.';
  }

  @override
  String exIslandsFailShut(Object island) {
    return 'Але тоді острів з $island замкнений, ще не завершившись.';
  }

  @override
  String exIslandsFailOrphan(Object island) {
    return 'Але тоді суходіл з $island відрізаний від усіх чисел.';
  }

  @override
  String exIslandsFailUnreachable(Object cell) {
    return 'Але тоді жоден острів не дотягнеться до суходолу в $cell.';
  }

  @override
  String exIslandsFailSeaShut(Object sea) {
    return 'Але тоді море з $sea відрізане від решти.';
  }

  @override
  String exLampsSupposeLamp(Object cell) {
    return 'Припустімо, що в $cell лампа.';
  }

  @override
  String exLampsSupposeDot(Object cell) {
    return 'Припустімо, що в $cell немає лампи.';
  }

  @override
  String exLampsRefutedLamp(Object cell) {
    return 'У $cell лампа: без неї виникає суперечність.';
  }

  @override
  String exLampsRefutedDot(Object cell) {
    return 'У $cell крапка: лампа там веде до суперечності.';
  }

  @override
  String exLampsLit(Object cell, Object a) {
    return 'У $cell крапка: на неї світить лампа в $a, а лампи не світять одна на одну.';
  }

  @override
  String exLampsWallDone(Object cell, Object wall) {
    return 'У $cell крапка: біля стіни $wall уже стільки ламп, скільки каже її число.';
  }

  @override
  String exLampsWallNeed(Object cell, Object wall) {
    return 'У $cell лампа: стіні $wall потрібна лампа в кожній вільній клітинці поруч.';
  }

  @override
  String exLampsOnlySource(Object cell, Object a) {
    return 'У $cell лампа: це єдина клітинка, що ще може освітити $a.';
  }

  @override
  String exLampsSelf(Object cell) {
    return 'У $cell лампа: більше ніщо її не освітить.';
  }

  @override
  String exLampsFailSee(Object a, Object b) {
    return 'Але тоді лампи в $a і $b світять одна на одну.';
  }

  @override
  String exLampsFailMany(Object wall) {
    return 'Але тоді біля стіни $wall забагато ламп.';
  }

  @override
  String exLampsFailFew(Object wall) {
    return 'Але тоді біля стіни $wall не набереться досить ламп.';
  }

  @override
  String exLampsFailDark(Object cell) {
    return 'Але тоді ніщо не освітить $cell.';
  }

  @override
  String exLitsSuppose(Object region, Object cells) {
    return 'Припустімо, що в області з $region зафарбовано $cells.';
  }

  @override
  String exLitsRefuted(Object region, Object cells) {
    return 'В області з $region не можна зафарбувати $cells: це веде до суперечності.';
  }

  @override
  String exLitsOverEmpty(Object region) {
    return 'Фігури в області з $region, що накривають порожню клітинку, відпадають.';
  }

  @override
  String exLitsMisses(Object region) {
    return 'Фігури в області з $region, що оминають її зафарбовану клітинку, відпадають.';
  }

  @override
  String exLitsPool(Object region) {
    return 'Фігури в області з $region, що утворили б зафарбований квадрат 2×2, відпадають.';
  }

  @override
  String exLitsClash(Object region, Object other) {
    return 'Фігури в області з $region, що конфліктують з кожним варіантом області з $other, відпадають.';
  }

  @override
  String exLitsCut(Object region) {
    return 'Фігури в області з $region, що розрізали б зафарбоване на частини, відпадають.';
  }

  @override
  String exLitsTwin(Object region, Object other) {
    return 'Фігури в області з $region, що торкалися б такої самої фігури в області з $other, відпадають.';
  }

  @override
  String exLitsAll(Object cell, Object region) {
    return '$cell зафарбована: її накриває кожна можлива фігура області з $region.';
  }

  @override
  String exLitsNone(Object cell, Object region) {
    return 'У $cell крапка: жодна можлива фігура області з $region її не накриває.';
  }

  @override
  String exLitsFailNoShape(Object region) {
    return 'Але тоді в область з $region не вміщається жодна фігура.';
  }

  @override
  String get exLitsFailCut => 'Але тоді зафарбовані клітинки не з\'єднуються.';

  @override
  String exLoopSupposeLine(Object edge) {
    return 'Припустімо, що $edge — лінія.';
  }

  @override
  String exLoopSupposeCross(Object edge) {
    return 'Припустімо, що $edge закреслено.';
  }

  @override
  String exLoopRefutedLine(Object edge) {
    return '$edge — лінія: якщо закреслити, виникає суперечність.';
  }

  @override
  String exLoopRefutedCross(Object edge) {
    return '$edge закреслюємо: лінія там веде до суперечності.';
  }

  @override
  String exLoopFull(Object edge) {
    return '$edge закреслюємо: на її кінці вже сходяться дві лінії, а петля не розгалужується.';
  }

  @override
  String exLoopDeadEnd(Object edge) {
    return '$edge закреслюємо: від її кінця лінії нікуди йти далі.';
  }

  @override
  String exLoopOnlyWay(Object edge) {
    return '$edge — лінія: лінія, що дійшла до її кінця, може йти далі лише так.';
  }

  @override
  String exLoopCloseEarly(Object edge) {
    return '$edge закреслюємо: вона замкнула б петлю раніше, ніж головоломка розв\'язана.';
  }

  @override
  String exLoopDone(Object edge) {
    return '$edge закреслюємо: петля вже замкнена.';
  }

  @override
  String get exLoopFailBranch => 'Але тоді в одній точці сходяться три лінії.';

  @override
  String get exLoopFailDeadEnd => 'Але тоді лінія впирається в глухий кут.';

  @override
  String get exLoopFailSubloop => 'Але тоді лінії утворюють більше ніж одну петлю.';

  @override
  String get exLoopFailClues => 'Але тоді замкнена петля порушує підказку.';

  @override
  String exFenceDone(Object edge, Object cell) {
    return '$edge закреслюємо: довкола $cell уже стільки ліній, скільки каже її число.';
  }

  @override
  String exFenceNeed(Object edge, Object cell) {
    return '$edge — лінія: $cell потребує лінії на кожній ще відкритій стороні.';
  }

  @override
  String exFenceFailMany(Object cell) {
    return 'Але тоді довкола $cell більше ліній, ніж каже її число.';
  }

  @override
  String exFenceFailFew(Object cell) {
    return 'Але тоді довкола $cell не набереться стільки ліній, скільки каже її число.';
  }

  @override
  String exLoopFailClash(Object edge) {
    return 'Але тоді $edge мала б бути водночас лінією і закресленою.';
  }

  @override
  String get exLoopFailOffBoard => 'Але тоді петля мала б вийти за межі поля.';

  @override
  String exPearlsPass(Object edge, Object cell) {
    return '$edge — лінія: петля проходить через перлину в $cell, а там лишилося лише два шляхи.';
  }

  @override
  String exPearlsBlackFar(Object edge, Object cell) {
    return '$edge закреслюємо: від чорної перлини в $cell петля не пройшла б тут дві клітинки прямо.';
  }

  @override
  String exPearlsBlackStraight(Object edge, Object cell) {
    return '$edge — лінія: після чорної перлини в $cell петля йде прямо ще одну клітинку.';
  }

  @override
  String exPearlsBlackThrough(Object edge, Object cell) {
    return '$edge закреслюємо: на чорній перлині в $cell петля повертає, тож прямо не пройде.';
  }

  @override
  String exPearlsBlackTurn(Object edge, Object cell) {
    return '$edge — лінія: на чорній перлині в $cell петля повертає, а інший бік закреслено.';
  }

  @override
  String exPearlsWhiteLine(Object edge, Object cell) {
    return '$edge — лінія: петля йде прямо через білу перлину в $cell саме так.';
  }

  @override
  String exPearlsWhiteCross(Object edge, Object cell) {
    return '$edge закреслюємо: петля йде прямо через білу перлину в $cell іншим напрямком.';
  }

  @override
  String exPearlsWhiteTurnLine(Object edge, Object cell) {
    return '$edge — лінія: петля мусить повернути одразу перед білою перлиною в $cell або після неї.';
  }

  @override
  String exPearlsWhiteTurnCross(Object edge, Object cell) {
    return '$edge закреслюємо: петля мусить повернути одразу перед білою перлиною в $cell або після неї.';
  }

  @override
  String exPearlsFailPass(Object cell) {
    return 'Але тоді петля не пройде через перлину в $cell.';
  }

  @override
  String exRailsSupposeOn(Object cell) {
    return 'Припустімо, що колія проходить через $cell.';
  }

  @override
  String exRailsSupposeOff(Object cell) {
    return 'Припустімо, що в $cell немає колії.';
  }

  @override
  String exRailsRefutedOn(Object cell) {
    return 'Колія проходить через $cell: без неї виникає суперечність.';
  }

  @override
  String exRailsRefutedOff(Object cell) {
    return 'У $cell немає колії: колія там веде до суперечності.';
  }

  @override
  String exRailsCellUsed(Object cell) {
    return 'Колія проходить через $cell: до неї вже веде шматок колії.';
  }

  @override
  String exRailsCellEmpty(Object cell) {
    return 'У $cell немає колії: колія не змогла б через неї пройти.';
  }

  @override
  String exRailsPieceFull(Object edge, Object cell) {
    return '$edge закреслюємо: колія вже входить у $cell і виходить з неї.';
  }

  @override
  String exRailsPieceEmpty(Object edge, Object cell) {
    return '$edge закреслюємо: у $cell немає колії.';
  }

  @override
  String exRailsPieceNeed(Object edge, Object cell) {
    return '$edge — колія: колії через $cell більше нікуди йти.';
  }

  @override
  String exRailsRowDone(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'має всі $count клітинки колії',
      many: 'має всі $count клітинок колії',
      few: 'має всі $count клітинки колії',
      one: 'має свою одну клітинку колії',
    );
    return 'У $cell немає колії: рядок $row уже $_temp0.';
  }

  @override
  String exRailsColDone(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'має всі $count клітинки колії',
      many: 'має всі $count клітинок колії',
      few: 'має всі $count клітинки колії',
      one: 'має свою одну клітинку колії',
    );
    return 'У $cell немає колії: стовпець $col уже $_temp0.';
  }

  @override
  String exRailsRowNeed(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки колії',
      many: '$count клітинок колії',
      few: '$count клітинки колії',
      one: 'одну клітинку колії',
    );
    return 'Колія проходить через $cell: рядку $row потрібно $_temp0, і саме стільки лишилося.';
  }

  @override
  String exRailsColNeed(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки колії',
      many: '$count клітинок колії',
      few: '$count клітинки колії',
      one: 'одну клітинку колії',
    );
    return 'Колія проходить через $cell: стовпцю $col потрібно $_temp0, і саме стільки лишилося.';
  }

  @override
  String exRailsDoneEdge(Object edge) {
    return '$edge закреслюємо: колія вже завершена.';
  }

  @override
  String exRailsDoneOn(Object cell) {
    return 'Колія проходить через $cell: це частина завершеної колії.';
  }

  @override
  String exRailsDoneOff(Object cell) {
    return 'У $cell немає колії: колія вже завершена.';
  }

  @override
  String exRailsCloseEarly(Object edge) {
    return '$edge закреслюємо: вона замкнула б петлю або завершила б колію зарано.';
  }

  @override
  String exRailsFailBranch(Object cell) {
    return 'Але тоді колія розгалужується в $cell.';
  }

  @override
  String exRailsFailDeadEnd(Object cell) {
    return 'Але тоді колія впирається в глухий кут у $cell.';
  }

  @override
  String exRailsFailRowMany(Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки колії',
      many: '$count клітинок колії',
      few: '$count клітинки колії',
      one: 'одна клітинка колії',
    );
    return 'Але тоді в рядку $row більше ніж $_temp0.';
  }

  @override
  String exRailsFailColMany(Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки колії',
      many: '$count клітинок колії',
      few: '$count клітинки колії',
      one: 'одна клітинка колії',
    );
    return 'Але тоді в стовпці $col більше ніж $_temp0.';
  }

  @override
  String exRailsFailRowFew(Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'своїх $count клітинок колії',
      one: 'своєї клітинки колії',
    );
    return 'Але тоді рядок $row не набере $_temp0.';
  }

  @override
  String exRailsFailColFew(Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'своїх $count клітинок колії',
      one: 'своєї клітинки колії',
    );
    return 'Але тоді стовпець $col не набере $_temp0.';
  }

  @override
  String get exRailsFailLoop => 'Але тоді окремо від колії утворюється петля.';

  @override
  String get exRailsFailClosed => 'Але тоді колія завершується зарано.';

  @override
  String exRailsFailClash(Object cell) {
    return 'Але тоді в $cell мала б бути колія і водночас не бути.';
  }

  @override
  String exArrowsSupposeShade(Object cell) {
    return 'Припустімо, що $cell зафарбована.';
  }

  @override
  String exArrowsSupposeOn(Object cell) {
    return 'Припустімо, що петля проходить через $cell.';
  }

  @override
  String exArrowsRefutedShade(Object cell) {
    return '$cell зафарбована: петля через неї веде до суперечності.';
  }

  @override
  String exArrowsRefutedOn(Object cell) {
    return 'Петля проходить через $cell: якщо її зафарбувати, виникає суперечність.';
  }

  @override
  String exArrowsCellOn(Object cell) {
    return 'Петля проходить через $cell: до неї вже веде лінія.';
  }

  @override
  String exArrowsCellShaded(Object cell) {
    return '$cell зафарбована: петля не пройшла б через неї, а всі інші клітинки на петлі.';
  }

  @override
  String exArrowsShadeNoLine(Object edge, Object cell) {
    return '$edge закреслюємо: $cell зафарбована, тож петля її оминає.';
  }

  @override
  String exArrowsShadeNeighbours(Object cell, Object a) {
    return 'Петля проходить через $cell: вона торкається зафарбованої $a, а зафарбовані клітинки не торкаються.';
  }

  @override
  String exArrowsOnNeed(Object edge, Object cell) {
    return '$edge — лінія: петлі через $cell більше нікуди йти.';
  }

  @override
  String exArrowsClueDone(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'бачить усі $count зафарбованої',
      many: 'бачить усі $count зафарбованих',
      few: 'бачить усі $count зафарбовані',
      one: 'бачить свою одну зафарбовану',
      zero: 'не бачить жодної зафарбованої, як і має бути',
    );
    return 'Петля проходить через $cell: стрілка в $clue уже $_temp0.';
  }

  @override
  String exArrowsClueNeedShade(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зафарбованої',
      many: '$count зафарбованих',
      few: '$count зафарбовані',
      one: 'одну зафарбовану',
    );
    return '$cell зафарбована: стрілці в $clue потрібно $_temp0, і вони вміщаються, лише якщо фарбувати через клітинку.';
  }

  @override
  String exArrowsClueNeedOn(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зафарбованої',
      many: '$count зафарбованих',
      few: '$count зафарбовані',
      one: 'одну зафарбовану',
    );
    return 'Петля проходить через $cell: стрілці в $clue потрібно $_temp0, і вони вміщаються, лише якщо фарбувати через клітинку.';
  }

  @override
  String exArrowsFailStuck(Object cell) {
    return 'Але тоді петля застрягає в $cell.';
  }

  @override
  String exArrowsFailClueMany(Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зафарбованої',
      many: '$count зафарбованих',
      few: '$count зафарбовані',
      one: 'одну зафарбовану',
      zero: 'нуль зафарбованих',
    );
    return 'Але тоді стрілка в $clue бачить більше ніж $_temp0.';
  }

  @override
  String exArrowsFailClueFew(Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'своїх $count зафарбованих',
      one: 'своєї зафарбованої',
    );
    return 'Але тоді стрілка в $clue не набере $_temp0.';
  }

  @override
  String exArrowsFailClash(Object cell) {
    return 'Але тоді $cell мала б бути і зафарбованою, і на петлі.';
  }

  @override
  String exMinesSupposeMine(Object cell) {
    return 'Припустімо, що в $cell міна.';
  }

  @override
  String exMinesSupposeSafe(Object cell) {
    return 'Припустімо, що $cell безпечна.';
  }

  @override
  String exMinesRefutedMine(Object cell) {
    return '$cell безпечна: міна там веде до суперечності.';
  }

  @override
  String exMinesRefutedSafe(Object cell) {
    return 'У $cell міна: якби вона була безпечною, виникла б суперечність.';
  }

  @override
  String exMinesNumberSafe(Object cell, Object number) {
    return '$cell безпечна: число в $number уже має довкола всі свої міни.';
  }

  @override
  String exMinesNumberMine(Object cell, Object number) {
    return 'У $cell міна: числу в $number потрібна міна в кожній закритій клітинці довкола.';
  }

  @override
  String exMinesTotalSafe(Object cell) {
    return '$cell безпечна: усі міни вже знайдено.';
  }

  @override
  String exMinesTotalMine(Object cell) {
    return 'У $cell міна: решта мін займає всі закриті клітинки.';
  }

  @override
  String exMinesPairSafe(Object cell, Object a, Object b) {
    return '$cell безпечна: якщо порівняти числа в $a і $b, їхні міни мають бути деінде.';
  }

  @override
  String exMinesPairMine(Object cell, Object a, Object b) {
    return 'У $cell міна: якщо порівняти числа в $a і $b, зайві міни мають бути саме тут.';
  }

  @override
  String exMinesFailNumber(Object number) {
    return 'Але тоді число в $number не може бути правильним.';
  }

  @override
  String get exMinesFailTotal => 'Але тоді кількість мін не сходиться.';

  @override
  String exMinesFailPair(Object a, Object b) {
    return 'Але тоді числа в $a і $b не можуть бути обидва правильними.';
  }

  @override
  String exShikakuSuppose(Object clue, Object rect) {
    return 'Припустімо, що число в $clue займає $rect.';
  }

  @override
  String exShikakuRefuted(Object clue, Object rect) {
    return 'Число в $clue не може займати $rect: це веде до суперечності.';
  }

  @override
  String exShikakuOverlap(Object clue, Object other) {
    return 'Прямокутники для $clue, що накладаються на прямокутник $other, відпадають.';
  }

  @override
  String exShikakuOwner(Object clue, Object cell) {
    return 'Лише число в $clue ще може накрити $cell, тож його прямокутник має її охопити.';
  }

  @override
  String exShikakuCommon(Object clue, Object cell, Object other) {
    return 'Кожен прямокутник, що лишився для $clue, накриває $cell, тож прямокутники для $other, які її накривають, відпадають.';
  }

  @override
  String exShikakuFixed(Object clue, Object rect) {
    return 'Число в $clue займає $rect: це єдиний прямокутник, що для нього лишився.';
  }

  @override
  String exShikakuFailNone(Object clue) {
    return 'Але тоді для числа в $clue не лишається жодного прямокутника.';
  }

  @override
  String exShikakuFailUncovered(Object cell) {
    return 'Але тоді ніщо не накриє $cell.';
  }

  @override
  String exAtomsSuppose(Object edge, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зв\'язку',
      many: '$count зв\'язків',
      few: '$count зв\'язки',
      one: 'один зв\'язок',
      zero: 'нуль зв\'язків',
    );
    return 'Припустімо, що $edge має $_temp0.';
  }

  @override
  String exAtomsRefutedMore(Object edge, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зв\'язку',
      many: '$count зв\'язків',
      few: '$count зв\'язки',
      one: 'один зв\'язок',
    );
    return '$edge має щонайменше $_temp0: менше веде до суперечності.';
  }

  @override
  String exAtomsRefutedLess(int count, Object edge) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$edge має щонайбільше $count зв\'язку: більше веде до суперечності.',
      many: '$edge має щонайбільше $count зв\'язків: більше веде до суперечності.',
      few: '$edge має щонайбільше $count зв\'язки: більше веде до суперечності.',
      one: '$edge має щонайбільше один зв\'язок: більше веде до суперечності.',
      zero: '$edge не має зв\'язків: будь-який зв\'язок там веде до суперечності.',
    );
    return '$_temp0';
  }

  @override
  String exAtomsAtLeast(Object edge, int count, Object atom) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зв\'язку',
      many: '$count зв\'язків',
      few: '$count зв\'язки',
      one: 'один зв\'язок',
    );
    return '$edge має щонайменше $_temp0: інакше атом у $atom не набере свого числа.';
  }

  @override
  String exAtomsAtMost(int count, Object edge, Object atom) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$edge має щонайбільше $count зв\'язку: більше перевищило б число атома в $atom.',
      many: '$edge має щонайбільше $count зв\'язків: більше перевищило б число атома в $atom.',
      few: '$edge має щонайбільше $count зв\'язки: більше перевищило б число атома в $atom.',
      one: '$edge має щонайбільше один зв\'язок: більше перевищило б число атома в $atom.',
      zero: '$edge не має зв\'язків: будь-який перевищив би число атома в $atom.',
    );
    return '$_temp0';
  }

  @override
  String exAtomsCross(Object edge, Object other) {
    return '$edge не має зв\'язків: вони перетнули б зв\'язок $other.';
  }

  @override
  String exAtomsFailSum(Object atom) {
    return 'Але тоді атом у $atom не отримає свого числа зв\'язків.';
  }

  @override
  String exAtomsFailCross(Object a, Object b) {
    return 'Але тоді зв\'язки $a і $b перетинаються.';
  }

  @override
  String get exAtomsFailConnect => 'Але тоді атоми не з\'єднаються в одну молекулу.';

  @override
  String exTrailSupposeOn(Object edge) {
    return 'Припустімо, що шлях проходить $edge.';
  }

  @override
  String exTrailSupposeOff(Object edge) {
    return 'Припустімо, що шлях не проходить $edge.';
  }

  @override
  String exTrailRefutedOn(Object edge) {
    return 'Шлях проходить $edge: інакше виникає суперечність.';
  }

  @override
  String exTrailRefutedOff(Object edge) {
    return 'Шлях не проходить $edge: інакше виникає суперечність.';
  }

  @override
  String exTrailDegreeDone(Object edge, Object cell) {
    return 'Шлях не проходить $edge: він уже входить у $cell і виходить з неї.';
  }

  @override
  String exTrailEndDone(Object edge, Object cell) {
    return 'Шлях не проходить $edge: його кінець у $cell уже приєднано.';
  }

  @override
  String exTrailDegreeNeed(Object edge, Object cell) {
    return 'Шлях проходить $edge: шляху через $cell більше нікуди йти.';
  }

  @override
  String exTrailLoop(Object edge) {
    return 'Шлях не проходить $edge: це замкнуло б петлю.';
  }

  @override
  String exTrailOrder(Object edge) {
    return 'Шлях не проходить $edge: це з\'єднало б числа не по порядку.';
  }

  @override
  String exTrailEarly(Object edge) {
    return 'Шлях не проходить $edge: це з\'єднало б початок із кінцем, поки не пройдено всі клітинки.';
  }

  @override
  String exTrailFailBranch(Object cell) {
    return 'Але тоді шлях розгалужується в $cell.';
  }

  @override
  String exTrailFailStuck(Object cell) {
    return 'Але тоді шлях застрягає в $cell.';
  }

  @override
  String get exTrailFailOrder => 'Але тоді числа йдуть не по порядку.';

  @override
  String get exTrailFailLoop => 'Але тоді частина клітинок замикається в окрему петлю.';

  @override
  String get exTrailFailConnect => 'Але тоді шлях не дістанеться до всіх клітинок.';

  @override
  String exLinksSupposeOn(Object edge) {
    return 'Припустімо, що шлях проходить $edge.';
  }

  @override
  String exLinksSupposeOff(Object edge) {
    return 'Припустімо, що жоден шлях не проходить $edge.';
  }

  @override
  String exLinksRefutedOn(Object edge) {
    return 'Шлях проходить $edge: інакше виникає суперечність.';
  }

  @override
  String exLinksRefutedOff(Object edge) {
    return 'Жоден шлях не проходить $edge: шлях там веде до суперечності.';
  }

  @override
  String exLinksDegreeDone(Object edge, Object cell) {
    return 'Жоден шлях не проходить $edge: шлях уже входить у $cell і виходить з неї.';
  }

  @override
  String exLinksDotDone(Object edge, Object cell) {
    return 'Жоден шлях не проходить $edge: шлях від точки в $cell уже виходить з неї.';
  }

  @override
  String exLinksDegreeNeed(Object edge, Object cell) {
    return 'Шлях проходить $edge: шляху через $cell більше нікуди йти.';
  }

  @override
  String exLinksDotNeed(Object edge, Object cell) {
    return 'Шлях проходить $edge: це єдиний вихід, що лишився з точки в $cell.';
  }

  @override
  String exLinksLoop(Object edge) {
    return 'Жоден шлях не проходить $edge: це замкнуло б петлю.';
  }

  @override
  String exLinksMixed(Object edge) {
    return 'Жоден шлях не проходить $edge: це з\'єднало б шляхи двох різних пар.';
  }

  @override
  String exLinksFailBranch(Object cell) {
    return 'Але тоді шлях розгалужується в $cell.';
  }

  @override
  String exLinksFailStuck(Object cell) {
    return 'Але тоді шлях застрягає в $cell.';
  }

  @override
  String get exLinksFailLoop => 'Але тоді шлях замикається в петлю.';

  @override
  String get exLinksFailMixed => 'Але тоді один шлях з\'єднує дві різні пари.';

  @override
  String get tallyName => 'Суми';

  @override
  String get tallyTagline => 'Закреслюйте числа, доки кожна лінія не зійдеться';

  @override
  String get tallyRules =>
      '• У кожній клітинці стоїть число. Закресліть деякі з них.\n• Числа, що залишилися в кожному рядку та стовпці, мають у сумі давати число за межами сітки.\n\nТоркніться клітинки, щоб перебрати: закреслено → обведено (ваша позначка «залишається») → порожньо. Довге натискання / правий клік — у зворотному порядку. Кружечки необов\'язкові: головоломку розв\'язано, щойно потрібні числа закреслено.';

  @override
  String get tutTally1 =>
      'Закресліть числа так, щоб ті, що залишилися в кожному рядку й стовпці, давали в сумі число ззовні. Торкніться числа один раз, щоб закреслити його. Сімка не може залишитися в рядку із сумою 2.';

  @override
  String get tutTally2 =>
      'Число, більше за суму свого рядка чи стовпця, завжди зайве. Позначена 8 стоїть у рядку із сумою 6: закресліть її, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutTally3 =>
      'Числа верхнього рядка разом дають 15, а потрібно 12, тож зайвою може бути лише 3: 8 і 4 залишаються. Торкніться двічі, щоб обвести число, яке залишається, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutTally4 =>
      'Тепер справжнє поле. Почніть із ліній, сума яких мала або майже така, як усі їхні числа разом.';

  @override
  String get tutTallyS1 =>
      'Переберіть усі способи скласти суму лінії. Число, що є в кожному способі, залишається, а те, якого немає в жодному, зайве: 7 із 5, 4 і 3 — це лише 4 + 3, тож 5 закреслюємо.';

  @override
  String get tutTallyS2 =>
      'Складне поле. Коли застрягнете, закресліть число й стежте за сумами: якщо якийсь рядок чи стовпець уже не може зійтися, це число залишається.';

  @override
  String exTallySupposeKeep(Object cell) {
    return 'Припустімо, $cell залишається.';
  }

  @override
  String exTallySupposeCross(Object cell) {
    return 'Припустімо, $cell закреслено.';
  }

  @override
  String exTallyRefutedKeep(Object cell) {
    return '$cell залишається: якщо закреслити, виникне суперечність.';
  }

  @override
  String exTallyRefutedCross(Object cell) {
    return '$cell закреслюємо: якщо залишити, виникне суперечність.';
  }

  @override
  String exTallyRowTooBig(Object cell, Object row, int digit, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$digit більше, ніж бракує рядку $row ($left)',
      zero: 'рядок $row уже має свою суму',
    );
    return '$cell закреслюємо: $_temp0.';
  }

  @override
  String exTallyColTooBig(Object cell, Object col, int digit, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$digit більше, ніж бракує стовпцю $col ($left)',
      zero: 'стовпець $col уже має свою суму',
    );
    return '$cell закреслюємо: $_temp0.';
  }

  @override
  String exTallyRowNeeded(Object cell, Object row, int digit, int sum) {
    return '$cell залишається: без $digit рядок $row не набере $sum.';
  }

  @override
  String exTallyColNeeded(Object cell, Object col, int digit, int sum) {
    return '$cell залишається: без $digit стовпець $col не набере $sum.';
  }

  @override
  String exTallyRowEveryKeep(Object cell, Object row, int sum) {
    return '$cell залишається: кожен спосіб набрати $sum у рядку $row використовує це число.';
  }

  @override
  String exTallyColEveryKeep(Object cell, Object col, int sum) {
    return '$cell залишається: кожен спосіб набрати $sum у стовпці $col використовує це число.';
  }

  @override
  String exTallyRowEveryCross(Object cell, Object row, int sum) {
    return '$cell закреслюємо: жоден спосіб набрати $sum у рядку $row не використовує це число.';
  }

  @override
  String exTallyColEveryCross(Object cell, Object col, int sum) {
    return '$cell закреслюємо: жоден спосіб набрати $sum у стовпці $col не використовує це число.';
  }

  @override
  String exTallyFailRowOver(Object row, int sum) {
    return 'Але тоді рядок $row дає більше за $sum.';
  }

  @override
  String exTallyFailColOver(Object col, int sum) {
    return 'Але тоді стовпець $col дає більше за $sum.';
  }

  @override
  String exTallyFailRowShort(Object row, int sum) {
    return 'Але тоді рядок $row уже не набере $sum.';
  }

  @override
  String exTallyFailColShort(Object col, int sum) {
    return 'Але тоді стовпець $col уже не набере $sum.';
  }

  @override
  String exTallyFailRowNoWay(Object row, int sum) {
    return 'Але тоді жоден вибір чисел рядка $row не дає $sum.';
  }

  @override
  String exTallyFailColNoWay(Object col, int sum) {
    return 'Але тоді жоден вибір чисел стовпця $col не дає $sum.';
  }

  @override
  String get formulaName => 'Формула';

  @override
  String get formulaTagline => 'Вгадайте приховану рівність';

  @override
  String get formulaRules =>
      '• Тут прихована рівність. Знайдіть її за шість спроб.\n• Кожна спроба має бути правильною рівністю на весь рядок: обчислення, потім = і його значення.\n• Кожна плитка спроби дістає позначку. Зафарбована: правильний символ на правильному місці. В рамці: символ є в рівності, але в іншому місці. Бліда: такого символу немає (або їх менше).\n• Звичайний порядок дій: спершу дужки, потім степені, потім × і ÷, потім + і −.\n\nЛегкі рівності лише додають і віднімають, середні ще множать або ділять, складні мають дужки чи степені (3² = 3 × 3, 2³ = 2 × 2 × 2). Клавіші пам\'ятають позначки. Торкніться плитки, щоб писати в ній. Спробу не можна скасувати; коли рядки закінчаться, почніть спочатку.';

  @override
  String get formulaHintWhy => 'Цей хід показує один символ прихованої рівності на виділеній плитці.';

  @override
  String get formulaIncomplete => 'Спершу заповни весь рядок';

  @override
  String get formulaMalformed => 'Це не рівність: потрібне обчислення, потім = і число';

  @override
  String get formulaUntrue => 'Ліва й права частини не рівні';

  @override
  String get formulaOutOfGuesses => 'Спроби закінчилися: почни спочатку';

  @override
  String formulaSolvedIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розв\'язано за $count спроби',
      many: 'Розв\'язано за $count спроб',
      few: 'Розв\'язано за $count спроби',
      one: 'З першої спроби!',
    );
    return '$_temp0';
  }

  @override
  String get tutFormula1 =>
      'За цією дошкою прихована рівність. Кожна спроба — правильна рівність на весь рядок. Наберіть 1+4=5 (або будь-яку іншу) і натисніть «Перевірити».';

  @override
  String get tutFormula1How =>
      'Наберіть 1+4=5 клавішами внизу й натисніть «Перевірити». Будь-яка правильна рівність підійде для першої спроби: позначки підкажуть, що далі.';

  @override
  String get tutFormula2 =>
      'Спроба позначає свої плитки. Зафарбована: правильний символ на правильному місці. В рамці: є в рівності, але не тут. Бліда: такого немає. Тут = на місці, 4, 5 і 9 стоять не там, а + немає. Знайдіть рівність.';

  @override
  String get tutFormula3 =>
      'Перша 2 на місці, а друга бліда: у рівності лише одна 2. Клавіші внизу пам\'ятають усі позначки. Завершіть дошку.';

  @override
  String get tutFormula4 =>
      'Тепер справжня дошка: шість спроб на рівність із шести плиток. У ній лише додавання або віднімання.';

  @override
  String get tutFormulaS1 =>
      'Починайте зі спроби, що перевіряє багато різних символів: що більше плиток дістане позначку, то більше ви дізнаєтеся. Введіть рівність щонайменше із сімома різними символами, наприклад 9×8−7=65.';

  @override
  String get tutFormulaS1How =>
      'Наберіть 9×8−7=65 і натисніть «Перевірити»: її вісім різних символів одразу дають позначку більшості клавіш.';

  @override
  String get tutFormulaS2 =>
      'На складних дошках є дужки й степені: 3² — це 3 × 3, 2³ — це 2 × 2 × 2. Спершу обчислюють дужки, потім степені, потім × і ÷, потім + і −. Знайдіть рівність.';

  @override
  String get tutFormulaS3 =>
      'Найбільша: десять плиток із дужками або степенем. Спершу знайдіть, де стоїть =: так ви дізнаєтеся довжину результату.';

  @override
  String get orbitsName => 'Орбіти';

  @override
  String get orbitsTagline => 'Дайте кожній зірці область, що обертається довкола неї';

  @override
  String get orbitsRules =>
      '• Поділіть усе поле на області, по одній на кожну зірку.\n• Область — це один суцільний шматок із зіркою точно посередині.\n• Після півоберта довкола зірки область виглядає так само: кожна клітинка має близнюка з протилежного боку від зірки.\n\nПроводьте від зірки або від клітинки її області по клітинках, які треба додати; кожна приводить із собою близнюка. Або торкніться зірки, щоб вибрати її, а потім клітинок, які треба їй віддати, навіть віддалених від її області. Торкніться клітинки вибраної зірки (або будь-якої заповненої клітинки, коли зірку не вибрано), щоб очистити її та її близнюка.';

  @override
  String get tutOrbits1 =>
      'Поділіть поле на області, по одній на кожну зірку. Зірка стоїть точно посередині своєї області, тож кожна клітинка має близнюка з протилежного боку. Проведіть від зірки в правому стовпці до клітинки над нею: близнюк унизу заповниться теж.';

  @override
  String get tutOrbits2 =>
      'Зірка може стояти всередині клітинки, на лінії між двома клітинками або на куті, де сходяться чотири. Клітинки, яких вона торкається, належать їй від початку. Віддайте кожну решту клітинок якійсь зірці: проведіть від зірки або торкніться зірки, а потім клітинок. Торкніться клітинки вибраної зірки, щоб очистити її та її близнюка.';

  @override
  String get tutOrbits3 =>
      'Область може мати будь-яку форму, якщо вона суцільна й після півоберта довкола зірки виглядає так само. Клітинка не може приєднатися до зірки, якщо її близнюк опинився б за межами поля або на клітинці іншої зірки.';

  @override
  String get tutOrbits4 =>
      'Тепер справжнє поле. Почніть із клітинок, які може взяти лише одна зірка: кути й краї — гарне місце для пошуку.';

  @override
  String get tutOrbitsS1 =>
      'Тримайте області суцільними. Коли клітинка належить зірці, але ще не з\'єднана з нею, подивіться, як їх можна з\'єднати: клітинка, через яку проходить кожен такий шлях, теж належить зірці, як і її близнюк.';

  @override
  String get tutOrbitsS2 =>
      'Складне поле. Коли немає нічого певного, виберіть клітинку, яку можуть взяти лише дві зірки, і спробуйте одну: якщо тоді якась клітинка лишається зовсім без зірки, клітинка належить другій зірці.';

  @override
  String exOrbitsOnly(Object cell, Object star) {
    return '$cell належить зірці на $star: жодна інша зірка не може її взяти.';
  }

  @override
  String exOrbitsTwin(Object cell, Object star, Object other) {
    return '$cell належить зірці на $star: це близнюк $other.';
  }

  @override
  String exOrbitsBridge(Object cell, Object star, Object other) {
    return '$cell належить зірці на $star: без неї $other була б відрізана від цієї зірки.';
  }

  @override
  String exOrbitsTwinOut(Object cell, Object star, Object other) {
    return '$cell не може належати зірці на $star: її близнюк $other не може.';
  }

  @override
  String exOrbitsReach(Object cell, Object star) {
    return '$cell не може належати зірці на $star: не лишилося способу з\'єднати її з цією зіркою.';
  }

  @override
  String exOrbitsFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодної зірки.';
  }

  @override
  String exOrbitsSuppose(Object cell, Object star) {
    return 'Припустімо, що $cell належить зірці на $star.';
  }

  @override
  String exOrbitsRefuted(Object cell, Object star) {
    return '$cell не може належати зірці на $star: це веде до суперечності.';
  }

  @override
  String get inlayName => 'Інкрустація';

  @override
  String get inlayTagline => 'Вкладіть кожну деталь у фігуру';

  @override
  String get inlayRules =>
      '• Заповніть фігуру всіма деталями з лотка. Кожна клітинка фігури має бути покрита, а деталі не накладаються одна на одну.\n• Перемагає будь-який спосіб, яким вміщаються всі деталі.\n• Деталі можна повертати. На складних полях їх можна ще й перевертати.\n\nПеретягніть деталь на фігуру: вона пристане до клітинок. Перетягніть покладену деталь, щоб пересунути її, або за межі фігури, щоб повернути в лоток. Торкніться деталі, щоб повернути її на чверть оберту. На складних полях «Перевернути» віддзеркалює деталь, якої ви торкалися останньою (на комп\'ютері — правий клік по деталі).';

  @override
  String get inlayHintPlace =>
      'Цей хід кладе деталь на виділені клітинки: коли вона там, інші деталі ще можуть заповнити фігуру.';

  @override
  String get inlayHintBack =>
      'Виділена деталь заважає: навколо неї інші деталі не заповнять фігуру, тож цей хід повертає її в лоток.';

  @override
  String get inlayFlip => 'Перевернути';

  @override
  String get inlayNoRoom => 'Тут немає місця, щоб її повернути';

  @override
  String get tutInlay1 =>
      'Перетягніть кожну деталь із лотка на фігуру. Вона пристане до клітинок. Покрийте деталями всю фігуру.';

  @override
  String get tutInlay2 =>
      'Торкніться деталі, щоб повернути її на чверть оберту, у лотку чи на полі. Поверніть ці деталі так, щоб вони вмістилися.';

  @override
  String get tutInlay3 =>
      'Брусок на полі не лишає місця іншим деталям. Перетягніть покладену деталь, щоб пересунути її, або за межі фігури, щоб повернути в лоток.';

  @override
  String get tutInlay4 =>
      'На складних полях деталь можна ще й перевернути. Торкніться деталі, потім «Перевернути» (на комп\'ютері — правий клік по ній). Одна деталь тут вміщається лише перевернутою.';

  @override
  String get tutInlay5 => 'Тепер справжнє поле. Перемагає будь-який спосіб, яким вміщаються всі деталі.';

  @override
  String get tutInlayS1 =>
      'Починайте там, куди деталям найважче потрапити: з кутів, вузьких виступів і маленьких закутків. Клітинка на кінці виступу має лише одного сусіда: знайдіть деталь, що вміщається там, і покладіть її першою.';

  @override
  String get tutInlayS2 =>
      'Кладіть першими найбільші й найнезручніші деталі, поки для них ще є місце; маленькі заповнять останні проміжки. Стежте за закутками: щілина, менша за кожну деталь, що лишилася, означає, що якусь деталь треба пересунути. На складних полях деякі деталі вміщаються лише перевернутими.';

  @override
  String get skylineName => 'Панорама';

  @override
  String get skylineTagline => 'Скільки веж видно з кожного боку?';

  @override
  String get skylineRules =>
      '• Поставте в кожну клітинку вежу заввишки від 1 до N поверхів (N — розмір сітки).\n• У кожному рядку й стовпці кожна висота трапляється рівно один раз.\n• Число за межами сітки показує, скільки веж видно звідти, якщо дивитися вздовж рядка чи стовпця: вежа затуляє всі нижчі за нею.\n\nВиберіть висоту в палітрі й торкайтеся клітинок, щоб поставити її, або спершу торкніться клітинки, а потім висоти. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get tutSkyline1 =>
      'Збудуйте панораму: у кожному рядку й стовпці стоїть по одній вежі кожної висоти від 1 до 4. Тут однієї бракує: виберіть її висоту в палітрі й торкніться порожньої клітинки.';

  @override
  String get tutSkyline2 =>
      'Підказка рахує вежі, які видно з її боку: кожна вежа затуляє нижчі за нею. Підказка ліворуч від верхнього рядка — 2. Заповніть порожні клітинки так, щоб звідти було видно лише дві вежі.';

  @override
  String get tutSkyline3 =>
      '1 означає, що найвища вежа стоїть одразу біля підказки й затуляє всі інші. 4 означає, що видно всі вежі, тож вони йдуть угору: 1, 2, 3, 4. Заповніть рядок.';

  @override
  String get tutSkyline4 =>
      'Тепер ціле поле. Позначайте олівцем висоти, які ще можливі в клітинці, і нехай підказки їх звужують.';

  @override
  String get tutSkylineS1 =>
      'Найвища вежа затуляє все за нею, тож при 3 її немає в перших двох клітинках. Загалом біля великої підказки вежі мають бути низькими: поруч із 3 на полі 5×5 — щонайбільше 3 поверхи.';

  @override
  String get tutSkylineS2 =>
      'Застрягли? Візьміть рядок чи стовпець із підказками й переберіть усі способи заповнити його, що пасують до ваших позначок і підказок. Висоту, яка ніколи не потрапляє в клітинку, там можна викреслити.';

  @override
  String get tutSkylineS3 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одна з двох-трьох останніх висот, і міркуйте далі; якщо дійдете до суперечності, викресліть цю висоту.';

  @override
  String exLatinNaked(Object cell, Object value) {
    return 'У $cell має бути $value: усі інші числа там виключено.';
  }

  @override
  String exLatinHiddenRow(Object cell, Object value, Object row) {
    return 'У $cell має бути $value: це єдине місце для $value у рядку $row.';
  }

  @override
  String exLatinHiddenCol(Object cell, Object value, Object col) {
    return 'У $cell має бути $value: це єдине місце для $value у стовпці $col.';
  }

  @override
  String exLatinPairRow(Object a, Object b, Object v1, Object v2, Object row) {
    return 'У $a і $b можуть бути лише $v1 і $v2, тож у решті рядка $row цих чисел бути не може.';
  }

  @override
  String exLatinPairCol(Object a, Object b, Object v1, Object v2, Object col) {
    return 'У $a і $b можуть бути лише $v1 і $v2, тож у решті стовпця $col цих чисел бути не може.';
  }

  @override
  String exLatinFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодного числа.';
  }

  @override
  String exLatinFailNoPlaceRow(Object value, Object row) {
    return 'Але тоді для $value не лишається місця в рядку $row.';
  }

  @override
  String exLatinFailNoPlaceCol(Object value, Object col) {
    return 'Але тоді для $value не лишається місця в стовпці $col.';
  }

  @override
  String exSkylineBound(Object clue, Object side, Object cell, Object max) {
    return 'Підказка $clue біля $side вимагає стільки видимих веж, тож у $cell щонайбільше $max.';
  }

  @override
  String exSkylineTallest(Object cell, Object value, Object side) {
    return 'У $cell має бути $value: підказка 1 біля $side бачить лише найвищу вежу.';
  }

  @override
  String exSkylineLineRow(Object cell, Object value, Object row) {
    return 'У $cell не може бути $value: жоден спосіб заповнити рядок $row за його підказками не ставить його туди.';
  }

  @override
  String exSkylineLineCol(Object cell, Object value, Object col) {
    return 'У $cell не може бути $value: жоден спосіб заповнити стовпець $col за його підказками не ставить його туди.';
  }

  @override
  String exSkylineFailRow(Object row) {
    return 'Але тоді рядок $row не заповнити за його підказками.';
  }

  @override
  String exSkylineFailCol(Object col) {
    return 'Але тоді стовпець $col не заповнити за його підказками.';
  }

  @override
  String get famLatin => 'Латинські квадрати';

  @override
  String get famLatinAbout => 'Кожне число по разу в кожному рядку й стовпці, а підказки розповідають більше';

  @override
  String get cagesName => 'Клітки';

  @override
  String get cagesTagline => 'Додавайте, віднімайте, множте й діліть, щоб заповнити кожну клітку';

  @override
  String get cagesRules =>
      '• Заповніть сітку числами від 1 до N (N — розмір сітки), кожне по одному разу в кожному рядку й стовпці.\n• Товсті контури ділять сітку на клітки. Числа в клітці дають підказку в її куті зі вказаною дією: сума (+), добуток (×), а в клітці з двох клітинок — більше мінус менше (−) або більше поділене на менше (÷). Клітка з однієї клітинки просто містить своє число.\n• Число може повторюватися в клітці, якщо не в одному рядку чи стовпці.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім числа. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get tutCages1 =>
      'У кожному рядку й стовпці числа від 1 до 4 трапляються по разу. Контури об\'єднують клітинки в клітки, і числа в клітці дають її підказку: у клітці 7+ їхня сума 7. Заповніть порожні клітинки.';

  @override
  String get tutCages2 =>
      'У клітці з двох клітинок − означає більше число мінус менше, а ÷ — більше поділене на менше; більше може стояти в будь-якій із двох. Заповніть два верхні рядки.';

  @override
  String get tutCages3 =>
      '× множить. Число може повторюватися в клітці, якщо воно не двічі в одному рядку чи стовпці, як 1 × 2 × 1 для 2×. Самі рядки й стовпці дозволяють тут два варіанти: нехай клітки виберуть один.';

  @override
  String get tutCages4 =>
      'Тепер ціле поле. Почніть із кліток, які можна скласти небагатьма способами, позначайте олівцем, що ще можливе в клітинці, і нехай рядки й стовпці це звужують.';

  @override
  String get tutCagesS1 =>
      'Переберіть способи скласти клітку. Дві клітинки з 3+ — це лише 1 і 2; 4− на полі 5×5 — це 1 і 5. Число, яке жоден спосіб не ставить у клітинку, там можна викреслити.';

  @override
  String get tutCagesS2 =>
      'Якщо кожен спосіб заповнити клітку ставить певне число в її клітинки одного рядка, то в решті рядка цього числа немає. 2÷ у рядку на полі 5×5 — це 1 і 2 або 2 і 4: двійка в будь-якому разі. А коли дві клітинки рядка можуть містити лише ті самі два числа, ці числа — їхні.';

  @override
  String get tutCagesS3 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одне з двох-трьох останніх чисел, і міркуйте далі; якщо дійдете до суперечності, викресліть це число.';

  @override
  String exCagesSingle(Object cell, Object value) {
    return 'У $cell має бути $value: її клітка — це одна ця клітинка.';
  }

  @override
  String exCagesCombo(Object clue, Object cage, Object values, Object cell) {
    return 'Жоден спосіб заповнити клітку $clue у $cage не ставить $values у $cell.';
  }

  @override
  String exCagesRequiredRow(Object clue, Object cage, Object values, Object row, Object cell) {
    return 'Кожен спосіб заповнити клітку $clue у $cage ставить $values в її клітинки в рядку $row, а отже не в $cell.';
  }

  @override
  String exCagesRequiredCol(Object clue, Object cage, Object values, Object col, Object cell) {
    return 'Кожен спосіб заповнити клітку $clue у $cage ставить $values в її клітинки в стовпці $col, а отже не в $cell.';
  }

  @override
  String exCagesFail(Object clue, Object cage) {
    return 'Але тоді клітку $clue у $cage не заповнити.';
  }

  @override
  String get signsName => 'Знаки';

  @override
  String get signsTagline => 'Ідіть за знаками: яке число більше?';

  @override
  String get signsRules =>
      '• Заповніть сітку числами від 1 до N (N — розмір сітки), кожне по одному разу в кожному рядку й стовпці.\n• Знак між двома сусідніми клітинками вказує вістрям на менше число, як у 2 < 3: відкритим боком він повернутий до більшого. Знаки діють і в рядках, і в стовпцях.\n• Кілька чисел можуть бути дані.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім числа. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get tutSigns1 =>
      'Кожен рядок і стовпець містить 1–4 по разу. Знак між двома клітинками вказує на менше число, як у 1 < 2, і працює також згори вниз. Самі рядки й стовпці тут допускають два варіанти: нехай знаки виберуть один.';

  @override
  String get tutSigns2 =>
      'Знаки можуть утворювати ланцюжок: кожна клітинка третього рядка більша за наступну. Перша має після себе три менші, тож це 4, а остання — 1. Заповніть два нижні рядки.';

  @override
  String get tutSigns3 =>
      'Друга клітинка другого рядка більша за обох сусідів. Їм потрібні два різні менші числа, тож вона не може бути 1 чи 2. Заповніть два верхні рядки.';

  @override
  String get tutSigns4 =>
      'Тепер ціле поле. Почніть там, де знаків багато або є дане число, позначайте олівцем, що ще може бути в клітинці, і нехай рядки й стовпці звужують вибір.';

  @override
  String get tutSignsS1 =>
      'Ідіть за знаками. Клітинка, менша за сусідню, не досягає найбільшого числа, яке ще може бути в сусідній, а більша не опускається до її найменшого. У ланцюжку a < b < c перша — щонайбільше N − 2. Викреслюйте те, що виключають знаки.';

  @override
  String get tutSignsS2 =>
      'Клітинці, більшій за обох сусідів у рядку, потрібні два різні менші числа, тож вона щонайменше 3; так само рахується ряд знаків. А коли дві клітинки рядка можуть містити лише ті самі два числа, ці числа — їхні.';

  @override
  String get tutSignsS3 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одне з двох-трьох останніх чисел, і міркуйте далі; якщо дійдете до суперечності, викресліть це число.';

  @override
  String exSignsLess(Object cell, Object other, Object limit, Object values) {
    return '$cell менша за $other, а там щонайбільше $limit, тож у $cell не може бути $values.';
  }

  @override
  String exSignsMore(Object cell, Object other, Object limit, Object values) {
    return '$cell більша за $other, а там щонайменше $limit, тож у $cell не може бути $values.';
  }

  @override
  String exSignsBelowRow(Object cell, Object cells, Object row, Object values) {
    return '$cell менша за кожну з $cells, усі в рядку $row: їм потрібні різні числа, більші за неї, тож у $cell не може бути $values.';
  }

  @override
  String exSignsBelowCol(Object cell, Object cells, Object col, Object values) {
    return '$cell менша за кожну з $cells, усі в стовпці $col: їм потрібні різні числа, більші за неї, тож у $cell не може бути $values.';
  }

  @override
  String exSignsAboveRow(Object cell, Object cells, Object row, Object values) {
    return '$cell більша за кожну з $cells, усі в рядку $row: їм потрібні різні числа, менші за неї, тож у $cell не може бути $values.';
  }

  @override
  String exSignsAboveCol(Object cell, Object cells, Object col, Object values) {
    return '$cell більша за кожну з $cells, усі в стовпці $col: їм потрібні різні числа, менші за неї, тож у $cell не може бути $values.';
  }

  @override
  String get dotsName => 'Ґудзики';

  @override
  String get dotsTagline => 'Різниця в один, удвічі більше або зовсім без кружка';

  @override
  String get dotsRules =>
      '• Заповніть сітку числами від 1 до N (N — розмір сітки), кожне по одному разу в кожному рядку й стовпці.\n• Порожній кружок між двома сусідніми клітинками: їхні числа відрізняються на один, як 3 і 4.\n• Зафарбований кружок: одне число вдвічі більше за інше, як 3 і 6.\n• Кружок є в кожної такої пари, тож ВІДСУТНІЙ КРУЖОК — теж підказка: ці числа не відрізняються на один і не вдвічі більші одне за одне. Поруч із 4 без кружка ніколи не буде 2, 3, 5 чи 8.\n• 1 і 2 підходять під обидва правила, тож між ними може бути будь-який із двох кружків.\n• Кілька чисел можуть бути дані.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім числа. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get tutDots1 =>
      'Кожен рядок і стовпець містить 1–4 по разу. Порожній кружок між двома клітинками означає, що числа відрізняються на один: поруч із 3 це 2 або 4, але не 1. (Зафарбовані кружки — далі.) Заповніть порожні клітинки числами 1 і 2.';

  @override
  String get tutDots2 =>
      'Зафарбований кружок означає, що одне число вдвічі більше за інше. Поруч із 4 це 2 (або 8 на великому полі), але не 3. А порожній кружок поруч із 4 — це 3. Заповніть порожні клітинки числами 2 і 3.';

  @override
  String get tutDots3 =>
      'Це легко пропустити: відсутній кружок — теж підказка! Кружок є в кожної пари з різницею в один або вдвічі більшим числом, тож без нього немає ні того, ні того. Знайдіть порожні клітинки поруч з 1 без кружка між ними: для 2 потрібен був би кружок, отже, там 4. Видимі кружки це поле не розв\'язують, лише відсутні.';

  @override
  String get tutDots4 =>
      '1 і 2 відрізняються на один, і водночас 2 удвічі більше за 1, тож кружок між ними може бути порожнім або зафарбованим і не каже, де яке число. Нехай вирішать інші сусіди.';

  @override
  String get tutDots5 =>
      'Тепер ціле поле. Почніть із даних чисел і огляньте всі чотири боки кожного: де порожній кружок, де зафарбований, а де жодного? Зафарбовані кружки вибагливі: на цьому полі поруч із 5 їх не буває. Позначайте олівцем, що ще може бути в клітинці.';

  @override
  String get tutDotsS1 =>
      'Шукайте ланцюжки: три або більше клітинок одного рядка чи стовпця, з\'єднаних кружками. Усі їхні числа різні, тож два порожні кружки поспіль — це три числа, що йдуть за зростанням або спаданням, і середнє ніколи не 1 і не N. Два зафарбовані дають 1-2-4 або 2-4-8. Переберіть способи заповнити ланцюжок і викресліть те, чого немає в жодному.';

  @override
  String get tutDotsS2 =>
      'Відсутні кружки допомагають ще до того, як число відоме. Якщо в клітинці може бути лише 3 або 4, а до сусідньої кружка немає, то в сусідній не може бути 2, 3 чи 4: поруч і з 3, і з 4 кожне з них потребувало б кружка або повторювало б число. А коли дві клітинки рядка можуть містити лише ті самі два числа, ці числа — їхні.';

  @override
  String get tutDotsS3 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одне з двох-трьох останніх чисел, і йдіть за кружками та їх відсутністю довкола; якщо дійдете до суперечності, викресліть це число.';

  @override
  String exDotsHollowOne(Object cell, Object other, Object number, Object values) {
    return 'У $other стоїть $number, а кружок між нею і $cell порожній (різниця в один), тож у $cell не може бути $values.';
  }

  @override
  String exDotsHollowSome(Object cell, Object other, Object numbers, Object values) {
    return 'У $other може бути лише $numbers, а кружок між нею і $cell порожній (різниця в один), тож у $cell не може бути $values.';
  }

  @override
  String exDotsFilledOne(Object cell, Object other, Object number, Object values) {
    return 'У $other стоїть $number, а кружок між нею і $cell зафарбований (одне вдвічі більше за інше), тож у $cell не може бути $values.';
  }

  @override
  String exDotsFilledSome(Object cell, Object other, Object numbers, Object values) {
    return 'У $other може бути лише $numbers, а кружок між нею і $cell зафарбований (одне вдвічі більше за інше), тож у $cell не може бути $values.';
  }

  @override
  String exDotsFilledAny(Object cell, Object other, Object values) {
    return 'Кружок між $cell і $other зафарбований, тож одне число вдвічі більше за інше. У $cell не може бути $values: на цьому полі немає ні вдвічі більшого, ні вдвічі меншого числа.';
  }

  @override
  String exDotsNone(Object cell, Object other, Object number, Object values) {
    return 'У $other стоїть $number, а кружка між нею і $cell немає. Числа з різницею в один, удвічі більші чи менші потребували б кружка, тож у $cell не може бути $values.';
  }

  @override
  String exDotsBare(Object cell, Object other, Object numbers, Object values) {
    return 'Між $cell і $other немає кружка, а в $other може бути лише $numbers. У $cell не може бути $values: поруч із кожним із них був би потрібен кружок або число повторилося б.';
  }

  @override
  String exDotsRunRow(Object cell, Object cells, Object row, Object values) {
    return '$cells з\'єднані кружками в рядку $row, і всі їхні числа різні. Жоден спосіб заповнити їх не ставить $values у $cell.';
  }

  @override
  String exDotsRunCol(Object cell, Object cells, Object col, Object values) {
    return '$cells з\'єднані кружками в стовпці $col, і всі їхні числа різні. Жоден спосіб заповнити їх не ставить $values у $cell.';
  }

  @override
  String get soloName => 'Соло';

  @override
  String get soloTagline => 'Зафарбовуйте повтори, доки кожне число не залишиться одне';

  @override
  String get soloRules =>
      '• У кожній клітинці стоїть число. Зафарбуйте деякі з них так, щоб жодне число не повторювалося в рядку чи стовпці.\n• Зафарбовані клітинки ніколи не торкаються сторонами.\n• Решта клітинок утворює одну зв\'язну область.\n• Зафарбовувати можна лише число, яке ще видно незафарбованим десь у його рядку чи стовпці.\n\nТоркніться клітинки, щоб перебрати: зафарбовано → обведено (ваша позначка «залишається») → порожньо. Довге натискання / правий клік — у зворотному порядку. Кружечки необов\'язкові: головоломку розв\'язано, щойно потрібні числа зафарбовано.';

  @override
  String get tutSolo1 =>
      'Зафарбуйте числа так, щоб жодне не повторювалося в рядку чи стовпці. Зафарбовані клітинки не торкаються сторонами, а решта залишається одним цілим. Зафарбовуйте лише числа, що повторюються. Торкніться клітинки, щоб зафарбувати її.';

  @override
  String get tutSolo2 =>
      'Зафарбовані клітинки не торкаються, тож числа поруч із зафарбованою залишаються. Верхню ліву 1 зафарбовано: торкніться позначених чисел двічі, щоб обвести їх (ваша позначка, що вони залишаються), а потім розв\'яжіть поле до кінця.';

  @override
  String get tutSolo3 =>
      'Два однакові числа через одну клітинку: одне з них зафарбоване, і будь-яке з них торкалося б середньої клітинки, тож середнє число залишається. Обведіть позначену 1, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutSolo4 =>
      'Решта клітинок має бути одним цілим. Щойно 1 поруч із верхньою лівою 1 зафарбовано, 2 під нею — єдиний вихід із кутка, тож вона залишається. Розв\'яжіть поле до кінця.';

  @override
  String get tutSolo5 =>
      'Тепер справжнє поле. Почніть із чисел, які трапляються у своєму рядку й стовпці лише раз, і з однакових чисел, що стоять близько.';

  @override
  String get tutSoloS1 =>
      'Два однакові числа поруч не можуть обидва бути зафарбовані, тож одне з них залишається, а всі інші такі самі числа в їхньому рядку чи стовпці зафарбовуються. У верхньому рядку дві 4 стоять поруч: зафарбуйте позначену 4.';

  @override
  String get tutSoloS2 =>
      'Тримайте решту клітинок одним цілим: якщо зафарбування клітинки розрізало б їх надвоє, і з обох боків є числа, що залишаються, ця клітинка залишається. Стежте за зафарбованими клітинками, що вишиковуються по діагоналі до краю.';

  @override
  String get tutSoloS3 =>
      'Складне поле. Коли застрягли, зафарбуйте число й простежте наслідки: якщо в одній лінії залишаться два однакові числа або якісь клітинки відріжуться, це число залишається.';

  @override
  String exSoloSupposeShade(Object cell) {
    return 'Припустімо, $cell зафарбовано.';
  }

  @override
  String exSoloSupposeKeep(Object cell) {
    return 'Припустімо, $cell залишається.';
  }

  @override
  String exSoloRefutedShade(Object cell) {
    return '$cell залишається: якщо зафарбувати, виникне суперечність.';
  }

  @override
  String exSoloRefutedKeep(Object cell) {
    return '$cell зафарбовано: якщо залишити, виникне суперечність.';
  }

  @override
  String exSoloUnique(Object cell, int digit) {
    return '$cell залишається: її $digit більше ніде не трапляється в рядку чи стовпці.';
  }

  @override
  String exSoloLastCopy(Object cell, int digit) {
    return '$cell залишається: усі інші $digit у її рядку й стовпці зафарбовано, а зафарбоване число має десь лишатися видимим.';
  }

  @override
  String exSoloTwiceRow(Object cell, Object other, int digit, Object row) {
    return '$cell зафарбовано: $digit у $other залишається в рядку $row.';
  }

  @override
  String exSoloTwiceCol(Object cell, Object other, int digit, Object col) {
    return '$cell зафарбовано: $digit у $other залишається в стовпці $col.';
  }

  @override
  String exSoloTouch(Object cell, Object other) {
    return '$cell залишається: вона торкається зафарбованої $other.';
  }

  @override
  String exSoloShows(Object cell, Object other, int digit) {
    return '$cell залишається: $other зафарбовано, а її $digit має лишатися видимим у рядку чи стовпці.';
  }

  @override
  String exSoloBetween(Object cell, Object a, Object b, int digit) {
    return '$cell залишається: одне з чисел $digit у $a і $b зафарбоване, а обидва її торкаються.';
  }

  @override
  String exSoloPair(Object cell, Object a, Object b, int digit) {
    return '$cell зафарбовано: числа $digit у $a і $b стоять поруч, тож одне з них залишається.';
  }

  @override
  String exSoloWalled(Object cell, Object other) {
    return '$cell залишається: це останній вихід для $other.';
  }

  @override
  String exSoloCut(Object cell) {
    return '$cell залишається: якщо її зафарбувати, решта клітинок розпадеться надвоє.';
  }

  @override
  String exSoloFailTwice(Object a, Object b, int digit) {
    return 'Але тоді $a і $b обидві залишають $digit в одній лінії.';
  }

  @override
  String exSoloFailTouch(Object a, Object b) {
    return 'Але тоді зафарбовані $a і $b торкаються.';
  }

  @override
  String exSoloFailLonely(Object a, int digit) {
    return 'Але тоді $digit у $a зафарбовано, і воно більше ніде не видно в рядку чи стовпці.';
  }

  @override
  String exSoloFailWalled(Object a) {
    return 'Але тоді $a замкнено.';
  }

  @override
  String exSoloFailApart(Object a, Object b) {
    return 'Але тоді $a і $b відрізано одна від одної.';
  }

  @override
  String get dominoName => 'Доміно';

  @override
  String get dominoTagline => 'Знайдіть, де лежить кожна кісточка набору';

  @override
  String get dominoRules =>
      '• Поле — це повний набір доміно зі стертими контурами: кожна пара чисел, від 0–0 до найбільшого дубля, є рівно на одній кісточці.\n• Розбийте поле на кісточки з двох сусідніх клітинок так, щоб кожна пара трапилася один раз.\n\nТоркніться лінії між двома клітинками, щоб з\'єднати їх у кісточку; ще раз — хрестик (ваша позначка «тут кісточки немає»), і ще раз — очистити. Проведіть пальцем по клітинках, щоб викласти кісточки вздовж шляху. Нова кісточка забирає свої клітинки в кісточок, які їх мали.';

  @override
  String get tutDomino1 =>
      'Поле — це набір доміно зі стертими контурами, і кожна пара чисел є рівно на одній кісточці. У цьому маленькому наборі є 0–0, 0–1 і 1–1. З\'єднайте дві сусідні клітинки, торкнувшись лінії між ними, або проведіть від однієї клітинки до іншої.';

  @override
  String get tutDomino2 =>
      'Пара чисел, що стоїть поруч лише в одному місці, мусить бути там кісточкою. Позначені 0 і 0 — єдині два нулі поруч: з\'єднайте їх, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutDomino3 =>
      'Кожна клітинка належить кісточці. 2–2 вже лежить, тож у позначеного 0 залишився лише один сусід для пари. З\'єднайте їх, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutDomino4 =>
      'Кожна пара використовується один раз. Кісточка 2–3 вже лежить, тож дві інші 2–3 у верхньому куті не можуть бути кісточками: торкніться лінії між кожною з них двічі, щоб поставити хрестик. Потім подивіться, який сусід лишився в кутової 2, і розв\'яжіть поле до кінця.';

  @override
  String get tutDomino5 =>
      'Тепер справжнє поле. Почніть із пар, які поміщаються лише в одному місці, і з клітинок, у яких лишився один сусід. Закреслюйте інші місця кожної пари, яку ви поклали.';

  @override
  String get tutDominoS1 =>
      'Коли всі місця, що лишилися для пари, накривають одну клітинку, ця клітинка належить цій парі й не може стати в пару з іншим сусідом. Усі місця, що лишилися для 3–3, накривають позначену клітинку: закресліть її інших сусідів, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutDominoS2 =>
      'Коли всі кісточки, до яких може належати клітинка, — це одна й та сама пара, ця пара лежить біля цієї клітинки, тож закресліть її місця деінде. Позначена 3 може бути лише в 1–3, так чи інакше: закресліть інші 1–3.';

  @override
  String get tutDominoS3 =>
      'Складне поле. Стежте за відкритими клітинками, замкненими в групу з непарної кількості: кісточки не можуть її заповнити. Коли застрягли, спробуйте кісточку й простежте наслідки: якщо для клітинки чи пари не лишається місця або з\'являється непарна група, ця кісточка хибна.';

  @override
  String exDominoOnlySpot(Object a, Object b, Object link) {
    return '$a–$b поміщається лише на $link, тож це кісточка.';
  }

  @override
  String exDominoOnlyWay(Object cell, Object link) {
    return 'У $cell лишився один сусід для пари, тож $link — кісточка.';
  }

  @override
  String exDominoCovered(Object cell, Object link) {
    return '$cell уже в кісточці, тож $link — не кісточка.';
  }

  @override
  String exDominoUsed(Object a, Object b, Object placed, Object link) {
    return '$a–$b лежить на $placed, тож $link — не кісточка.';
  }

  @override
  String exDominoPairAtCell(Object a, Object b, Object cell, Object link) {
    return 'Усі місця, що лишилися для $a–$b, накривають $cell, тож $cell належить їй, а $link — не кісточка.';
  }

  @override
  String exDominoCellOnePair(Object a, Object b, Object cell, Object link) {
    return '$cell може бути лише в $a–$b, тож ця кісточка лежить біля $cell, а $link — не вона.';
  }

  @override
  String exDominoFailCell(Object cell) {
    return 'Але тоді жодна кісточка не накриє $cell.';
  }

  @override
  String exDominoFailPair(Object a, Object b) {
    return 'Але тоді для $a–$b не лишається місця.';
  }

  @override
  String exDominoFailCellTwice(Object cell) {
    return 'Але тоді $cell опиняється у двох кісточках.';
  }

  @override
  String exDominoFailPairTwice(Object a, Object b) {
    return 'Але тоді $a–$b лежить двічі.';
  }

  @override
  String exDominoFailOdd(Object cell, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинок',
      one: '$count клітинки',
    );
    return 'Але тоді відкриті клітинки разом із $cell замкнені в групу з $_temp0 — непарної кількості, яку кісточки не заповнять.';
  }

  @override
  String exDominoSupposeLine(Object link) {
    return 'Припустімо, що $link — кісточка.';
  }

  @override
  String exDominoSupposeCross(Object link) {
    return 'Припустімо, що $link — не кісточка.';
  }

  @override
  String exDominoRefutedLine(Object link) {
    return '$link — не кісточка: інакше виходить суперечність.';
  }

  @override
  String exDominoRefutedCross(Object link) {
    return '$link — кісточка: без неї виходить суперечність.';
  }

  @override
  String get tagShips => 'кораблі, човни, флот, море, морський бій, приховані';

  @override
  String get fleetName => 'Флот';

  @override
  String get fleetTagline => 'Знайдіть приховані кораблі за числами по краях';

  @override
  String get fleetRules =>
      '• У сітці сховався флот; які кораблі в нього входять, показано під сіткою. Кожен корабель — пряма лінія клітинок, горизонтальна або вертикальна.\n• Кораблі ніколи не торкаються один одного, навіть по діагоналі.\n• Числа поза сіткою показують, скільки клітинок кораблів у кожному рядку й стовпці.\n• Деякі клітинки показано з самого початку: вода або частина корабля. Заокруглений край показує, де корабель закінчується, квадратна частина стоїть посередині корабля, а кругла — це цілий корабель з однієї клітинки.\n\nТоркніться клітинки, щоб перемикати: корабель → вода (ваша позначка «тут корабля нема») → порожньо. Правий клік перемикає назад. Проведіть по клітинках, щоб позначити їх усі разом. Довге натискання ставить воду на всі клітинки, де розставлені кораблі не лишають місця для іншого. Вода необов’язкова: головоломку розв’язано, щойно всі кораблі на місці. Знайдені кораблі бліднуть у списку під сіткою, коли вода або край закривають їх з усіх боків.';

  @override
  String get tutFleet1 =>
      'У сітці сховався флот, а список під нею показує його кораблі. Числа ззовні показують, скільки клітинок кораблів у кожному рядку й стовпці. Тут флот — три кораблі з однієї клітинки. Торкніться клітинки, щоб поставити корабель, ще раз — щоб поставити воду.';

  @override
  String get tutFleet2 =>
      'Кораблі — прямі лінії клітинок, і вони ніколи не торкаються, навіть по діагоналі. Нижньому рядку потрібні дві клітинки кораблів, але у флоті немає корабля з двох клітинок, тож це два окремі кораблі з проміжком між ними. Завершіть поле.';

  @override
  String get tutFleet3 =>
      'Деякі частини показано з початку. Заокруглений край означає, що корабель продовжується в інший бік: частина в куті заокруглена зверху, тож клітинка під нею теж корабель. Завершіть поле.';

  @override
  String get tutFleet4 =>
      'Тепер справжнє поле. Почніть із рядків і стовпців, де число нуль або повне, ставте воду навколо відомих кораблів і стежте, яких кораблів ще бракує.';

  @override
  String get tutFleetS1 =>
      'Шукайте, де ще вміщаються кораблі, яких бракує. Клітинка, через яку не пройде жоден такий корабель, — вода, а якщо найдовшому кораблю лишилося мало місць, спільні для всіх них клітинки — корабель. Рахуйте місця в рядках і стовпцях, де він ще вміщається.';

  @override
  String get tutFleetS2 =>
      'Складне поле: деякі числа приховано. Коли застрягнете, припустіть, що клітинка — корабель, і йдіть далі: якщо рядок переповнюється, кораблі торкаються або кораблю ніде стати, там вода.';

  @override
  String exFleetSupposeShip(Object cell) {
    return 'Припустімо, $cell — частина корабля.';
  }

  @override
  String exFleetSupposeWater(Object cell) {
    return 'Припустімо, у $cell вода.';
  }

  @override
  String exFleetRefutedShip(Object cell) {
    return 'У $cell вода: корабель там призводить до суперечності.';
  }

  @override
  String exFleetRefutedWater(Object cell) {
    return '$cell — частина корабля: вода там призводить до суперечності.';
  }

  @override
  String exFleetPieceShip(Object cell, Object other) {
    return '$cell — частина корабля: частина в $other продовжується в цей бік.';
  }

  @override
  String exFleetPieceWater(Object cell, Object other) {
    return 'У $cell вода: частина в $other закінчується з цього боку.';
  }

  @override
  String exFleetMiddle(Object cell, Object other) {
    return '$cell — частина корабля: середня частина в $other не може йти в інший бік.';
  }

  @override
  String exFleetDiagonal(Object cell, Object other) {
    return 'У $cell вода: вона по діагоналі торкається корабля в $other.';
  }

  @override
  String exFleetRowDone(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'є всі $count клітинки кораблів',
      many: 'є всі $count клітинок кораблів',
      few: 'є всі $count клітинки кораблів',
      one: 'є його клітинка корабля',
    );
    return 'У $cell вода: у рядку $row уже $_temp0.';
  }

  @override
  String exFleetColDone(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'є всі $count клітинки кораблів',
      many: 'є всі $count клітинок кораблів',
      few: 'є всі $count клітинки кораблів',
      one: 'є його клітинка корабля',
    );
    return 'У $cell вода: у стовпці $col уже $_temp0.';
  }

  @override
  String exFleetRowNeed(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки кораблів',
      many: '$count клітинок кораблів',
      few: '$count клітинки кораблів',
      one: 'одну клітинку корабля',
    );
    return '$cell — частина корабля: рядку $row потрібно $_temp0, і саме стільки клітинок лишилося.';
  }

  @override
  String exFleetColNeed(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки кораблів',
      many: '$count клітинок кораблів',
      few: '$count клітинки кораблів',
      one: 'одну клітинку корабля',
    );
    return '$cell — частина корабля: стовпцю $col потрібно $_temp0, і саме стільки клітинок лишилося.';
  }

  @override
  String exFleetAllFound(Object cell) {
    return 'У $cell вода: усі кораблі флоту знайдено.';
  }

  @override
  String exFleetLongest(Object cell, Object other, int length) {
    return 'У $cell вода: корабель у $other уже має довжину $length, як найдовший із тих, яких бракує.';
  }

  @override
  String exFleetTooLong(Object cell, int length) {
    return 'У $cell вода: корабель там був би довший за $length, довжину найдовшого з тих, яких бракує.';
  }

  @override
  String exFleetNoFit(Object cell) {
    return 'У $cell вода: через неї не проходить жоден із кораблів, яких бракує.';
  }

  @override
  String exFleetExtend(Object cell, Object other) {
    return '$cell — частина корабля: кожен корабель, що вміщається через $other, накриває її.';
  }

  @override
  String exFleetMustCover(Object cell, int length) {
    return '$cell — частина корабля: кожне місце, що лишилося для корабля довжиною $length, накриває її.';
  }

  @override
  String exFleetOnlySpots(Object cell, int length) {
    return '$cell — частина корабля: кораблям довжиною $length лишилося рівно стільки місць, скільки треба.';
  }

  @override
  String exFleetFailTouch(Object a, Object b) {
    return 'Але тоді кораблі в $a і $b торкаються.';
  }

  @override
  String exFleetFailRowMany(Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки кораблів',
      many: '$count клітинок кораблів',
      few: '$count клітинки кораблів',
      one: 'одна клітинка корабля',
    );
    return 'Але тоді в рядку $row більше ніж $_temp0.';
  }

  @override
  String exFleetFailColMany(Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки кораблів',
      many: '$count клітинок кораблів',
      few: '$count клітинки кораблів',
      one: 'одна клітинка корабля',
    );
    return 'Але тоді в стовпці $col більше ніж $_temp0.';
  }

  @override
  String exFleetFailRowFew(Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'свої $count клітинки кораблів',
      many: 'свої $count клітинок кораблів',
      few: 'свої $count клітинки кораблів',
      one: 'свою клітинку корабля',
    );
    return 'Але тоді рядок $row не може отримати $_temp0.';
  }

  @override
  String exFleetFailColFew(Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'свої $count клітинки кораблів',
      many: 'свої $count клітинок кораблів',
      few: 'свої $count клітинки кораблів',
      one: 'свою клітинку корабля',
    );
    return 'Але тоді стовпець $col не може отримати $_temp0.';
  }

  @override
  String exFleetFailPiece(Object a) {
    return 'Але тоді частина в $a не підходить.';
  }

  @override
  String exFleetFailLong(Object a, int length) {
    return 'Але тоді корабель у $a довший за $length, найдовший із тих, яких бракує.';
  }

  @override
  String exFleetFailFleet(int length) {
    return 'Але тоді кораблів довжиною $length забагато.';
  }

  @override
  String exFleetFailNoRoom(int length) {
    return 'Але тоді всі кораблі довжиною $length не вміщаються.';
  }

  @override
  String exFleetFailStray(Object a) {
    return 'Але тоді клітинка корабля $a не може належати жодному кораблю, якого бракує.';
  }

  @override
  String get tagWater => 'вода, наповнити, рідина, налити, рівень, резервуар, басейн, бак';

  @override
  String get basinsName => 'Басейни';

  @override
  String get basinsTagline => 'Наповніть басейни рівною водою за числами по краях';

  @override
  String get basinsRules =>
      '• Сітку поділено на басейни. Наповніть деякі клітинки водою.\n• Вода осідає: у кожному басейні вона заповнює його знизу до одного рівня, однакового по всьому басейну. Кожна клітинка басейну на цій висоті чи нижче — з водою, кожна вище — суха. Басейн може лишитися порожнім або наповнитися доверху.\n• Числа ззовні показують, скільки клітинок з водою в кожному рядку й стовпці.\n\nТоркніться клітинки, щоб перебрати: вода → суха (ваша позначка) → порожня. Правий клік перебирає назад. Проведіть по клітинках, щоб наповнити їх усі разом. Довге натискання дає воді осісти: заповнює кожну клітинку басейну нижче вашої води й позначає сухими клітинки над вашими сухими позначками та в рядках і стовпцях, де вже вся вода. Сухі позначки необов\'язкові: головоломку розв\'язано, щойно вся вода на місці.';

  @override
  String get tutBasins1 =>
      'Сітку поділено на басейни, і вода в кожному осідає знизу вгору. Числа ззовні показують, скільки клітинок з водою в кожному рядку й стовпці. У стовпці A їх 2, тож його басейн заповнює дві найнижчі клітинки. Торкніться клітинки, щоб налити в неї воду, ще раз — щоб позначити її сухою.';

  @override
  String get tutBasins2 =>
      'Вода лежить рівно по всьому басейну: якщо в одній клітинці басейну є вода, то вона є й у кожній його клітинці на тій самій висоті чи нижче. Рядку 2 потрібна лише одна клітинка з водою, тож широкий басейн не може сягнути так високо. Завершіть поле.';

  @override
  String get tutBasins3 =>
      'Думайте наперед: вода в клітинці заповнює все під нею в її басейні. Коли нижній рядок заповнено, стовпцю A потрібна ще лише одна клітинка з водою, а вода у верхній клітинці заповнила б дві. Тож верхня клітинка лишається сухою. Завершіть поле.';

  @override
  String get tutBasins4 =>
      'Тепер справжнє поле. Почніть з порожніх або повних рядків і стовпців, дайте воді осісти, а перш ніж наповнити клітинку, порахуйте, скільки води вона потягне за собою.';

  @override
  String get tutBasinsS1 =>
      'Вода в рядку йде шматками: клітинки одного басейну в цьому рядку наповнюються разом. Коли до числа рядка дають у сумі лише деякі набори шматків, шматок, що є в усіх них, — з водою, а шматок, якого немає в жодному, — сухий.';

  @override
  String get tutBasinsS2 =>
      'Спробуйте кожен рівень води в басейні, від порожнього до повного, проти чисел рядків і стовпців, яких він торкається. Клітинки, однакові в кожному рівні, що підходить, визначено.';

  @override
  String get tutBasinsS3 =>
      'Складне поле: деякі числа приховано. Коли застрягли, припустіть, що в клітинці є вода, і дайте їй осісти: якщо рядок чи стовпець переповниться або не досягне свого числа, ця клітинка суха.';

  @override
  String exBasinsSupposeWater(Object cell) {
    return 'Припустімо, що в $cell є вода.';
  }

  @override
  String exBasinsSupposeDry(Object cell) {
    return 'Припустімо, що $cell суха.';
  }

  @override
  String exBasinsRefutedWater(Object cell) {
    return '$cell суха: вода там веде до суперечності.';
  }

  @override
  String exBasinsRefutedDry(Object cell) {
    return 'У $cell вода: якщо лишити її сухою, буде суперечність.';
  }

  @override
  String exBasinsWaterBelow(Object cell, Object other) {
    return 'У $cell вода: вода в $other заповнює басейн до цієї висоти.';
  }

  @override
  String exBasinsDryAbove(Object cell, Object other) {
    return '$cell суха: $other в тому самому басейні суха, тож вода нижче.';
  }

  @override
  String exBasinsRowDone(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'є всі $count клітинки з водою',
      many: 'є всі $count клітинок з водою',
      few: 'є всі $count клітинки з водою',
      one: 'є його клітинка з водою',
    );
    return '$cell суха: у рядку $row уже $_temp0.';
  }

  @override
  String exBasinsColDone(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'є всі $count клітинки з водою',
      many: 'є всі $count клітинок з водою',
      few: 'є всі $count клітинки з водою',
      one: 'є його клітинка з водою',
    );
    return '$cell суха: у стовпці $col уже $_temp0.';
  }

  @override
  String exBasinsRowNeed(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки з водою',
      many: '$count клітинок з водою',
      few: '$count клітинки з водою',
      one: 'одну клітинку з водою',
    );
    return 'У $cell вода: рядку $row потрібно $_temp0, і стільки клітинок і лишилося.';
  }

  @override
  String exBasinsColNeed(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки з водою',
      many: '$count клітинок з водою',
      few: '$count клітинки з водою',
      one: 'одну клітинку з водою',
    );
    return 'У $cell вода: стовпцю $col потрібно $_temp0, і стільки клітинок і лишилося.';
  }

  @override
  String exBasinsTooMuchRow(Object cell, Object row, int count, int need) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: 'одну клітинку',
    );
    String _temp1 = intl.Intl.pluralLogic(
      need,
      locale: localeName,
      other: 'йому потрібно ще лише $need',
      many: 'йому потрібно ще лише $need',
      few: 'йому потрібно ще лише $need',
      one: 'йому потрібна ще лише одна',
      zero: 'він уже має всю свою воду',
    );
    return '$cell суха: вода там заповнила б $_temp0 рядка $row, а $_temp1.';
  }

  @override
  String exBasinsTooMuchCol(Object cell, Object col, int count, int need) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: 'одну клітинку',
    );
    String _temp1 = intl.Intl.pluralLogic(
      need,
      locale: localeName,
      other: 'йому потрібно ще лише $need',
      many: 'йому потрібно ще лише $need',
      few: 'йому потрібно ще лише $need',
      one: 'йому потрібна ще лише одна',
      zero: 'він уже має всю свою воду',
    );
    return '$cell суха: вода там заповнила б $_temp0 стовпця $col, а $_temp1.';
  }

  @override
  String exBasinsTooLittleRow(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: 'одну клітинку',
    );
    return 'У $cell вода: суха, вона лишила б сухими $_temp0 рядка $row, і рядок уже не досяг би свого числа.';
  }

  @override
  String exBasinsTooLittleCol(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: 'одну клітинку',
    );
    return 'У $cell вода: суха, вона лишила б сухими $_temp0 стовпця $col, і стовпець уже не досяг би свого числа.';
  }

  @override
  String exBasinsWaysWater(Object cell, Object row, int count) {
    return 'У $cell вода: кожен спосіб скласти $count у рядку $row зі шматків його басейнів потребує цього шматка.';
  }

  @override
  String exBasinsWaysDry(Object cell, Object row, int count) {
    return '$cell суха: жоден спосіб скласти $count у рядку $row зі шматків його басейнів не використовує цей шматок.';
  }

  @override
  String exBasinsLevelsWater(Object cell) {
    return 'У $cell вода: кожен рівень води в її басейні, за якого вона суха, порушує число рядка чи стовпця.';
  }

  @override
  String exBasinsLevelsDry(Object cell) {
    return '$cell суха: кожен рівень води в її басейні, що сягає її, порушує число рядка чи стовпця.';
  }

  @override
  String exBasinsFailLevel(Object wet, Object dry) {
    return 'Але тоді в $wet вода, а $dry, на тій самій висоті чи нижче в тому самому басейні, суха.';
  }

  @override
  String exBasinsFailRowMany(Object row, int count) {
    return 'Але тоді в рядку $row більше ніж $count клітинок з водою.';
  }

  @override
  String exBasinsFailColMany(Object col, int count) {
    return 'Але тоді в стовпці $col більше ніж $count клітинок з водою.';
  }

  @override
  String exBasinsFailRowFew(Object row, int count) {
    return 'Але тоді рядок $row уже не набере $count клітинок з водою.';
  }

  @override
  String exBasinsFailColFew(Object col, int count) {
    return 'Але тоді стовпець $col уже не набере $count клітинок з водою.';
  }

  @override
  String exBasinsFailWays(Object row, int count) {
    return 'Але тоді жоден набір шматків басейнів у рядку $row не дає в сумі $count.';
  }

  @override
  String exBasinsFailLevels(Object cell) {
    return 'Але тоді жоден рівень води в басейні з $cell не підходить до чисел.';
  }

  @override
  String recallGoalRounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раунду',
      many: '$count раундів',
      few: '$count раунди',
      one: '$count раунд',
    );
    return '$_temp0';
  }

  @override
  String get recallGoalRoundsHint => 'Зіграйте задану кількість раундів і наберіть якомога більше очок.';

  @override
  String recallGoalLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count життя',
      many: '$count життів',
      few: '$count життя',
      one: '$count життя',
    );
    return '$_temp0';
  }

  @override
  String recallGoalLivesHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count разу',
      many: '$count разів',
      few: '$count рази',
      one: '$count раз',
    );
    return 'Грайте, доки не помилитеся $_temp0, і бийте свій рекорд.';
  }

  @override
  String recallRound(int round, int count) {
    return 'Раунд $round/$count';
  }

  @override
  String get recallReady => 'Готово';

  @override
  String get recallStart => 'Торкніться, щоб почати';

  @override
  String get recallWatch => 'Запам\'ятовуйте…';

  @override
  String recallRight(int points) {
    return 'Правильно! +$points';
  }

  @override
  String get recallMissed => 'Помилка';

  @override
  String recallRoundsRight(int correct, int count) {
    return 'Правильно: $correct з $count раундів';
  }

  @override
  String get tagMemory => 'пам\'ять, запам\'ятати, згадати, тренування мозку, концентрація, увага';

  @override
  String get glimpseName => 'Спалах';

  @override
  String get glimpseTagline => 'Клітинки на мить спалахують: торкніться їх усіх з пам\'яті';

  @override
  String get glimpseRules =>
      '• Кілька клітинок на мить спалахують і гаснуть. Торкніться кожної клітинки, що спалахнула, у будь-якому порядку.\n• Натисніть «Готово», щоб сховати їх раніше.\n• Дотик до клітинки, що не спалахувала, завершує раунд.\n• Правильний раунд дає по очку за клітинку, і наступний засвічує на одну клітинку більше. Після помилки — на одну менше.\n\nЦілі\n• Раунди: зіграйте 10 раундів на рекорд.\n• Життя: грайте до третьої помилки.\n\nСкладність задає, скільки клітинок засвічує перший раунд і як довго вони світяться.';

  @override
  String get glimpsePrompt => 'Торкніться всіх клітинок, що спалахнули';

  @override
  String get tutGlimpse1 =>
      'Торкніться поля, щоб почати. Три клітинки на мить спалахнуть: запам\'ятайте їх, а коли вони згаснуть, торкніться всіх трьох.';

  @override
  String get tutGlimpse2 =>
      'Натисніть «Готово», щойно запам\'ятаєте клітинки, щоб сховати їх раніше. Дотик до клітинки, що не спалахувала, завершує раунд; тут він тоді грається ще раз. Пройдіть обидва раунди.';

  @override
  String get tutGlimpse3 =>
      'Справжнє поле: кожен правильний раунд засвічує наступного разу на одну клітинку більше, а помилка — на одну менше. Пройдіть 3 раунди.';

  @override
  String get famMemory => 'Пам\'ять';

  @override
  String get famMemoryAbout =>
      'Придивіться, а тоді відповідайте з пам\'яті. Кожен правильний раунд ускладнює наступний';

  @override
  String get vanishName => 'Невидимки';

  @override
  String get vanishTagline => 'Торкніться 1, і числа сховаються: решту торкайтеся по порядку з пам\'яті';

  @override
  String get vanishRules =>
      '• На полі з\'являються числа від 1. Не поспішайте: вони видні, доки ви не торкнетеся 1.\n• Щойно ви торкнетеся 1, решта чисел ховається. Торкайтеся їхніх клітинок по порядку: 2, 3, 4…\n• Дотик до не тієї клітинки завершує раунд.\n• Правильний раунд дає по очку за число, і наступний показує на одне число більше. Після помилки — на одне менше.\n\nЦілі\n• Раунди: зіграйте 10 раундів на рекорд.\n• Життя: грайте до третьої помилки.\n\nСкладність задає, скільки чисел показує перший раунд.';

  @override
  String get vanishWatch => 'Торкніться 1, коли будете готові';

  @override
  String get vanishPrompt => 'Торкайтеся чисел по порядку';

  @override
  String get tutVanish1 =>
      'Торкніться поля, щоб почати. З\'являться числа: торкніться 1, і решта сховається. Потім торкніться місць, де були 2 і 3.';

  @override
  String get tutVanish2 =>
      'Дивіться скільки завгодно: числа видні, доки ви не торкнетеся 1. Дотик до не тієї клітинки завершує раунд; тут він тоді грається ще раз. Пройдіть обидва раунди.';

  @override
  String get tutVanish3 =>
      'Справжнє поле: кожен правильний раунд наступного разу показує на одне число більше, а помилка — на одне менше. Пройдіть 3 раунди.';

  @override
  String get hopperName => 'Стрибунець';

  @override
  String get hopperTagline => 'Стежте, як жабка стрибає з листка на листок, і повторіть її стрибки';

  @override
  String get hopperRules =>
      '• Жабка стрибає з листка на листок, по одному стрибку. Коли вона зупиниться, торкніться листків, на які вона стрибала, у тому самому порядку.\n• Листок може трапитися кілька разів: торкайтеся його щоразу.\n• Неправильний дотик завершує раунд.\n• Правильний раунд дає по очку за стрибок, і в наступному на один стрибок більше. Після помилки — на один менше.\n\nПорядок\n• Так само: від першого стрибка до останнього.\n• Навпаки: від останнього стрибка до першого.\n\nЦілі\n• Раунди: зіграйте 10 раундів на рекорд.\n• Життя: грайте до третьої помилки.\n\nСкладність задає, скільки стрибків у першому раунді і як швидко стрибає жабка.';

  @override
  String get hopperOrder => 'Порядок';

  @override
  String get hopperForward => 'Так само';

  @override
  String get hopperForwardHint => 'Торкайтеся листків у тому порядку, у якому стрибала жабка.';

  @override
  String get hopperReverse => 'Навпаки';

  @override
  String get hopperReverseHint => 'Торкайтеся листків від останнього стрибка жабки до першого.';

  @override
  String get hopperWatch => 'Стежте за жабкою…';

  @override
  String get hopperPrompt => 'Торкайтеся листків по порядку';

  @override
  String get hopperPromptReverse => 'Торкайтеся листків навпаки, з останнього стрибка';

  @override
  String get tutHopper1 =>
      'Торкніться поля, щоб почати. Жабка стрибає з листка на листок. Коли вона зупиниться, торкніться листків, на які вона стрибала, у тому самому порядку.';

  @override
  String get tutHopper2 =>
      'Листок може трапитися кілька разів: торкайтеся його щоразу. Неправильний дотик завершує раунд; тут він тоді грається ще раз. Пройдіть обидва раунди.';

  @override
  String get tutHopper3 =>
      'З варіантом «Навпаки» торкайтеся тих самих листків від останнього стрибка до першого. Спробуйте раз.';

  @override
  String get tutHopper4 =>
      'Справжнє поле: кожен правильний раунд додає наступного разу один стрибок, а помилка забирає один. Пройдіть 3 раунди.';

  @override
  String get reboundName => 'Рикошет';

  @override
  String get reboundTagline => 'Запам\'ятайте відбивачі й скажіть, де вилетить м\'ячик';

  @override
  String get reboundRules =>
      '• На полі стоять відбивачі, а біля стрілки на краю чекає м\'ячик. Запам\'ятайте відбивачі: за мить (або коли ви натиснете «Готово») вони сховаються.\n• М\'ячик котиться від стрілки, і кожен відбивач на його шляху повертає його на чверть оберту, куди той нахилений. Торкніться краю, де м\'ячик вилетить з поля.\n• Правильний раунд дає по очку за відбивач, і в наступному на один відбивач більше. Після помилки — на один менше.\n\nЦілі\n• Раунди: зіграйте 10 раундів на рекорд.\n• Життя: грайте до третьої помилки.\n\nСкладність задає, скільки відбивачів у першому раунді і як довго їх видно.';

  @override
  String get reboundPrompt => 'Торкніться краю, де м\'ячик вилетить з поля';

  @override
  String get tutRebound1 =>
      'Торкніться поля, щоб почати. М\'ячик котиться від стрілки й відбивається від відбивача, куди той нахилений. Запам\'ятайте його, а коли він сховається, торкніться краю, де м\'ячик вилетить.';

  @override
  String get tutRebound2 =>
      'М\'ячик може зустріти кілька відбивачів, а інші оминути. Натисніть «Готово», щойно запам\'ятаєте їх. Не той край завершує раунд; тут він тоді грається ще раз.';

  @override
  String get tutRebound3 =>
      'Справжнє поле: кожен правильний раунд додає наступного разу один відбивач, а помилка забирає один. Пройдіть 3 раунди.';

  @override
  String get pebblesName => 'Камінці';

  @override
  String get pebblesTagline => 'Два види каменів, кожен вид — одним цілим';

  @override
  String get pebblesRules =>
      '• Покладіть у кожну клітинку камінь: суцільний або порожнистий.\n• Усі суцільні камені утворюють одну групу, з\'єднану сторонами, і так само всі порожнисті.\n• Жоден квадрат 2×2 не містить чотирьох каменів одного виду.\n• Деякі камені показано від початку.\n\nТоркніться клітинки, щоб перебрати: суцільний → порожнистий → порожньо. Довге натискання / правий клік — у зворотному порядку. Проведіть по клітинках, щоб покласти в усі той самий камінь. Сусідні камені одного виду намальовано з\'єднаними, тож групи видно.';

  @override
  String get tutPebbles1 =>
      'Покладіть камінь у кожну клітинку. Усі суцільні камені мають утворити одну групу, з\'єднану сторонами, і так само всі порожнисті. Торкніться порожньої клітинки раз для суцільного каменя, двічі — для порожнистого. Заповніть це поле.';

  @override
  String get tutPebbles2 =>
      'Жоден квадрат 2×2 не може містити чотирьох каменів одного виду. У позначеному квадраті вже три порожнисті камені, тож в останню клітинку йде суцільний. Розв\'яжіть поле до кінця так само.';

  @override
  String get tutPebbles3 =>
      'Кожна група має дістатися решти свого виду. Порожнистий камінь у куті замкнений з усіх боків, крім одного, тож у ту клітинку теж іде порожнистий. Ведіть порожнисті камені, доки вони не зустрінуться з рештою.';

  @override
  String get tutPebbles4 =>
      'У клітинці, оточеній суцільними каменями, не може бути порожнистого: його було б відрізано від інших порожнистих. І навпаки так само. Заповніть позначену клітинку, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutPebbles5 =>
      'Тепер справжнє поле. Шукайте квадрати з трьома однаковими каменями і групи, в яких лише один вихід.';

  @override
  String get tutPebblesS1 =>
      'Якщо йти по краю поля, суцільні камені утворюють одну неперервну смугу, а порожнисті — іншу: якби край змінював вид чотири рази, двом групам довелося б перетнутися. В A1 і D4 суцільні камені, а в C4 порожнистий, тож край від A1 угорі й донизу до D4 увесь суцільний.';

  @override
  String get tutPebblesS2 =>
      'Квадрат 2×2 ніколи не чергується, із суцільними каменями на одній діагоналі й порожнистими на іншій: суцільна пара могла б зустрітися, лише обійшовши один із порожнистих каменів і відрізавши його. Тож коли на одній діагоналі два однакові камені, а на іншій один камінь іншого виду, остання клітинка такого ж виду, як діагональ.';

  @override
  String get tutPebblesS3 =>
      'Деякі клітинки тримають вид разом: якби таку клітинку зайняв інший вид, камені з обох її боків уже не змогли б зустрітися. Така клітинка отримує вид, який вона тримає разом. Шукайте вузькі проходи між групами.';

  @override
  String exPebblesBlock(Object cell, Object stone, Object other) {
    return 'У $cell — $stone: решта його квадрата 2×2 — $other, а квадрат ніколи не містить чотирьох однакових.';
  }

  @override
  String exPebblesEnclosed(Object cell, Object stone, Object other) {
    return 'У $cell — $stone: клітинку оточують $stone, тож $other там було б відрізано від решти свого виду.';
  }

  @override
  String exPebblesExit(Object cell, Object stone, Object group) {
    return 'У $cell — $stone: це єдиний вихід для групи в $group.';
  }

  @override
  String exPebblesEdge(Object cell, Object stone, Object other, Object a, Object b, Object c) {
    return 'У $cell — $stone: по краю кожен вид утворює одну смугу. У $a і $b — $stone, а в $c — $other, тож відрізок від $a до $b через $cell — $stone.';
  }

  @override
  String exPebblesChecker(Object cell, Object stone, Object other, Object a, Object b, Object c) {
    return 'У $cell — $stone: $a і $b — $stone на одній діагоналі квадрата 2×2, а $c — $other, а квадрат ніколи не чергується.';
  }

  @override
  String exPebblesCut(Object cell, Object stone, Object other) {
    return 'У $cell — $stone: $other там розділило б камені $stone на частини, що не можуть зустрітися.';
  }

  @override
  String exPebblesFailBlock(Object cell) {
    return 'Але тоді квадрат 2×2 у $cell містить чотири однакові.';
  }

  @override
  String exPebblesFailClosed(Object cell) {
    return 'Але тоді група в $cell замкнена й відрізана від решти свого виду.';
  }

  @override
  String exPebblesFailEdge(Object a, Object b, Object c, Object d) {
    return 'Але тоді край змінює вид у $a, $b, $c і $d, і двом видам довелося б перетнутися.';
  }

  @override
  String exPebblesFailChecker(Object cell) {
    return 'Але тоді квадрат 2×2 у $cell чергується.';
  }

  @override
  String exPebblesFailApart(Object a, Object b) {
    return 'Але тоді $a і $b відрізані одне від одного.';
  }

  @override
  String get totalsName => 'Суми';

  @override
  String get totalsTagline => 'Кросворд із цифр, що складаються вздовж і впоперек';

  @override
  String get totalsRules =>
      '• Заповніть кожну порожню клітинку цифрою від 1 до 9.\n• Клітинки-підказки дають суми: число над діагоналлю — сума ряду клітинок праворуч від неї, число під діагоналлю — сума ряду під нею. Ряд закінчується на наступній клітинці-підказці або на краю.\n• У ряду жодна цифра не повторюється.\n\nВиберіть цифру в палітрі й торкайтеся клітинок, щоб поставити її, або спершу торкніться клітинки, а потім цифри. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку. Сума блідне, коли її ряд заповнено й він дає цю суму.';

  @override
  String get tutTotals1 =>
      'Заповніть порожні клітинки цифрами від 1 до 9. У клітинці-підказці число над діагоналлю — сума ряду праворуч, число під нею — сума ряду внизу. 3 у двох клітинках — це лише 1 + 2, а 4 — лише 1 + 3: кутова клітинка належить обом рядам, тож у ній 1.';

  @override
  String get tutTotals2 =>
      'У ряду жодна цифра не повторюється: 4 у двох клітинках — це 1 + 3, а не 2 + 2. Заповніть це поле.';

  @override
  String get tutTotals3 =>
      'Деякі суми можна скласти лише одним способом: 24 у трьох клітинках потребує 7, 8 і 9, а 7 у трьох клітинках — 1, 2 і 4. У кожній клітинці стоїть цифра, яку дозволяють обидва її ряди.';

  @override
  String get tutTotals4 =>
      'Тепер справжнє поле. Почніть із рядів, суму яких можна скласти лише одним способом, а потім дивіться, де ряди перетинаються.';

  @override
  String get tutTotalsS1 =>
      'Перелічіть набори різних цифр, що дають суму ряду. Цифра, яка є в кожному наборі, мусить стояти десь у ряду: якщо її може взяти лише одна клітинка ряду, вона стоїть там.';

  @override
  String get tutTotalsS2 =>
      'Буває, що кожна цифра пасує до клітинки сама по собі, але не разом з іншими: якщо дві клітинки ряду можуть містити лише 1 або 3, вони забирають обидві, і жодна інша клітинка ряду їх не має. Переберіть усі способи заповнити короткий ряд різними цифрами.';

  @override
  String get tutTotalsS3 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одна з двох-трьох останніх цифр, і міркуйте далі; якщо якийсь ряд уже не може дати свою суму, викресліть цю цифру.';

  @override
  String exTotalsCombo(Object sum, Object run, Object digits, Object cell, Object gone) {
    return 'Щоб скласти $sum у $run, вільні клітинки можуть містити лише $digits, тож у $cell не може бути $gone.';
  }

  @override
  String exTotalsMust(Object sum, Object run, Object value, Object cell) {
    return 'У $cell має бути $value: кожен спосіб скласти $sum у $run використовує $value, а жодна інша клітинка там його не прийме.';
  }

  @override
  String exTotalsFill(Object sum, Object run, Object gone, Object cell) {
    return 'Жоден спосіб заповнити $run різними цифрами із сумою $sum не ставить $gone у $cell.';
  }

  @override
  String exTotalsNaked(Object cell, Object value) {
    return 'У $cell має бути $value: усі інші цифри там виключено.';
  }

  @override
  String exTotalsFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодної цифри.';
  }

  @override
  String exTotalsFailRun(Object sum, Object run) {
    return 'Але тоді $run уже не може дати $sum.';
  }

  @override
  String get famSudoku => 'Судоку';

  @override
  String get famSudokuAbout => 'Кожна цифра раз у рядку, стовпці й блоці, а згори ще підказки';

  @override
  String get pocketsName => 'Кишеньки';

  @override
  String get pocketsTagline => 'Судоку, де пунктирні кишеньки дають свої суми';

  @override
  String get pocketsRules =>
      '• Заповніть кожну клітинку цифрою від 1 до N (N — розмір сітки): кожна цифра по разу в кожному рядку, стовпці й блоці, як у судоку.\n• Сітку також поділено на кишеньки з пунктирними рамками. Цифри кишеньки в сумі дають число в її куті, і жодна цифра в кишеньці не повторюється.\n• Заданих цифр немає: усе підкажуть суми.\n\nВиберіть цифру в палітрі й торкайтеся клітинок, щоб поставити її, або спершу торкніться клітинки, а потім цифри. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку. Сума блідне, коли її кишеньку заповнено й вона дає цю суму.';

  @override
  String get tutPockets1 =>
      'Як у судоку, кожен рядок, стовпець і блок (товсті рамки) містить кожну цифру від 1 до 4 по разу. Пунктирні кишеньки додають своє: їхні цифри в сумі дають число в куті. 3 у двох клітинках — це лише 1 + 2, а 7 — лише 3 + 4; що куди, підкажуть стовпці.';

  @override
  String get tutPockets2 =>
      'У кишеньці жодна цифра не повторюється, навіть коли її клітинки стоять у різних рядках і стовпцях. Тож три клітинки на полі 4 × 4 пропускають лише одну цифру: 6 — це 1 + 2 + 3, а 8 — 1 + 3 + 4.';

  @override
  String get tutPockets3 =>
      'На цьому полі немає жодної цифри. Почніть із кишеньок, чию суму можна скласти лише одним способом, а далі — як у судоку.';

  @override
  String get tutPockets4 =>
      'Тепер справжнє поле. Позначайте, які цифри може містити кишенька, і пам\'ятайте: цілий рядок, стовпець чи блок дає 1 + 2 + … + 6 = 21.';

  @override
  String get tutPocketsS1 =>
      'Цілий рядок, стовпець чи блок завжди дає ту саму суму: 21 на полі 6 × 6, 45 на 9 × 9. Відніміть суми кишеньок, що лежать у ньому повністю, і залишиться сума решти його клітинок. Коли залишається одна-дві клітинки, це часто їх і визначає.';

  @override
  String get tutPocketsS2 =>
      'Це працює й навпаки. Додайте суми кишеньок, що заходять у рядок, стовпець чи блок, відніміть його суму, і отримаєте суму їхніх клітинок, що виступають назовні. Смуги з цілих блоків працюють так само.';

  @override
  String get tutPocketsS3 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одна з двох-трьох останніх цифр, і міркуйте далі; якщо якась кишенька вже не може дати свою суму або цифрі не лишилося місця, викресліть цю цифру.';

  @override
  String exPocketsCombo(Object sum, Object pocket, Object digits, Object cell, Object gone) {
    return 'Щоб скласти $sum у кишеньці $pocket, вільні клітинки можуть містити лише $digits, тож у $cell не може бути $gone.';
  }

  @override
  String exPocketsMust(Object sum, Object pocket, Object value, Object cell) {
    return 'У $cell має бути $value: кожен спосіб скласти $sum у кишеньці $pocket використовує $value, а жодна інша клітинка там її не прийме.';
  }

  @override
  String exPocketsFill(Object sum, Object pocket, Object gone, Object cell) {
    return 'Жоден спосіб заповнити кишеньку $pocket різними цифрами із сумою $sum не ставить $gone у $cell.';
  }

  @override
  String exPocketsLineRow(Object sum, Object pocket, Object value, Object row) {
    return 'Кожен спосіб скласти $sum у кишеньці $pocket використовує $value, а там вона може стояти лише в рядку $row, тож у решті рядка $row $value бути не може.';
  }

  @override
  String exPocketsLineCol(Object sum, Object pocket, Object value, Object col) {
    return 'Кожен спосіб скласти $sum у кишеньці $pocket використовує $value, а там вона може стояти лише в стовпці $col, тож у решті стовпця $col $value бути не може.';
  }

  @override
  String exPocketsLineBox(Object sum, Object pocket, Object value, Object box) {
    return 'Кожен спосіб скласти $sum у кишеньці $pocket використовує $value, а там вона може стояти лише в блоці $box, тож у решті блоку $box $value бути не може.';
  }

  @override
  String exPocketsFailSum(Object pocket, Object sum) {
    return 'Але тоді кишенька $pocket уже не може дати $sum.';
  }

  @override
  String exPocketsFailCells(Object cells, Object sum) {
    return 'Але тоді $cells уже не можуть дати в сумі $sum.';
  }

  @override
  String exPocketsRegionRow(Object row) {
    return 'у рядку $row';
  }

  @override
  String exPocketsRegionCol(Object col) {
    return 'у стовпці $col';
  }

  @override
  String exPocketsRegionBox(Object box) {
    return 'у блоці $box';
  }

  @override
  String exPocketsRegionRows(Object from, Object to) {
    return 'у рядках $from–$to';
  }

  @override
  String exPocketsRegionCols(Object from, Object to) {
    return 'у стовпцях $from–$to';
  }

  @override
  String exPocketsInnie(Object region, Object total, Object inside, Object cells, Object sum) {
    return 'Цифри $region дають у сумі $total, а кишеньки, що повністю лежать там, — $inside, тож $cells дають у сумі $sum';
  }

  @override
  String exPocketsOutie(Object region, Object total, Object reach, Object cells, Object sum) {
    return 'Цифри $region дають у сумі $total, а кишеньки, що туди заходять, — $reach, тож $cells поза цією частиною дають у сумі $sum';
  }

  @override
  String exPocketsAreaCombo(Object lead, Object digits, Object cell, Object gone) {
    return '$lead. Ці клітинки можуть містити лише $digits, тож у $cell не може бути $gone.';
  }

  @override
  String exPocketsAreaMust(Object lead, Object value, Object cell) {
    return '$lead. Кожен такий спосіб використовує $value, і з цих клітинок прийняти її може лише $cell.';
  }

  @override
  String exPocketsAreaFill(Object lead, Object gone, Object cell) {
    return '$lead. Жоден спосіб зробити це різними цифрами не ставить $gone у $cell.';
  }

  @override
  String get chambersName => 'Покої';

  @override
  String get chambersTagline => 'Зафарбуйте в кожному покої скільки сказано і не тягніть довгих ліній';

  @override
  String get chambersRules =>
      '• Сітку поділено на покої. Число в покої показує, скільки його клітинок зафарбовано; у покої без числа їх може бути скільки завгодно.\n• Зафарбовані клітинки ніколи не торкаються сторонами.\n• Незафарбовані клітинки утворюють одну зв\'язну область.\n• Пряма лінія незафарбованих клітинок, по горизонталі чи вертикалі, ніколи не перетинає дві межі покоїв: вона заходить щонайбільше у два покої.\n\nТоркніться клітинки, щоб перебрати: зафарбовано → крапка (ваша позначка «залишається») → порожньо. Правий клік перебирає назад. Довге натискання ставить крапки поруч із зафарбованими клітинками і в решті кожного покою, де вже зафарбовано всі його клітинки. Крапки необов\'язкові: головоломку розв\'язано, щойно потрібні клітинки зафарбовано.';

  @override
  String get tutChambers1 =>
      'Сітку поділено на покої, і число показує, скільки клітинок його покою зафарбовано. Зафарбовані клітинки ніколи не торкаються сторонами. Покій із 0 лишається порожнім, а покій з однієї клітинки з 1 зафарбовано. Торкніться клітинки, щоб зафарбувати її.';

  @override
  String get tutChambers2 =>
      'Пряма лінія незафарбованих клітинок не може перетинати дві межі покоїв. Позначений рядок проходить через три покої, і у двох із них немає зафарбованих клітинок, тож лінію має перервати третій. Розв\'яжіть поле до кінця.';

  @override
  String get tutChambers3 =>
      'Незафарбовані клітинки мають лишатися одним цілим. Коли сусідню клітинку зафарбовано, єдиний вихід для верхньої лівої клітинки — клітинка під нею, тож вона залишається. Торкніться клітинки двічі, щоб поставити крапку (ваша позначка, що вона залишається), а потім розв\'яжіть поле до кінця.';

  @override
  String get tutChambers4 =>
      'Тепер справжнє поле. Почніть із покоїв із 0, покоїв, яким потрібні всі їхні вільні клітинки, і довгих ліній через кілька покоїв.';

  @override
  String get tutChambersS1 =>
      'Порахуйте, як покій може вмістити свої зафарбовані клітинки. Позначений покій завдовжки три клітинки має 2, а зафарбовані клітинки не торкаються, тож зафарбувати можна лише два його кінці. Зафарбуйте їх, а потім розв\'яжіть поле до кінця.';

  @override
  String get tutChambersS2 =>
      'Перебирайте всі способи розмістити зафарбовані клітинки покою: жодні дві не торкаються, і кожна довга лінія через покій, яку може перервати лише він, має бути перервана. Клітинку, зафарбовану в кожному способі, зафарбовано; ту, що не зафарбована в жодному, — ні. А ще клітинка, зафарбування якої розрізало б незафарбовані клітинки надвоє, залишається.';

  @override
  String get tutChambersS3 =>
      'Складне поле. Коли застрягнете, зафарбуйте клітинку й дивіться, що буде далі: якщо в покої забагато зафарбованих клітинок, довгу лінію нічим перервати або якісь клітинки відрізано, ця клітинка залишається.';

  @override
  String exChambersFull(Object cell, Object room, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'уже зафарбовано всі $count його клітинки',
      many: 'уже зафарбовано всі $count його клітинок',
      few: 'уже зафарбовано всі $count його клітинки',
      one: 'уже зафарбовано його 1 клітинку',
      zero: 'немає зафарбованих клітинок',
    );
    return '$cell залишається: у покої $room $_temp0.';
  }

  @override
  String exChambersNeed(Object cell, Object room, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '1 клітинку',
    );
    return '$cell зафарбовано: у покої $room має бути зафарбовано $_temp0, а інших вільних клітинок там немає.';
  }

  @override
  String exChambersSpan(Object cell, Object a, Object b) {
    return '$cell зафарбовано: інакше всі клітинки від $a до $b залишилися б, а це пряма лінія через дві межі покоїв.';
  }

  @override
  String exChambersWaysShade(Object cell, Object room, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '1 клітинку',
    );
    return '$cell зафарбовано: так робить кожен спосіб зафарбувати в покої $room $_temp0, щоб вони не торкалися і всі довгі лінії переривалися.';
  }

  @override
  String exChambersWaysKeep(Object cell, Object room, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '1 клітинку',
    );
    return '$cell залишається: жоден спосіб зафарбувати в покої $room $_temp0, щоб вони не торкалися і всі довгі лінії переривалися, її не зачіпає.';
  }

  @override
  String exChambersFailMany(Object room, int count) {
    return 'Але тоді в покої $room зафарбованих клітинок більше, ніж $count.';
  }

  @override
  String exChambersFailFew(Object room, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '1 клітинку',
    );
    return 'Але тоді в покої $room ніяк не зафарбувати $_temp0.';
  }

  @override
  String exChambersFailSpan(Object a, Object b) {
    return 'Але тоді всі клітинки від $a до $b залишаються — пряма лінія через дві межі покоїв.';
  }

  @override
  String exChambersFailWays(Object room, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '1 клітинку',
    );
    return 'Але тоді в покої $room неможливо зафарбувати $_temp0 так, щоб вони не торкалися і всі довгі лінії переривалися.';
  }

  @override
  String get lookoutName => 'Дозор';

  @override
  String get lookoutTagline => 'Зафарбуйте клітинки, щоб кожне число бачило рівно стільки, скільки каже';

  @override
  String get lookoutRules =>
      '• Кожне число показує, скільки клітинок воно бачить по горизонталі й вертикалі, разом із собою: уздовж свого рядка і стовпця до першої зафарбованої клітинки або краю.\n• Клітинки з числами ніколи не зафарбовуються.\n• Зафарбовані клітинки ніколи не торкаються сторонами.\n• Незафарбовані клітинки утворюють одну зв\'язну область.\n\nТоркніться клітинки, щоб перебрати: зафарбовано → крапка (ваша позначка «залишається») → порожньо. Правий клік перебирає назад. Довге натискання ставить крапки поруч із зафарбованими клітинками і в кожній клітинці, яку бачить число, коли зафарбовані клітинки вже обмежили його погляд рівно його числом. Крапки необов\'язкові: головоломку розв\'язано, щойно потрібні клітинки зафарбовано.';

  @override
  String get tutLookout1 =>
      'Кожне число рахує клітинки, які воно бачить уздовж свого рядка і стовпця, разом із собою, до зафарбованої клітинки або краю. Зафарбовані клітинки ніколи не торкаються сторонами, а клітинки з числами ніколи не зафарбовуються. Нижня 2 вже бачить себе і 4 над собою, тож в усіх інших напрямках її погляд має зупинитися: зафарбуйте клітинки обабіч неї і ту, що за 4.';

  @override
  String get tutLookout2 =>
      'Порахуйте, як далеко число могло б бачити щонайбільше. 5 могла б бачити щонайбільше п\'ять клітинок: себе, дві обабіч і дві над собою. Тож вона бачить їх усі, і всі вони залишаються. Розв\'яжіть поле до кінця.';

  @override
  String get tutLookout3 =>
      'Незафарбовані клітинки мають лишатися одним цілим. Коли клітинку під 3 зафарбовано, нижня права кутова клітинка може дістатися до інших лише через клітинку ліворуч від неї, тож та залишається. Торкніться клітинки двічі, щоб поставити крапку (ваша позначка, що вона залишається), а потім розв\'яжіть поле до кінця.';

  @override
  String get tutLookout4 =>
      'Тепер справжнє поле. Почніть із чисел, які в якомусь напрямку вже бачать усе, що можуть, і з великих чисел, які ледве бачать досить далеко.';

  @override
  String get tutLookoutS1 =>
      'Погляд числа закінчується на краю або на зафарбованій клітинці, але ніколи на іншому числі. 2 бачить одну клітинку, крім себе. Ліворуч її погляд не може зупинитися після однієї клітинки, бо наступна — це 3, тож вона бачить клітинку під собою: клітинку ліворуч від неї і другу клітинку донизу зафарбовано.';

  @override
  String get tutLookoutS2 =>
      'Перебирайте всі способи розподілити число між чотирма напрямками так, щоб кожен погляд закінчувався на краю або на клітинці, яку можна зафарбувати. Клітинка, яку бачить кожен спосіб, залишається; клітинку, де зупиняється кожен спосіб, зафарбовано. А ще клітинка, зафарбування якої розрізало б незафарбовані клітинки надвоє, залишається.';

  @override
  String get tutLookoutS3 =>
      'Складне поле. Коли застрягнете, зафарбуйте клітинку й дивіться, що буде далі: якщо якесь число бачить забагато чи замало клітинок, дві зафарбовані клітинки торкаються або якісь клітинки відрізано, ця клітинка залишається.';

  @override
  String get tagSight => 'бачити, видно, погляд, огляд, зір, лінія видимості, дивитися';

  @override
  String exLookoutReach(Object cell, Object clue, int count) {
    return '$cell залишається: число $count у $clue не бачить досить клітинок в інших напрямках, тож бачить щонайменше аж сюди.';
  }

  @override
  String exLookoutClose(Object cell, Object clue, int count) {
    return '$cell зафарбовано: число $count у $clue вже бачить у цьому напрямку стільки клітинок, скільки може, тож його погляд зупиняється тут.';
  }

  @override
  String exLookoutWaysShade(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинку',
    );
    return '$cell зафарбовано: кожен спосіб, у який число $count у $clue бачить рівно $_temp0, зупиняє його погляд тут.';
  }

  @override
  String exLookoutWaysKeep(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинку',
    );
    return '$cell залишається: її бачить кожен спосіб, у який число $count у $clue бачить рівно $_temp0.';
  }

  @override
  String exLookoutFailMany(Object clue, int count) {
    return 'Але тоді число $count у $clue бачить більше клітинок, ніж $count.';
  }

  @override
  String exLookoutFailFew(Object clue, int count) {
    return 'Але тоді число $count у $clue не бачить достатньо клітинок: менше ніж $count.';
  }

  @override
  String exLookoutFailWays(Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинку',
    );
    return 'Але тоді число $count у $clue не може бачити рівно $_temp0: жоден погляд потрібної довжини не закінчується на краю чи на клітинці, яку можна зафарбувати.';
  }

  @override
  String get rampartName => 'Вал';

  @override
  String get rampartTagline => 'Зведіть одну звивисту стіну, що пасує до підказок довкола';

  @override
  String get rampartRules =>
      '• Зафарбуйте клітинки так, щоб усі зафарбовані клітинки утворили одну стіну, з\'єднану сторонами.\n• Жоден блок 2×2 не зафарбований повністю.\n• Клітинки з підказками ніколи не зафарбовуються. Підказка перелічує ланцюжки зафарбованих клітинок серед її восьми сусідів, разом із діагональними, якщо обійти її по колу: «3 1» означає ланцюжок із трьох клітинок поспіль і окрему одну клітинку, у будь-якому порядку. 0 означає, що жодна з них не зафарбована.\n\nТоркніться клітинки, щоб перебрати: зафарбовано → крапка (ваша позначка «залишається») → порожньо. Правий клік перебирає назад. Довге натискання ставить крапку в останню клітинку блоку 2×2, де три клітинки зафарбовано, і довкола кожної підказки, яку зафарбовані клітинки вже складають. Крапки необов\'язкові: головоломку розв\'язано, щойно потрібні клітинки зафарбовано.';

  @override
  String get tutRampart1 =>
      'Зафарбовуйте клітинки, щоб звести одну стіну. Кожна підказка каже, які з її восьми сусідів, разом із діагональними, зафарбовані: 3 — це ланцюжок із трьох поспіль довкола неї, а 0 означає, що жодна не зафарбована. Клітинки з підказками ніколи не зафарбовуються.';

  @override
  String get tutRampart2 =>
      'Жоден блок 2×2 не може бути зафарбований повністю. Зафарбуйте те, чого вимагають підказки, і верхня ліва клітинка мусить залишитися, інакше її блок заповниться. Торкніться клітинки двічі, щоб поставити крапку (ваша позначка, що вона залишається).';

  @override
  String get tutRampart3 =>
      'Підказка з кількох чисел має стільки ж окремих ланцюжків: 2 2 — це два ланцюжки по дві клітинки, а між ними клітинки, що залишаються. Усі зафарбовані клітинки з\'єднуються в одну стіну, тож два ланцюжки сходяться ліворуч.';

  @override
  String get tutRampart4 =>
      'Тепер справжнє поле. Почніть із підказок, що лишають один спосіб розставити ланцюжки, як-от великі числа й нулі, і тримайте стіну одним цілим.';

  @override
  String get tutRampartS1 =>
      'Кожен ланцюжок довкола підказки має й далі мати змогу з\'єднатися з рештою стіни. Підказці 1 1 потрібні дві окремі зафарбовані клітинки. Верхня кутова клітинка, зафарбована сама, була б замкнена підказкою і клітинками довкола, що залишаються, тож обидва кути залишаються, і лишається єдина пара — клітинки обабіч середньої.';

  @override
  String get tutRampartS2 =>
      'Зважуйте кожен спосіб скласти підказку з іншими правилами: спосіб, що заповнює блок 2×2 або замикає частину стіни, відпадає. А ще клітинку, без якої стіна розпалася б надвоє, зафарбовано, а клітинки, до яких стіна не дістанеться, залишаються.';

  @override
  String get tutRampartS3 =>
      'Складне поле. Коли застрягнете, зафарбуйте клітинку й дивіться, що буде далі: якщо якусь підказку не скласти, блок 2×2 заповнюється або стіна розпадається, ця клітинка залишається.';

  @override
  String exRampartClueShade(Object cell, Object clue) {
    return '$cell зафарбовано: кожен спосіб скласти підказку в $clue зафарбовує її.';
  }

  @override
  String exRampartClueKeep(Object cell, Object clue) {
    return '$cell залишається: жоден спосіб скласти підказку в $clue її не зафарбовує.';
  }

  @override
  String exRampartWaysShade(Object cell, Object clue) {
    return '$cell зафарбовано: кожен спосіб скласти підказку в $clue без зафарбованого блоку 2×2 і без замкненої частини стіни зафарбовує її.';
  }

  @override
  String exRampartWaysKeep(Object cell, Object clue) {
    return '$cell залишається: жоден спосіб скласти підказку в $clue без зафарбованого блоку 2×2 і без замкненої частини стіни її не зафарбовує.';
  }

  @override
  String exRampartPool(Object cell, Object area) {
    return '$cell залишається: решту блоку 2×2 $area зафарбовано.';
  }

  @override
  String exRampartEscape(Object cell, Object other) {
    return '$cell зафарбовано: це єдиний вихід для частини стіни в $other.';
  }

  @override
  String exRampartCut(Object cell) {
    return '$cell зафарбовано: якби вона залишилася, стіна розпалася б надвоє.';
  }

  @override
  String exRampartAway(Object cell) {
    return '$cell залишається: стіна до неї не дістанеться.';
  }

  @override
  String exRampartFailClue(Object clue) {
    return 'Але тоді підказку в $clue не скласти.';
  }

  @override
  String exRampartFailPool(Object area) {
    return 'Але тоді блок 2×2 $area зафарбовано повністю.';
  }

  @override
  String exRampartFailShut(Object cell) {
    return 'Але тоді частину стіни в $cell замкнено.';
  }

  @override
  String exRampartFailWays(Object clue) {
    return 'Але тоді підказку в $clue не скласти без зафарбованого блоку 2×2 або замкненої частини стіни.';
  }

  @override
  String exRampartFailApart(Object a, Object b) {
    return 'Але тоді зафарбовані клітинки $a і $b не з\'єднати.';
  }

  @override
  String get waymarksName => 'Віхи';

  @override
  String get waymarksTagline => 'Кожен знак указує шлях до наступного числа';

  @override
  String get waymarksRules =>
      '• У кожній клітинці стрілка, крім останньої — у ній кільце.\n• Пронумеруйте клітинки 1, 2, 3, … до останньої так, щоб кожна стрілка вказувала на клітинку з наступним числом. Ця клітинка може бути на будь-якій відстані вздовж лінії стрілки, з іншими клітинками між ними.\n• Деякі числа показано, завжди 1 і останнє.\n\nПроведіть від клітинки до тієї, що йде за нею, або торкніться однієї, а потім іншої, щоб їх зв\'язати. Зв\'язані клітинки рахуються далі від показаного числа в їхньому ланцюжку; ланцюжок без нього отримує літеру (a, a+1, …), доки не приєднається до такого. Торкніться вибраної клітинки ще раз, щоб скасувати її зв\'язок, або натисніть і утримуйте (правий клік), щоб розірвати всі її зв\'язки.';

  @override
  String get tutWaymarks1 =>
      'Пронумеруйте клітинки від 1 до кільця: кожна стрілка вказує на наступне число, на будь-якій відстані вздовж своєї лінії. Стрілка, перед якою лише одна вільна клітинка, веде туди. Проведіть від клітинки до наступної, щоб їх зв\'язати, або торкніться однієї, а потім іншої.';

  @override
  String get tutWaymarks2 =>
      'Дивіться й назад: кожній клітинці, крім 1, потрібна клітинка перед нею. Якщо на клітинку вказує лише одна вільна стрілка, ця клітинка йде одразу після клітинки цієї стрілки.';

  @override
  String get tutWaymarks3 =>
      'Зв\'язані клітинки рахуються далі від показаного числа, а ланцюжок без нього отримує літеру: a, a+1, … Два показані числа, що відрізняються на один, як 12 і 13, завжди зв\'язані, а клітинки, чиї числа не відрізняються на один, — ніколи.';

  @override
  String get tutWaymarks4 =>
      'Ланцюжок ніколи не веде назад до своєї першої клітинки: це замкнуло б петлю, а числа лише зростають. Тож кінець ланцюжка не може зв\'язатися з початком того самого ланцюжка.';

  @override
  String get tutWaymarks5 =>
      'Тепер справжнє поле. Зв\'язуйте клітинки, у яких лише один шлях далі чи один шлях до них, рахуйте від показаних чисел і не давайте ланцюжкам повертатися до свого початку.';

  @override
  String get tutWaymarksS1 =>
      'Подумайте, якими числами клітинка ще може бути. Її число на один більше за число клітинки, що може вести до неї, і на один менше за число клітинки, до якої вона може вести, і жодне число не повторюється. Звужуйте так клітинки, доки для якогось зв\'язку не лишиться один вибір.';

  @override
  String get tutWaymarksS2 =>
      'Дві клітинки можна зв\'язати, лише якщо їхні числа можуть відрізнятися на один. Коли жодне можливе число другої клітинки не на один більше за можливе число першої, викресліть цей зв\'язок і шукайте, що лишилося.';

  @override
  String get tutWaymarksS3 =>
      'Складне поле. Коли застрягнете, припустіть якийсь зв\'язок і міркуйте далі: якщо якійсь клітинці не лишиться шляху далі, шляху до неї чи числа, цей зв\'язок хибний.';

  @override
  String exWaymarksOnlyOut(Object from, Object to) {
    return '$from може вести лише до $to: перед її стрілкою не лишилося іншої клітинки.';
  }

  @override
  String exWaymarksOnlyIn(Object from, Object to) {
    return 'Лише $from ще може вести до $to, тож $to іде одразу після неї.';
  }

  @override
  String exWaymarksTaken(Object from, Object to) {
    return '$from веде до $to, тож жоден інший зв\'язок не виходить із $from і не входить у $to.';
  }

  @override
  String exWaymarksConsecutive(Object from, Object to, Object a, Object b) {
    return '$from — це $a, а $to — це $b, тож $to іде одразу після $from.';
  }

  @override
  String exWaymarksApart(Object from, Object to, Object a, Object b) {
    return '$from — це $a, а $to — це $b, не наступне число, тож $from не веде до $to.';
  }

  @override
  String exWaymarksLoop(Object from, Object to) {
    return '$from не може вести до $to: ланцюжок через $from починається в $to, тож це замкнуло б петлю.';
  }

  @override
  String exWaymarksNoFit(Object from, Object to) {
    return '$from не може вести до $to: жодне можливе число $to не на один більше за можливе число $from.';
  }

  @override
  String exWaymarksNumberOn(Object cell, Object nums) {
    return '$cell — це $nums: її ланцюжок рахується від показаного числа.';
  }

  @override
  String exWaymarksFailStuck(Object cell) {
    return 'Але тоді $cell не має клітинки, до якої вести далі.';
  }

  @override
  String exWaymarksFailNoPrev(Object cell) {
    return 'Але тоді жодна клітинка не може вести до $cell.';
  }

  @override
  String exWaymarksFailNumber(Object cell) {
    return 'Але тоді жодне число не пасує до $cell.';
  }

  @override
  String exWaymarksFailLoop(Object cell) {
    return 'Але тоді ланцюжок через $cell замикає петлю.';
  }

  @override
  String exWaymarksFailLink(Object from, Object to) {
    return 'Але тоді зв\'язки в $from і $to суперечать один одному.';
  }

  @override
  String exWaymarksSupposeOn(Object from, Object to) {
    return 'Припустімо, що $from веде до $to.';
  }

  @override
  String exWaymarksSupposeOff(Object from, Object to) {
    return 'Припустімо, що $from не веде до $to.';
  }

  @override
  String exWaymarksRefutedOff(Object from, Object to) {
    return 'Отже, $from не веде до $to.';
  }

  @override
  String exWaymarksRefutedOn(Object from, Object to) {
    return 'Отже, $from веде до $to.';
  }

  @override
  String get tagArrow => 'стрілка, стрілки, напрямок, вказівник';

  @override
  String exWaymarksNumbers(Object cell, Object nums) {
    return '$cell може бути лише $nums.';
  }

  @override
  String get polesName => 'Полюси';

  @override
  String get polesTagline => 'Дайте кожній плитці кінці + і −, або жодного, щоб зійшлися числа по краях';

  @override
  String get polesRules =>
      '• Сітку поділено на доміно. Кожне доміно або заряджене, з + на одному кінці й − на іншому, або нейтральне.\n• Дві клітинки з + ніколи не торкаються стороною, як і дві клітинки з −.\n• Числа ліворуч і над сіткою показують, скільки клітинок з + у кожному рядку й стовпці; числа праворуч і під сіткою рахують клітинки з −. На складних полях деякі числа приховано.\n\nТоркніться клітинки, щоб перемикати: + → − → крапка (нейтральна) → порожньо. Правий клік перемикає назад. Проведіть по клітинках, щоб заповнити їх усі разом. Довге натискання заповнює інший кінець кожного розпочатого доміно (− навпроти +, крапку навпроти крапки) і ставить крапки в решті кожного рядка чи стовпця, де вже є всі + і −. Крапки необов’язкові: головоломку розв’язано, щойно всі + і − на місці. Число блідне, коли в його лінії стільки й є.';

  @override
  String get tutPoles1 =>
      'Сітку поділено на доміно. Кожне або заряджене, з + на одному кінці й − на іншому, або нейтральне. Числа ліворуч і зверху рахують клітинки з + у кожному рядку й стовпці, числа праворуч і знизу — клітинки з −. Торкніться клітинки, щоб перемикати +, −, крапку (нейтральна).';

  @override
  String get tutPoles2 =>
      'Дві клітинки з + ніколи не торкаються стороною, як і дві з −. Це підказує, як повернуто доміно: його + не може стояти поруч з іншим +. Завершіть поле.';

  @override
  String get tutPoles3 =>
      'Додайте два числа лінії: стільки її клітинок заряджено. Коли в лінії вже стільки є, решта її клітинок нейтральні; коли їй потрібна кожна клітинка, яка ще може бути зарядженою, жодна з них не нейтральна. Завершіть поле.';

  @override
  String get tutPoles4 =>
      'Тепер справжнє поле. Почніть з ліній, де числа нульові або де потрібна кожна клітинка, і пам’ятайте: на іншому кінці доміно завжди протилежне.';

  @override
  String get tutPolesS1 =>
      'Переберіть усі способи заповнити одну лінію: її числа, її доміно й правило, що однакові кінці не торкаються, лишають їх небагато. Значення, яке жоден спосіб не ставить у клітинку, там неможливе. Подивіться на довгі рядки цього поля.';

  @override
  String get tutPolesS2 =>
      'Складне поле: деякі числа приховано. Коли застрягнете, припустіть, що в клітинці +, і йдіть далі: якщо лінія не набирає своїх чисел або зустрічаються однакові кінці, + там немає.';

  @override
  String get tagCharge =>
      'плюс, мінус, позитивний, негативний, заряд, електрика, полярність, притягувати, відштовхувати';

  @override
  String exPolesPartner(Object cell, Object value, Object other, Object opposite) {
    return 'У $cell стоїть $value: на іншому кінці доміно, у $other, стоїть $opposite.';
  }

  @override
  String exPolesPartnerOut(Object cell, Object value, Object other, Object opposite) {
    return 'У $cell не може бути $value: на іншому кінці доміно, у $other, не може бути $opposite.';
  }

  @override
  String exPolesRepel(Object cell, Object value, Object other) {
    return 'У $cell не може бути $value: клітинка торкається $value у $other.';
  }

  @override
  String exPolesRowDone(Object value, Object row, int count) {
    return 'Рядок $row уже має стільки $value, скільки треба ($count): інших $value у ньому немає.';
  }

  @override
  String exPolesColDone(Object value, Object col, int count) {
    return 'Стовпець $col уже має стільки $value, скільки треба ($count): інших $value у ньому немає.';
  }

  @override
  String exPolesRowNeed(Object cell, Object value, Object row, int count) {
    return 'У $cell стоїть $value: рядку $row потрібно стільки $value ($count), скільки клітинок ще можуть їх мати.';
  }

  @override
  String exPolesColNeed(Object cell, Object value, Object col, int count) {
    return 'У $cell стоїть $value: стовпцю $col потрібно стільки $value ($count), скільки клітинок ще можуть їх мати.';
  }

  @override
  String exPolesRowBlank(Object cell, Object row, int count, Object plus, Object minus) {
    return '$cell нейтральна: рядок $row уже має всі клітинки з $plus або $minus ($count).';
  }

  @override
  String exPolesColBlank(Object cell, Object col, int count, Object plus, Object minus) {
    return '$cell нейтральна: стовпець $col уже має всі клітинки з $plus або $minus ($count).';
  }

  @override
  String exPolesRowCharged(Object row, int count, Object plus, Object minus) {
    return 'Рядку $row потрібно стільки клітинок з $plus або $minus ($count), скільки ще можуть їх мати: жодна з них не нейтральна.';
  }

  @override
  String exPolesColCharged(Object col, int count, Object plus, Object minus) {
    return 'Стовпцю $col потрібно стільки клітинок з $plus або $minus ($count), скільки ще можуть їх мати: жодна з них не нейтральна.';
  }

  @override
  String exPolesLast(Object cell, Object value) {
    return 'У $cell стоїть $value: нічого іншого не лишилося.';
  }

  @override
  String exPolesRowFill(Object cell, Object value, Object row) {
    return 'У $cell не може бути $value: жоден спосіб заповнити рядок $row за його числами не ставить його туди.';
  }

  @override
  String exPolesColFill(Object cell, Object value, Object col) {
    return 'У $cell не може бути $value: жоден спосіб заповнити стовпець $col за його числами не ставить його туди.';
  }

  @override
  String exPolesFailEmpty(Object cell) {
    return 'Але тоді в $cell нічого не підходить.';
  }

  @override
  String exPolesFailRowMany(Object row, Object value, int count) {
    return 'Але тоді в рядку $row забагато $value (потрібно $count).';
  }

  @override
  String exPolesFailColMany(Object col, Object value, int count) {
    return 'Але тоді в стовпці $col забагато $value (потрібно $count).';
  }

  @override
  String exPolesFailRowFew(Object row, Object value, int count) {
    return 'Але тоді рядок $row не набере досить $value (потрібно $count).';
  }

  @override
  String exPolesFailColFew(Object col, Object value, int count) {
    return 'Але тоді стовпець $col не набере досить $value (потрібно $count).';
  }

  @override
  String exPolesFailRowFill(Object row) {
    return 'Але тоді рядок $row не можна заповнити за його числами.';
  }

  @override
  String exPolesFailColFill(Object col) {
    return 'Але тоді стовпець $col не можна заповнити за його числами.';
  }

  @override
  String get mercuryName => 'Ртуть';

  @override
  String get mercuryTagline => 'Наповніть трубки від кульки за числами по краях';

  @override
  String get mercuryRules =>
      '• Сітку вкрито трубками, прямими чи вигнутими, кожна починається з круглої кульки.\n• Наповніть деякі клітинки ртуттю. У кожній трубці вона починається з кульки й іде далі без проміжків, скільки завгодно: трубка може лишитися порожньою, наповнитися частково або аж до кінця.\n• Числа ззовні показують, скільки наповнених клітинок у кожному рядку й стовпці. На складніших полях деякі приховано.\n\nТоркніться клітинки, щоб перебрати: ртуть → порожня (ваша позначка) → без позначки. Правий клік перебирає назад. Проведіть по клітинках, щоб наповнити їх усі разом. Довге натискання наповнює кожну клітинку між вашою ртуттю та її кулькою й позначає порожніми клітинки за вашими порожніми позначками та в рядках і стовпцях, де вже вся ртуть. Порожні позначки необов\'язкові: головоломку розв\'язано, щойно вся ртуть на місці.';

  @override
  String get famFilling => 'Наповнення';

  @override
  String get famFillingAbout => 'Наповнюйте кожну посудину з одного кінця до певного рівня, щоб зійшлися числа ззовні';

  @override
  String get tagTemperature => 'температура, тепло, жар, градуси, шкала, трубка, кулька, ртуть, наповнити, рівень';

  @override
  String get tutMercury1 =>
      'Сітку вкрито трубками, і ртуть наповнює кожну від її круглої кульки. Числа ззовні показують, скільки наповнених клітинок у кожному рядку й стовпці. Торкніться клітинки, щоб наповнити її, ще раз — щоб позначити порожньою.';

  @override
  String get tutMercury2 =>
      'Ртуть завжди починається з кульки й не лишає проміжків: якщо клітинку наповнено, то й кожну клітинку між нею та кулькою, навіть за вигином. А порожня клітинка лишає порожньою решту своєї трубки, до самого кінця. Завершіть поле.';

  @override
  String get tutMercury3 =>
      'Думайте наперед: наповнена клітинка наповнює все аж до своєї кульки. Якщо так у рядку чи стовпці стане більше наповнених клітинок, ніж дозволяє його число, клітинка лишається порожньою. Порожня клітинка спорожнює свою трубку до кінця, тож якщо так лінії забракне клітинок, клітинку наповнено. Завершіть поле.';

  @override
  String get tutMercury4 =>
      'Тепер справжнє поле. Почніть з порожніх або повних рядків і стовпців, наповнюйте до кульок, а перш ніж наповнити клітинку, порахуйте, скільки ртуті вона потягне за собою.';

  @override
  String get tutMercuryS1 =>
      'Дві лінії з кількома спільними трубками варто рахувати разом: кожна спільна трубка наповнює їх у певному порядку від своєї кульки, тож не кожен розподіл ртуті між ними можливий. Тут стовпці D і E мають три спільні трубки. Спробуйте способи, якими ці трубки дають обидва числа разом: клітинка, що щоразу виходить однаковою, визначена.';

  @override
  String get tutMercuryS2 =>
      'Середнє поле: деякі числа приховано, а деякі кроки потребують рахувати дві лінії разом. Шукайте рядки й стовпці зі спільними трубками, наприклад трубку, що завертає з одного в інший.';

  @override
  String get tutMercuryS3 =>
      'Складне поле: прихованих чисел більше. Коли застрягли, припустіть, що клітинку наповнено, і наповніть усе до її кульки: якщо рядок чи стовпець переповниться або вже не досягне свого числа, ця клітинка порожня.';

  @override
  String exMercurySupposeFull(Object cell) {
    return 'Припустімо, що $cell наповнено.';
  }

  @override
  String exMercurySupposeEmpty(Object cell) {
    return 'Припустімо, що $cell порожня.';
  }

  @override
  String exMercuryRefutedFull(Object cell) {
    return '$cell порожня: якщо її наповнити, виходить суперечність.';
  }

  @override
  String exMercuryRefutedEmpty(Object cell) {
    return '$cell наповнено: якщо лишити її порожньою, виходить суперечність.';
  }

  @override
  String exMercuryToBulb(Object cell, Object other) {
    return '$cell наповнено: ртуть у $other доходить сюди від кульки без проміжків.';
  }

  @override
  String exMercuryPastEmpty(Object cell, Object other) {
    return '$cell порожня: $other, ближча до кульки тієї самої трубки, порожня, а ртуть не перестрибує проміжків.';
  }

  @override
  String exMercuryRowDone(Object cell, Object row, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'у рядку $row уже всі наповнені клітинки ($count)',
      zero: 'у рядку $row немає наповнених клітинок',
    );
    return '$cell порожня: $_temp0.';
  }

  @override
  String exMercuryColDone(Object cell, Object col, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'у стовпці $col уже всі наповнені клітинки ($count)',
      zero: 'у стовпці $col немає наповнених клітинок',
    );
    return '$cell порожня: $_temp0.';
  }

  @override
  String exMercuryRowNeed(Object cell, Object row, int count) {
    return '$cell наповнено: рядку $row потрібно наповнених клітинок: $count, і лишилося саме стільки.';
  }

  @override
  String exMercuryColNeed(Object cell, Object col, int count) {
    return '$cell наповнено: стовпцю $col потрібно наповнених клітинок: $count, і лишилося саме стільки.';
  }

  @override
  String exMercuryTooMuchRow(Object cell, Object row, int count, int need) {
    return '$cell порожня: наповнена до кульки, вона наповнила б клітинок рядка $row: $count, а йому потрібно ще лише $need.';
  }

  @override
  String exMercuryTooMuchCol(Object cell, Object col, int count, int need) {
    return '$cell порожня: наповнена до кульки, вона наповнила б клітинок стовпця $col: $count, а йому потрібно ще лише $need.';
  }

  @override
  String exMercuryTooLittleRow(Object cell, Object row, int count) {
    return '$cell наповнено: порожня, вона лишила б порожніми до кінця трубки клітинок рядка $row: $count, і рядок уже не досяг би свого числа.';
  }

  @override
  String exMercuryTooLittleCol(Object cell, Object col, int count) {
    return '$cell наповнено: порожня, вона лишила б порожніми до кінця трубки клітинок стовпця $col: $count, і стовпець уже не досяг би свого числа.';
  }

  @override
  String exMercuryLinesRows(Object a, Object b) {
    return 'рядки $a і $b';
  }

  @override
  String exMercuryLinesCols(Object a, Object b) {
    return 'стовпці $a і $b';
  }

  @override
  String exMercuryLinesRowCol(Object row, Object col) {
    return 'рядок $row і стовпець $col';
  }

  @override
  String exMercuryPairFull(Object cell, Object lines) {
    return '$cell наповнено: $lines мають спільні трубки, і якщо рахувати їх разом, обидва числа сходяться лише з наповненою клітинкою.';
  }

  @override
  String exMercuryPairEmpty(Object cell, Object lines) {
    return '$cell порожня: $lines мають спільні трубки, і якщо рахувати їх разом, обидва числа сходяться лише з порожньою клітинкою.';
  }

  @override
  String exMercuryFailOrder(Object full, Object empty) {
    return 'Але тоді $full наповнено, а $empty, ближча до кульки тієї самої трубки, порожня.';
  }

  @override
  String exMercuryFailRowMany(Object row, int count) {
    return 'Але тоді в рядку $row понад $count наповнених клітинок.';
  }

  @override
  String exMercuryFailColMany(Object col, int count) {
    return 'Але тоді в стовпці $col понад $count наповнених клітинок.';
  }

  @override
  String exMercuryFailRowFew(Object row, int count) {
    return 'Але тоді рядок $row уже не набере наповнених клітинок: $count.';
  }

  @override
  String exMercuryFailColFew(Object col, int count) {
    return 'Але тоді стовпець $col уже не набере наповнених клітинок: $count.';
  }

  @override
  String exMercuryFailPair(Object lines) {
    return 'Але тоді $lines уже не можуть разом зійтися зі своїми числами.';
  }

  @override
  String get nightfallName => 'Сутінки';

  @override
  String get nightfallTagline => 'Торкайтеся вікон, доки весь будинок не порине в темряву';

  @override
  String get nightfallRules =>
      '• Кожна клітинка — вікно, світле або темне.\n• Дотик до вікна перемикає його й сусідні вікна згори, знизу, ліворуч і праворуч: світлі гаснуть, темні засвічуються.\n• Погасіть усі вікна, а якщо гра має ліміт ходів, то в його межах.\n\nПорядок дотиків ніколи не важливий, а два дотики до одного вікна нічого не змінюють. Коли краї замкнені, вікно на краю перемикає ще й вікно з протилежного боку поля.';

  @override
  String get nightfallHintWhy =>
      'Торкніться виділеного вікна: це один із дотиків розв\'язку з найменшою кількістю дотиків. Їхній порядок не важливий.';

  @override
  String get nightfallHintBack =>
      'Звідси ходів, що лишилися, не вистачить, тож цей хід скасовує дотики, яких немає в жодному найкращому розв\'язку. Далі — виділене вікно.';

  @override
  String get nightfallEdges => 'Краї';

  @override
  String get nightfallEdgesFlat => 'Звичайні';

  @override
  String get nightfallEdgesFlatHint => 'Вікна на краю мають менше сусідів.';

  @override
  String get nightfallEdgesWrap => 'Замкнені';

  @override
  String get nightfallEdgesWrapHint => 'Краї поля сходяться: вікно на краю перемикає ще й вікно з протилежного боку.';

  @override
  String get nightfallGoalMoves => 'Ліміт ходів';

  @override
  String get nightfallGoalMovesHint =>
      'Погасіть усе за кілька ходів понад найменшу кількість (на складному — без запасу).';

  @override
  String get nightfallGoalFree => 'Вільна гра';

  @override
  String get nightfallGoalFreeHint => 'Без ліміту: робіть стільки ходів, скільки треба.';

  @override
  String nightfallMoves(int count) {
    return 'Ходи: $count';
  }

  @override
  String get nightfallFewest => 'Темрява найменшою кількістю ходів!';

  @override
  String get tutNightfall1 =>
      'Дотик перемикає вікно й сусідні вікна згори, знизу, ліворуч і праворуч: світлі гаснуть, темні засвічуються. Торкніться середнього вікна, щоб погасити всі вікна.';

  @override
  String get tutNightfall2 =>
      'У вікна на краю чи в куті менше сусідів, тож дотик до нього перемикає менше вікон. Погасіть усі вікна.';

  @override
  String get tutNightfall3 =>
      'Два дотики, що перемикають те саме вікно, лишають його як було. Порядок дотиків ніколи не важливий, а два дотики до одного вікна нічого не змінюють, тож кожному вікну потрібен один дотик або жодного.';

  @override
  String get tutNightfall4 =>
      'Справжнє поле. Лічильник показує ваші ходи й ліміт: на кілька більше за найменшу кількість, що гасить усі вікна. Скасування повертає хід.';

  @override
  String get tutNightfallS1 =>
      'Женіть світло донизу: під кожним світлим вікном верхнього рядка торкніться вікна просто під ним, і верхній рядок погасне. Повторіть це для кожного рядка по черзі, аж до нижнього.';

  @override
  String get tutNightfallS2 =>
      'Тут погоня лишає світлі вікна в нижньому рядку: верхньому рядку теж потрібен дотик. Спершу торкніться позначеного вікна, а тоді знову женіть світло донизу.';

  @override
  String get tutNightfallS3 =>
      'Справжнє поле без ліміту ходів. Женіть світло донизу; якщо в нижньому рядку щось лишилося, почніть спочатку з дотику-двох у верхньому рядку й женіть знову, доки не погасне й нижній рядок.';

  @override
  String get tagSwitch => 'світло, вимикач, перемикач, увімкнути, вимкнути, темрява, ніч, вікна';

  @override
  String get glideName => 'Ковзання';

  @override
  String get glideTagline => 'Пересувайте плитки через порожню клітинку, доки все не стане по порядку';

  @override
  String get glideRules =>
      '• У рамці — пронумеровані плитки й одна порожня клітинка.\n• Торкніться плитки поруч із порожньою клітинкою, щоб пересунути її туди. Дотик до плитки далі в тому самому рядку чи стовпці пересуває її разом з усіма плитками між ними. Можна також проводити пальцем або натискати стрілки.\n• Розставте плитки по порядку: 1, 2, 3, … рядок за рядком згори, а порожня клітинка — у правому нижньому куті.\n\nКожна плитка, що зрушила, — це хід. З кольоровими плитками відтворіть градієнт: місце кожної плитки там, де пасує її колір.';

  @override
  String get glideHintWhy =>
      'Цей хід пересуває плитку на виділене порожнє місце: це наступний хід способу розставити плитки по порядку.';

  @override
  String get glideHintBack =>
      'Звідси ходів, що лишилися, не вистачить, тож цей хід скасовує ходи до місця, звідки їх ще досить. Далі рухається виділена плитка.';

  @override
  String get glideFace => 'Плитки';

  @override
  String get glideFaceNumbers => 'Числа';

  @override
  String get glideFaceNumbersHint => 'Пронумеровані плитки, 1 у лівому верхньому куті.';

  @override
  String get glideFaceColors => 'Кольори';

  @override
  String get glideFaceColorsHint => 'Плитки градієнта: поставте кожен колір туди, де він пасує.';

  @override
  String get glideGoalFree => 'Вільна гра';

  @override
  String get glideGoalFreeHint => 'Без ліміту: робіть стільки ходів, скільки треба.';

  @override
  String get glideGoalMoves => 'Ліміт ходів';

  @override
  String get glideGoalMovesHint =>
      'Упорайтеся в межах ліміту: удвічі більше за найкращий спосіб на легкому, у 1,5 раза на середньому, у 1,25 раза на складному.';

  @override
  String glideMoves(int count) {
    return 'Ходи: $count';
  }

  @override
  String get glideFewest => 'По порядку найменшою кількістю ходів!';

  @override
  String get tutGlide1 =>
      'У рамці одна порожня клітинка. Торкніться позначеної плитки поруч із нею, щоб пересунути її туди. Мета: плитки по порядку, 1, 2, 3, … рядок за рядком, а порожня клітинка — в кінці.';

  @override
  String get tutGlide2 =>
      'Плитка далі в рядку чи стовпці порожньої клітинки теж рухається: торкніться позначеної плитки, і вона зсунеться разом з усіма плитками між нею й порожньою клітинкою.';

  @override
  String get tutGlide3 =>
      'Можна також провести пальцем по плитці в бік порожньої клітинки або будь-де, щоб зсунути плитку, яка може піти в той бік. Проведіть позначеною плиткою вгору, а тоді плиткою під нею.';

  @override
  String get tutGlide4 =>
      'Тепер кілька плиток не на своїх місцях. Поверніть їх по порядку: плитки рухаються лише в порожню клітинку, тож думайте, куди їй треба потрапити.';

  @override
  String get tutGlide5 =>
      'Справжнє поле. Лічильник показує ваші ходи й ліміт; кожна плитка, що зрушила, — це хід. Скасування повертає ходи.';

  @override
  String get tutGlideS1 =>
      'Великі поля розв’язують рядок за рядком: поставте 1, 2, 3 і 4 у верхній рядок і більше його не чіпайте. Те, що лишилося, — менше поле; розв’яжіть його так само.';

  @override
  String get tutGlideS2 =>
      'Кінець рядка — найхитріша частина: 1, 2 і 3 на місцях, але 4 не пройде повз 3, не зрушивши її. Спершу поставте 4 туди, де має бути 3, а 3 — просто під нею, тоді засуньте обидві разом: 4 праворуч, 3 вгору.';

  @override
  String get tutGlideS3 =>
      'Справжнє поле. Поставте верхній рядок, потім лівий стовпець, потім наступний рядок, щоб поле меншало. Дві останні плитки стовпця ставлять разом, як кінець рядка, повернутий набік. Наприкінці лишиться маленький кут: обертайте його плитки по колу, доки вони не стануть на місця.';

  @override
  String get layersName => 'Шари';

  @override
  String get layersTagline => 'Мазок на мазку: видно останній';

  @override
  String get layersRules =>
      '• Кожен рядок і кожен стовпець пофарбовано один раз, від краю до краю, кольором мазка на його початку.\n• Мазки йшли один за одним, у невідомому порядку. Пізніший мазок перекриває раніший, тож клітинка має колір того з її рядка й стовпця, що був останнім.\n• Деякі клітинки показано від початку (з крапкою). Розфарбуйте решту.\n• Мазок зі знаком питання ховає свій колір: з\'ясуйте його.\n\nВиберіть колір у палітрі й торкайтеся клітинок, щоб фарбувати (повторний дотик очищає), або торкайтеся клітинки, щоб перебирати кольори. Проведіть по клітинках, щоб пофарбувати їх усі.';

  @override
  String get tutLayers1 =>
      'Кожен рядок і кожен стовпець пофарбовано один раз, від краю до краю, кольором мазка на його початку. Мазки йшли один за одним, і видно той, що ліг на клітинку останнім. Якщо рядок і стовпець клітинки мають однаковий колір, вона може бути лише цього кольору. Виберіть колір у палітрі й розфарбуйте порожні клітинки.';

  @override
  String get tutLayers2 =>
      'Показана клітинка каже, який із двох її мазків був пізніше. A1 має колір рядка 1, тож рядок 1 пофарбовано після стовпця A. A3 має колір стовпця A: стовпець A був після рядка 3. C3 має колір рядка 3: рядок 3 був після стовпця C. Отже, рядок 1 був і після стовпця C, і C1 отримує колір рядка 1. Розв\'яжіть поле до кінця.';

  @override
  String get tutLayers3 =>
      'Мазок зі знаком питання ховає свій колір. A1 не має кольору стовпця A, тож рядок 1 пофарбовано після стовпця A, і A1 показує колір рядка 1. Тепер рядок і стовпець B1 мають однаковий колір. Розв\'яжіть поле до кінця.';

  @override
  String get tutLayers4 =>
      'Тепер справжнє поле. Розфарбуйте клітинки, чиї рядок і стовпець мають однаковий колір, а далі стежте за порядком довкола прямокутників із показаних клітинок.';

  @override
  String get tutLayersS1 =>
      'Порядок проходить і крізь клітинки, які його не показують. Якщо рядок 2 був після стовпця B, а стовпець B після рядка 5, то рядок 2 був після рядка 5, хоч жодна клітинка цього не каже. Такі ланцюжки вирішують клітинки, до яких не дістає жоден прямокутник. Деякі мазки тут ховають колір: прочитайте його з клітинки, де ця лінія була останньою.';

  @override
  String get tutLayersS2 =>
      'Коли більше ніщо не допомагає, спробуйте колір: припустіть, що схований мазок має один колір або клітинка — один зі своїх двох, і стежте за порядком, доки він не замкнеться в коло (мазок мав би бути після самого себе) або клітинці не забракне кольору. Тоді все навпаки.';

  @override
  String exLayersSame(Object cell, Object value, Object row, Object col) {
    return '$cell має колір $value: рядок $row і стовпець $col обидва мають $value, тож неважливо, хто був останнім.';
  }

  @override
  String exLayersOptions(Object cell, Object value, Object row, Object col) {
    return '$cell має колір $value: з кольорів, які можуть мати рядок $row і стовпець $col, для неї лишився тільки $value.';
  }

  @override
  String exLayersSeen(Object cell, Object a, String aKind, Object b, String bKind) {
    String _temp0 = intl.Intl.selectLogic(
      bKind,
      {
        'row': 'рядка $b',
        'other': 'стовпця $b',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      aKind,
      {
        'row': 'рядок $a',
        'other': 'стовпець $a',
      },
    );
    return '$cell не має кольору $_temp0, тож $_temp1 пофарбовано після нього.';
  }

  @override
  String exLayersLater(Object cell, Object value, Object a, String aKind, Object b, String bKind) {
    String _temp0 = intl.Intl.selectLogic(
      aKind,
      {
        'row': 'рядок $a',
        'other': 'стовпець $a',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      bKind,
      {
        'row': 'рядка $b',
        'other': 'стовпця $b',
      },
    );
    return '$cell має колір $value: $_temp0 пофарбовано після $_temp1, тож його $value перекриває клітинку.';
  }

  @override
  String exLayersLineColor(Object line, String kind, Object value, Object cell, Object other, String otherKind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'Рядок $line',
        'other': 'Стовпець $line',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      otherKind,
      {
        'row': 'рядка $other',
        'other': 'стовпця $other',
      },
    );
    return '$_temp0 має колір $value: він був після $_temp1, тож видний у $cell, а там $value.';
  }

  @override
  String exLayersRectangle(Object cell, Object value, Object a, String aKind, Object b, Object c, Object d) {
    String _temp0 = intl.Intl.selectLogic(
      aKind,
      {
        'row':
            'рядок $a пофарбовано після стовпця $b, стовпець $b — після рядка $c, а рядок $c — після стовпця $d, тож рядок $a був після стовпця $d',
        'other':
            'стовпець $a пофарбовано після рядка $b, рядок $b — після стовпця $c, а стовпець $c — після рядка $d, тож стовпець $a був після рядка $d',
      },
    );
    return '$cell має колір $value: $_temp0.';
  }

  @override
  String exLayersChain(Object a, String aKind, Object b, String bKind, Object c, String cKind) {
    String _temp0 = intl.Intl.selectLogic(
      aKind,
      {
        'row': 'Рядок $a',
        'other': 'Стовпець $a',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      bKind,
      {
        'row': 'рядка $b',
        'other': 'стовпця $b',
      },
    );
    String _temp2 = intl.Intl.selectLogic(
      bKind,
      {
        'row': 'рядок $b',
        'other': 'стовпець $b',
      },
    );
    String _temp3 = intl.Intl.selectLogic(
      cKind,
      {
        'row': 'рядка $c',
        'other': 'стовпця $c',
      },
    );
    String _temp4 = intl.Intl.selectLogic(
      aKind,
      {
        'row': 'рядок $a',
        'other': 'стовпець $a',
      },
    );
    String _temp5 = intl.Intl.selectLogic(
      cKind,
      {
        'row': 'рядка $c',
        'other': 'стовпця $c',
      },
    );
    return '$_temp0 пофарбовано після $_temp1, а $_temp2 — після $_temp3, тож $_temp4 був і після $_temp5.';
  }

  @override
  String exLayersOnly(Object cell, Object value) {
    return '$cell має колір $value: будь-який інший колір веде до суперечності.';
  }

  @override
  String exLayersOnlyLine(Object line, String kind, Object value) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'Рядок $line',
        'other': 'Стовпець $line',
      },
    );
    return '$_temp0 має колір $value: будь-який інший колір веде до суперечності.';
  }

  @override
  String exLayersSupposeLine(Object line, String kind, Object value) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядок $line',
        'other': 'стовпець $line',
      },
    );
    return 'Припустімо, що $_temp0 має колір $value.';
  }

  @override
  String exLayersRefutedLine(Object line, String kind, Object value) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'Рядок $line',
        'other': 'Стовпець $line',
      },
    );
    return '$_temp0 не може мати колір $value: це веде до суперечності.';
  }

  @override
  String exLayersFailEmpty(Object cell) {
    return 'Але тоді $cell не пасує жоден колір.';
  }

  @override
  String exLayersFailLine(Object line, String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $line',
        'other': 'стовпцю $line',
      },
    );
    return 'Але тоді $_temp0 не пасує жоден колір.';
  }

  @override
  String exLayersFailCycle(Object a, String aKind, Object b, String bKind) {
    String _temp0 = intl.Intl.selectLogic(
      aKind,
      {
        'row': 'рядок $a',
        'other': 'стовпець $a',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      bKind,
      {
        'row': 'рядок $b',
        'other': 'стовпець $b',
      },
    );
    return 'Але тоді $_temp0 і $_temp1 мали б бути пофарбовані кожен після іншого.';
  }

  @override
  String get starsName => 'Зірки';

  @override
  String get starsTagline => 'Дві зірки в рядку, стовпці й області';

  @override
  String get starsRules =>
      '• Поставте рівно дві зірки в кожен рядок, кожен стовпець і кожну кольорову область.\n• Зірки не можуть торкатися одна одної, навіть по діагоналі.\n\nТоркніться клітинки, щоб перебрати: порожньо → крапка (ваша позначка «тут зірки немає») → зірка. Правий клік — у зворотному порядку. Проведіть пальцем по клітинках, щоб позначити їх усі одразу. Довге натискання ставить крапки в усіх клітинках, де через поставлені зірки зірки вже бути не може.';

  @override
  String get famCrowns => 'Корони';

  @override
  String get famCrownsAbout => 'Корони чи зірки в кожному рядку, стовпці й області, і жодні не торкаються';

  @override
  String get tutStars1 =>
      'Поставте рівно дві зірки в кожен рядок, кожен стовпець і кожну кольорову область. Зірки не торкаються, навіть кутами. Зірок бракує лише у виділеному рядку: стовпці, де вже є дві зірки, і клітинки поруч із зіркою відпадають, тож лишаються дві клітинки. Торкніться кожної двічі: спершу крапка, потім зірка.';

  @override
  String get tutStars2 =>
      'Зірки ніколи не торкаються, навіть по діагоналі. Торкніться один раз, щоб поставити крапку (позначку «тут зірки немає») на кожну клітинку навколо цієї зірки.';

  @override
  String get tutStars2How =>
      'Торкніться кожної виділеної клітинки один раз: усі вони торкаються зірки, тож кожна отримує крапку.';

  @override
  String get tutStars3 =>
      'Решта клітинок цього рядка відпадає, і лишаються три вільні клітинки поспіль. Дві зірки, що не можуть торкатися, вміщаються лише на краях: поставте їх.';

  @override
  String get tutStars3How =>
      'Дві зірки, що не можуть торкатися, поміщаються в три клітинки поспіль лише на обох кінцях, а не посередині. Торкайтеся кожної з двох крайніх клітинок, доки не з\'явиться зірка.';

  @override
  String get tutStars4 =>
      'Тепер ціле поле. Ставте крапки там, де зірок бути не може, шукайте рядки, стовпці чи області, де вільних клітинок рівно стільки, скільки бракує зірок, і три вільні клітинки поспіль, де зірки стоять на краях. Довге натискання ставить крапки всюди, де через поставлені зірки зірок бути не може.';

  @override
  String get tutStarsS1 =>
      'Рахуйте області в смугах. Коли дві області цілком лежать у двох сусідніх рядках, їм потрібні всі чотири зірки цих рядків, тож решта клітинок цих двох рядків отримує крапки. Так само з одним чи трьома рядками і зі стовпцями. І навпаки: якщо у два рядки заходять лише дві області, поза цими рядками зірок у них немає.';

  @override
  String get tutStarsS2 =>
      'Подивіться, що зробила б зірка. Зірка ставить крапки навколо себе й рахується у своєму рядку, стовпці та області. Якщо тоді якомусь рядку, стовпцю чи області забракне місця для потрібних зірок, у клітинці крапка. Спробуйте на клітинках біля малої області.';

  @override
  String get tutStarsS3 =>
      'На складних полях іноді доводиться пробувати: припустіть, що в клітинці зірка, і йдіть за правилами. Якщо це веде до суперечності (дві зірки торкаються або рядку бракує місця), у клітинці крапка. Режим пояснень показує такі ланцюжки крок за кроком.';

  @override
  String exStarsSuppose(Object cell) {
    return 'Припустімо, що в $cell зірка.';
  }

  @override
  String exStarsRefuted(Object cell) {
    return 'У $cell крапка: зірка там веде до суперечності.';
  }

  @override
  String exStarsTouch(Object cell, Object a) {
    return 'У $cell крапка: вона торкається зірки в $a.';
  }

  @override
  String exStarsFull(Object cell, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'у рядку $unit',
        'col': 'у стовпці $unit',
        'other': 'в області з $unit',
      },
    );
    return 'У $cell крапка: $_temp0 вже є обидві зірки.';
  }

  @override
  String exStarsFill(Object cell, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'у рядку $unit',
        'col': 'у стовпці $unit',
        'other': 'в області з $unit',
      },
    );
    return 'У $cell зірка: $_temp0 лишилося рівно стільки вільних клітинок, скільки ще бракує зірок.';
  }

  @override
  String exStarsSqueeze(Object cell, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядка $unit',
        'col': 'стовпця $unit',
        'other': 'області з $unit',
      },
    );
    return 'У $cell зірка: без неї вільні клітинки $_temp0 не вмістять двох зірок, що не торкаються.';
  }

  @override
  String exStarsAttack(Object cell, String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $unit',
        'col': 'стовпцю $unit',
        'other': 'області з $unit',
      },
    );
    return 'У $cell крапка: зірка там не лишила б $_temp0 місця для потрібних зірок.';
  }

  @override
  String exStarsBandIn(Object cell, String kind, Object from, Object to) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'у рядку $from цілком лежить область, тож вона забирає обидві зірки рядка',
        'rows':
            'у рядках $from–$to цілком лежить стільки областей, скільки там рядків, тож вони забирають усі зірки цих рядків',
        'col': 'у стовпці $from цілком лежить область, тож вона забирає обидві зірки стовпця',
        'other':
            'у стовпцях $from–$to цілком лежить стільки областей, скільки там стовпців, тож вони забирають усі зірки цих стовпців',
      },
    );
    return 'У $cell крапка: $_temp0.';
  }

  @override
  String exStarsBandOut(Object cell, String kind, Object from, Object to) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'у рядок $from заходить лише одна область, тож обидві її зірки в цьому рядку',
        'rows': 'у рядки $from–$to заходить лише стільки областей, скільки там рядків, тож усі їхні зірки там',
        'col': 'у стовпець $from заходить лише одна область, тож обидві її зірки в цьому стовпці',
        'other': 'у стовпці $from–$to заходить лише стільки областей, скільки там стовпців, тож усі їхні зірки там',
      },
    );
    return 'У $cell крапка: $_temp0.';
  }

  @override
  String exStarsFailEmpty(String kind, Object unit) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $unit',
        'col': 'стовпцю $unit',
        'other': 'області з $unit',
      },
    );
    return 'Але тоді $_temp0 бракує місця для зірок.';
  }

  @override
  String exStarsFailClash(Object a, Object b) {
    return 'Але тоді зірки в $a і $b торкаються.';
  }

  @override
  String exStarsFailBand(String kind, Object from, Object to) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядку $from',
        'rows': 'рядкам $from–$to',
        'col': 'стовпцю $from',
        'other': 'стовпцям $from–$to',
      },
    );
    return 'Але тоді області не дають $_temp0 потрібної кількості зірок.';
  }

  @override
  String get parcelsName => 'Наділи';

  @override
  String get parcelsTagline => 'Поділіть землю на однакові наділи';

  @override
  String get parcelsRules =>
      '• Поділіть сітку на області, усі такого розміру, як указано під полем.\n• Число показує, скільки з чотирьох сторін його клітинки — межі. Край сітки теж вважається межею.\n• Кожна межа лежить між двома різними областями.\n\nТоркніться між двома точками, щоб провести межу, ще раз — щоб позначити її хрестиком (ваша позначка «одна область»), і ще раз — щоб очистити. Проводьте від точки до точки, щоб малювати кілька меж, або стирати їх, якщо почати на межі. Область, замкнена в потрібному розмірі, затінюється.';

  @override
  String parcelsRegionCells(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Області по $count клітинки',
      many: 'Області по $count клітинок',
      few: 'Області по $count клітинки',
      one: 'Області по $count клітинці',
    );
    return '$_temp0';
  }

  @override
  String get tutParcels1 =>
      'Поділіть сітку на області по 4 клітинки. Число показує, скільки сторін його клітинки — межі, і край сітки теж рахується. У цієї 1 вже є її єдина межа — край, тож три інші сторони відкриті: її область — чотири клітинки навколо неї. Торкніться між двома точками, щоб провести межу, або проведіть від точки до точки.';

  @override
  String get tutParcels2 =>
      'Шматок, у якому вже 4 клітинки, замикається межами. Між двома шматками, які разом мали б понад 4 клітинки, проходить межа, а шматок, якому ще бракує клітинок і який має лише один вихід, мусить ним скористатися. Торкніться сторони двічі, щоб поставити хрестик: позначку, що обидві клітинки в одній області.';

  @override
  String get tutParcels4 =>
      'Тепер ціле поле. Почніть із чисел, замикайте кожен шматок, що вже має всі клітинки, і розділяйте шматки, які стали б завеликими. Розмір областей указано під полем.';

  @override
  String get tutParcels3 =>
      'Подумайте про всі способи, як шматок ще може вирости. У 2 в куті вже є обидві межі — край, тож її область бере клітинки праворуч і знизу. Тому шматку бракує ще однієї клітинки: якщо взяти клітинку з іншою 2, у тієї 2 стало б три межі, тож лишається тільки вниз.';

  @override
  String get tutParcelsS1 =>
      'На справжньому полі: для шматка, якому ще треба рости, переберіть усі області потрібного розміру, якими він може стати, так, щоб числа в них були правильні. Сторона, що є межею в усіх них, — межа, а сторона всередині всіх них — відкрита.';

  @override
  String get tutParcelsS2 =>
      'На складних полях іноді доводиться пробувати: припустіть, що сторона — межа або ні, і йдіть за правилами. Якщо це веде до суперечності, наприклад, у числа забагато меж або область не ділиться на цілі області, правильний інший варіант. Режим пояснень показує такі ланцюжки крок за кроком.';

  @override
  String exParcelsClueDone(Object edge, Object cell, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'уже має всі свої межі ($count)',
      one: 'уже має свою єдину межу',
      zero: 'показує 0, тож жодна з її сторін не межа',
    );
    return '$edge — не межа: $cell $_temp0.';
  }

  @override
  String exParcelsClueNeed(Object edge, Object cell, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count межі',
      many: '$count меж',
      few: '$count межі',
      one: 'одну межу',
    );
    return '$edge — межа: $cell потрібно $_temp0, і саме стільки її сторін ще можуть нею бути.';
  }

  @override
  String exParcelsSamePiece(Object edge, Object a, Object b) {
    return '$edge — не межа: $a і $b уже в одній області.';
  }

  @override
  String exParcelsPieceFull(Object edge, Object cells, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинок',
      one: '$count клітинки',
    );
    return '$edge — межа: $cells уже складають цілу область із $_temp0.';
  }

  @override
  String exParcelsTooBig(Object edge, Object a, Object b, int total, int count) {
    return '$edge — межа: $a і $b разом мали б $total клітинок, більше, ніж $count в області.';
  }

  @override
  String exParcelsOneWayOut(Object edge, Object cells, int count) {
    return '$edge — не межа: $cells ще бракує клітинок до $count, і це їхній єдиний вихід.';
  }

  @override
  String exParcelsEveryWayBorder(Object edge, Object cells, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинок',
      one: '$count клітинки',
    );
    return '$edge — межа: за будь-якого способу виростити з $cells область із $_temp0 там проходить межа.';
  }

  @override
  String exParcelsEveryWayOpen(Object edge, Object cells, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинок',
      one: '$count клітинки',
    );
    return '$edge — не межа: будь-який спосіб виростити з $cells область із $_temp0 проходить крізь неї.';
  }

  @override
  String exParcelsFailClue(Object cell) {
    return 'Але тоді $cell не може отримати потрібну кількість меж.';
  }

  @override
  String exParcelsFailBig(Object cells, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинку',
    );
    return 'Але тоді $cells були б однією областю, у якій понад $_temp0.';
  }

  @override
  String exParcelsFailInside(Object a, Object b) {
    return 'Але тоді межа проходила б усередині однієї області, між $a і $b.';
  }

  @override
  String exParcelsFailArea(Object cell, int total, int count) {
    return 'Але тоді ділянку з $cell замкнено на $total клітинках, які не діляться на області по $count.';
  }

  @override
  String exParcelsFailNoWay(Object cells, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинок',
      one: '$count клітинки',
    );
    return 'Але тоді з $cells не виросте область із $_temp0.';
  }

  @override
  String exParcelsSupposeBorder(Object edge) {
    return 'Припустімо, що $edge — межа.';
  }

  @override
  String exParcelsSupposeOpen(Object edge) {
    return 'Припустімо, що $edge — не межа.';
  }

  @override
  String exParcelsRefutedBorder(Object edge) {
    return '$edge — не межа: межа там веде до суперечності.';
  }

  @override
  String exParcelsRefutedOpen(Object edge) {
    return '$edge — межа: якщо лишити її відкритою, виникає суперечність.';
  }

  @override
  String exParcelsGoOn(Object edge, Object other) {
    return '$edge — межа: межа біля $other не може просто обірватися, і це єдиний шлях, яким вона може йти далі.';
  }

  @override
  String exParcelsNoEnd(Object edge) {
    return '$edge — не межа: інші сторони, що сходяться на її кінці, відкриті, тож межа там просто обірвалася б.';
  }

  @override
  String exParcelsFailEnd(Object cells) {
    return 'Але тоді межа обірвалася б там, де сходяться $cells.';
  }

  @override
  String get tagDiagonal => 'діагональ, діагоналі, скісна риска, похилі лінії';

  @override
  String get slantName => 'Гілочки';

  @override
  String get slantTagline => 'Діагоналі, що ніколи не замикаються в петлю';

  @override
  String get slantRules =>
      '• Проведіть діагональ у кожній клітинці, від кута до кута, у будь-який бік.\n• Число на куті показує, скільки діагоналей його торкається (від 0 до 4). Кути на краю поля теж рахуються.\n• Діагоналі ніколи не замикаються в петлю.\n\nТоркніться клітинки, щоб перемикати: порожньо → \\ → /. Правий клік перемикає назад. Проведіть по клітинках, щоб дати їм усім ту саму діагональ.';

  @override
  String get tutSlant1 =>
      'Проведіть діагональ у кожній клітинці. Число на куті рахує діагоналі, що його торкаються. Цій 4 потрібно, щоб усі чотири клітинки навколо вказували на неї. Торкайтеся клітинки, щоб перемикати дві діагоналі.';

  @override
  String get tutSlant2 =>
      '0 означає, що жодна діагональ не торкається його кута, тож кожна клітинка навколо нахилена в інший бік. На краю поля в кута лише дві клітинки, а в кутах самого поля — одна.';

  @override
  String get tutSlant3 =>
      'Діагоналі ніколи не замикаються в петлю. Три сторони ромба вже проведено, тож остання клітинка мусить бути нахилена в інший бік.';

  @override
  String get tutSlant4 =>
      'Тепер справжнє поле. Почніть із нулів, четвірок і чисел на краю, і стежте, щоб не утворилося петлі.';

  @override
  String get tutSlantS1 =>
      'Два сусідні числа мають дві спільні клітинки, і кожна з них торкається рівно одного з них. Тож 1 поруч з 1 не отримує жодної діагоналі від інших своїх клітинок, а 3 поруч з 3 отримує всі. На цьому полі читайте сусідні числа разом.';

  @override
  String get tutSlantS2 =>
      'Коли ніщо інше не допомагає, спробуйте діагональ і простежте, куди вона веде. Якщо це закінчується петлею або числом, яке не виконати, клітинка нахилена в інший бік.';

  @override
  String exSlantSuppose(Object cell, Object diag) {
    return 'Припустімо, що в $cell $diag.';
  }

  @override
  String exSlantRefuted(Object cell, Object diag) {
    return '$cell отримує $diag: інша діагональ веде до суперечності.';
  }

  @override
  String exSlantDone(Object cell, Object diag, Object corner, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count на $corner вже має всі свої діагоналі',
      zero: '0 на $corner не бере жодної діагоналі',
    );
    return '$cell отримує $diag: $_temp0.';
  }

  @override
  String exSlantNeed(Object cell, Object diag, Object corner, int count) {
    return '$cell отримує $diag: $count на $corner потрібна кожна діагональ, яку ще можна отримати.';
  }

  @override
  String exSlantLoop(Object cell, Object diag, Object cells) {
    return '$cell отримує $diag: інша діагональ замкнула б петлю з $cells.';
  }

  @override
  String exSlantPair(Object cell, Object diag, Object first, Object second) {
    return '$cell отримує $diag: це потрібно для кожного способу виконати числа на $first і $second разом.';
  }

  @override
  String exSlantFailClue(Object corner, int count) {
    return 'Але тоді $count на $corner не виконати.';
  }

  @override
  String exSlantFailLoop(Object cells) {
    return 'Але тоді діагоналі замикають петлю: $cells.';
  }

  @override
  String exSlantFailStuck(Object cell) {
    return 'Але тоді $cell замкнула б петлю за будь-якої діагоналі.';
  }

  @override
  String exSlantFailPair(Object first, Object second) {
    return 'Але тоді числа на $first і $second не виконати обидва.';
  }

  @override
  String get tagTriangle => 'трикутник, трикутники, клин, клини, прямокутник, прямокутники, ромб';

  @override
  String get tagMirror => 'дзеркала, відбиття, віддзеркалення, світло, лазер';

  @override
  String get tagMonsters => 'монстри, чудовиська, привиди, вампіри, зомбі, страшне, Гелловін';

  @override
  String get wedgesName => 'Клини';

  @override
  String get wedgesTagline => 'Розріжте вільне місце на прямокутники';

  @override
  String get wedgesRules =>
      '• Деякі клітинки — стіни. Покладіть клин (половину клітинки, відрізану від кута до кута) в деякі інші клітинки.\n• Кожна вільна область, що лишилася, має бути прямокутником: прямим або нахиленим на 45°, як ромб.\n• Число на стіні показує, скільки клинів у клітинках поруч із нею (згори, знизу, ліворуч і праворуч). Стіни без числа нічого не кажуть.\n\nТоркніться клітинки, щоб перемикати чотири клини й крапку (без клина; крапки необов\'язкові). Правий клік перемикає назад. Довге натискання ставить крапки в усі порожні клітинки, куди клин уже не стане.';

  @override
  String get tutWedges1 =>
      'Деякі клітинки — стіни. Кладіть клини, половинки клітинки, відрізані від кута до кута, в інші клітинки так, щоб кожна вільна область була прямокутником. Число рахує клини поруч зі своєю стіною: цій 1 потрібен один, а самотній клин лишив би непрямі кути, тож клин отримують усі чотири клітинки, і вільна область стає ромбом. Торкайтеся клітинки, щоб перемикати клини.';

  @override
  String get tutWedges2 =>
      '0 означає, що поруч зі стіною немає клина, тож клітинка під нею лишається вільною. 1 однаково потрібен клин: знайдіть, де стоїть ромб.';

  @override
  String get tutWedges3 =>
      'Прямокутники можуть бути нахиленими й довшими в один бік, ніж в інший. Кожен кут вільної області має бути прямим, тож похила сторона тягнеться далі, аж поки не поверне.';

  @override
  String get tutWedges4 =>
      'Тепер справжнє поле. Почніть із чисел і придивіться до кутів біля стін і краю: кожен кут вільної області має бути прямим. Крапки для клітинок без клина необов\'язкові.';

  @override
  String get tutWedgesS1 =>
      'Іноді один кут сам нічого не вирішує, а два кути на відстані однієї сторони — так, бо в них спільні клітинки обабіч цієї сторони. Так само зі стіною з числом: переберіть усі способи поставити її клини так, щоб усі чотири її кути лишилися прямими.';

  @override
  String get tutWedgesS2 =>
      'Коли ніщо інше не допомагає, спробуйте клин (або жодного) у клітинці й простежте, куди це веде. Якщо все закінчується кутом, який не може бути прямим, чи числом, якого не виконати, клітинка отримує щось інше.';

  @override
  String exWedgesPoint(String kind, Object cell, Object value, Object corner) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'dot': '$cell має отримати клин',
        'other': '$cell не може мати $value',
      },
    );
    return '$_temp0: вільна область отримала б непрямий кут на $corner.';
  }

  @override
  String exWedgesDone(Object cell, Object wall, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count на $wall вже має всі свої клини',
      zero: '0 на $wall не бере жодного',
    );
    return '$cell не отримує клина: $_temp0.';
  }

  @override
  String exWedgesNeed(Object cell, Object wall, int count) {
    return '$cell має клин: $count на $wall потрібна кожна клітинка поруч, куди ще можна покласти клин.';
  }

  @override
  String exWedgesLast(Object cell, Object value) {
    return '$cell отримує $value: ніщо інше не підходить.';
  }

  @override
  String exWedgesPair(String kind, Object cell, Object value, Object first, Object second) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'dot': '$cell має отримати клин',
        'other': '$cell не може мати $value',
      },
    );
    return '$_temp0: інакше кути $first і $second, що за одну сторону один від одного, не можуть обидва бути прямими.';
  }

  @override
  String exWedgesRing(String kind, Object cell, Object value, Object wall, int count) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'dot': '$cell має отримати клин',
        'other': '$cell не може мати $value',
      },
    );
    return '$_temp0: інакше $count на $wall не виконати так, щоб усі чотири її кути були прямими.';
  }

  @override
  String exWedgesFailEmpty(Object cell) {
    return 'Але тоді в $cell нічого не підходить.';
  }

  @override
  String exWedgesFailPoint(Object corner) {
    return 'Але тоді вільна область отримала б непрямий кут на $corner.';
  }

  @override
  String exWedgesFailClue(Object wall, int count) {
    return 'Але тоді $count на $wall не виконати.';
  }

  @override
  String exWedgesFailPair(Object first, Object second) {
    return 'Але тоді кути $first і $second не можуть обидва бути прямими.';
  }

  @override
  String exWedgesFailRing(Object wall, int count) {
    return 'Але тоді $count на $wall не виконати так, щоб усі чотири її кути були прямими.';
  }

  @override
  String get slabsName => 'Плити';

  @override
  String get slabsTagline => 'Зафарбуйте прямокутники, а решта областей прямокутниками бути не мають';

  @override
  String get slabsRules =>
      '• Зафарбуйте деякі клітинки. Клітинки одного виду, що стикаються сторонами, утворюють область.\n• Кожна зафарбована область — прямокутник (або квадрат).\n• Жодна незафарбована область не є прямокутником.\n• Число показує, скільки клітинок у його області, зафарбованої чи ні. Клітинки з числами теж можна зафарбовувати.\n\nТоркніться клітинки, щоб перемикати: зафарбовано → крапка (ваша позначка «ця лишається незафарбованою») → порожньо. Правий клік перемикає назад. Довге натискання ставить крапки навколо кожного зафарбованого прямокутника, що вже має свою кількість клітинок. Крапки необов\'язкові: головоломку розв\'язано, щойно зафарбовано правильні клітинки.';

  @override
  String get tutSlabs1 =>
      'Зафарбуйте деякі клітинки. Клітинки одного виду, що стикаються сторонами, утворюють область: кожна зафарбована область має бути прямокутником, а жодна незафарбована — ні. Число показує, скільки клітинок у його області. 1 і 2 завжди зафарбовані, бо одна клітинка чи дві поруч завжди утворюють прямокутник. Кожній 2 тут бракує ще однієї зафарбованої клітинки, але клітинка між ними об\'єднала б обидві в область із трьох, тож вона лишається незафарбованою. Завершіть поле.';

  @override
  String get tutSlabs2 =>
      'Щойно область має всі клітинки, яких вимагає її число, кожна клітинка поруч із нею набуває іншого виду. Дві 2 поруч уже утворюють зафарбовану область із двох клітинок, тож клітинки навколо них лишаються незафарбованими. Торкніться клітинки двічі, щоб поставити крапку (вашу позначку, що вона незафарбована), а тоді завершіть поле.';

  @override
  String get tutSlabs3 =>
      'Незафарбована область ніколи не може бути прямокутником. 1 зафарбована, тож кутові клітинки поруч із нею незафарбовані. Сам по собі кожен кут був би квадратом з однієї клітинки, тож він мусить рости через свій єдиний вихід — клітинку під ним. Завершіть поле.';

  @override
  String get tutSlabs4 =>
      'Тепер справжнє поле. Почніть з 1 і 2 та пам\'ятайте, що зафарбована область заповнює весь прямокутник навколо себе: якщо три клітинки квадрата 2×2 зафарбовано, то й четверту теж.';

  @override
  String get tutSlabsS1 =>
      'Зафарбованому числу потрібен прямокутник його розміру, що поміщається. Сім клітинок утворюють лише лінію із семи, а вона не вміщається в поле шириною чотири клітинки, тож 7 лишається незафарбованою. Так само перебирайте всі прямокутники, якими може бути зафарбоване число: клітинки, які вкривають усі вони, зафарбовано, а клітинки, що лежать поруч з усіма, — ні.';

  @override
  String get tutSlabsS2 =>
      'Область незафарбованого числа може рости лише через клітинки, які не зафарбовано й де немає іншого числа, і лише так далеко, скільки клітинок їй ще бракує. Якщо вона не дотягується до досить клітинок, число зафарбоване; якщо дотягується рівно до стількох, усі вони незафарбовані. Скористайтеся обома ідеями на цьому полі.';

  @override
  String get tutSlabsS3 =>
      'Складне поле. Коли застрягнете, зафарбуйте клітинку й простежте наслідки: якщо якась область вийде не того розміру чи форми або числу забракне місця, ця клітинка незафарбована.';

  @override
  String exSlabsSupposeKeep(Object cell) {
    return 'Припустімо, $cell лишилася незафарбованою.';
  }

  @override
  String exSlabsRefutedShade(Object cell) {
    return '$cell незафарбована: якщо її зафарбувати, виникне суперечність.';
  }

  @override
  String exSlabsRefutedKeep(Object cell) {
    return '$cell зафарбовано: якщо лишити її незафарбованою, виникне суперечність.';
  }

  @override
  String exSlabsBox(Object cell, Object area) {
    return '$cell зафарбовано: зафарбована область у $area має бути прямокутником, а ця клітинка лежить у прямокутнику навколо неї.';
  }

  @override
  String exSlabsFullShade(Object cell, Object clue, int count) {
    return '$cell зафарбовано: незафарбована область числа $count у $clue уже має всі свої клітинки.';
  }

  @override
  String exSlabsFullKeep(Object cell, Object clue, int count) {
    return '$cell незафарбована: зафарбована область числа $count у $clue уже має всі свої клітинки.';
  }

  @override
  String exSlabsGrowShade(Object cell, Object clue, int count) {
    return '$cell зафарбовано: зафарбованій області числа $count у $clue бракує клітинок, і це її єдиний вихід.';
  }

  @override
  String exSlabsGrowKeep(Object cell, Object clue, int count) {
    return '$cell незафарбована: незафарбованій області числа $count у $clue бракує клітинок, і це її єдиний вихід.';
  }

  @override
  String exSlabsGrowRect(Object cell, Object area) {
    return '$cell незафарбована: незафарбована область у $area поки що прямокутник, тож мусить рости, і це її єдиний вихід.';
  }

  @override
  String exSlabsJoinBigShade(Object cell, Object clue, int count) {
    return '$cell зафарбовано: якби вона лишилася незафарбованою, область навколо числа $count у $clue стала б більшою за $count.';
  }

  @override
  String exSlabsJoinBigKeep(Object cell, Object clue, int count) {
    return '$cell незафарбована: якби її зафарбувати, зафарбована область навколо числа $count у $clue стала б більшою за $count.';
  }

  @override
  String exSlabsJoinMixShade(Object cell, Object a, Object b) {
    return '$cell зафарбовано: якби вона лишилася незафарбованою, різні числа в $a і $b опинилися б в одній області.';
  }

  @override
  String exSlabsJoinMixKeep(Object cell, Object a, Object b) {
    return '$cell незафарбована: якби її зафарбувати, різні числа в $a і $b опинилися б в одній області.';
  }

  @override
  String exSlabsCorner(Object cell, Object other) {
    return '$cell незафарбована: якби її зафарбувати, прямокутник зафарбованої області охопив би незафарбовану $other.';
  }

  @override
  String exSlabsSmall(Object cell, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'лише дві клітинки',
      one: 'лише одна клітинка',
    );
    return '$cell зафарбовано: у її області $_temp0, а це завжди прямокутник, тоді як незафарбована область не може ним бути.';
  }

  @override
  String exSlabsNoRect(Object cell, int count) {
    return '$cell незафарбована: сюди не вміщається жоден прямокутник розміром $count.';
  }

  @override
  String exSlabsRectIn(Object cell, Object clue, int count) {
    return '$cell зафарбовано: її вкриває кожен прямокутник, що підходить зафарбованому числу $count у $clue.';
  }

  @override
  String exSlabsRectOut(Object cell, Object clue, int count) {
    return '$cell незафарбована: кожен прямокутник, що підходить зафарбованому числу $count у $clue, лежить поруч із нею.';
  }

  @override
  String exSlabsReach(Object cell, int count) {
    return '$cell зафарбовано: якби вона лишилася незафарбованою, її область не набрала б $count.';
  }

  @override
  String exSlabsReachAll(Object cell, Object clue, int count) {
    return '$cell незафарбована: незафарбованій області числа $count у $clue потрібні всі клітинки, до яких вона ще може дотягтися.';
  }

  @override
  String exSlabsFailMix(Object a, Object b) {
    return 'Але тоді різні числа в $a і $b опиняються в одній області.';
  }

  @override
  String exSlabsFailBig(Object clue, int count) {
    return 'Але тоді область числа $count у $clue більша за $count.';
  }

  @override
  String exSlabsFailSize(Object clue, int count) {
    return 'Але тоді область числа $count у $clue замкнена з неправильною кількістю клітинок.';
  }

  @override
  String exSlabsFailShape(Object area) {
    return 'Але тоді зафарбована область у $area не прямокутник.';
  }

  @override
  String exSlabsFailRect(Object area) {
    return 'Але тоді незафарбована область у $area замкнена як прямокутник.';
  }

  @override
  String exSlabsFailNoRect(Object clue, int count) {
    return 'Але тоді зафарбованому числу $count у $clue не підходить жоден прямокутник.';
  }

  @override
  String exSlabsFailReach(Object clue, int count) {
    return 'Але тоді незафарбована область числа $count у $clue не може набрати $count.';
  }

  @override
  String get gladesName => 'Галявини';

  @override
  String get gladesTagline => 'Відкрийте прямокутники з числами, з\'єднані кутами';

  @override
  String get gladesRules =>
      '• Зафарбуйте деякі клітинки. Незафарбовані клітинки, що стикаються сторонами, утворюють область.\n• Кожна область — прямокутник (або квадрат) рівно з одним числом: скільки в ній клітинок.\n• Жоден блок 2×2 не зафарбований повністю.\n• Усі області утворюють одну мережу, де дотик кутами теж рахується. Зафарбовані клітинки не мусять бути з\'єднані.\n\nТоркніться клітинки, щоб перемикати: зафарбовано → крапка (ваша позначка «ця лишається незафарбованою») → порожньо. Правий клік перемикає назад. Довге натискання ставить крапки в кожній області, що вже має свою кількість клітинок, і в останній клітинці кожного блоку 2×2 із трьома зафарбованими. Крапки необов\'язкові: головоломку розв\'язано, щойно зафарбовано правильні клітинки.';

  @override
  String get tutGlades1 =>
      'Зафарбуйте деякі клітинки так, щоб кожна незафарбована область (клітинки, що стикаються сторонами) була прямокутником рівно з одним числом, яке показує, скільки в ній клітинок. 1 — це одна клітинка, тож усі клітинки поруч із нею зафарбовані. Двійці бракує ще однієї клітинки, і рости вона може лише в один бік. Розв\'яжіть поле.';

  @override
  String get tutGlades2 =>
      'Жоден блок 2×2 не може бути зафарбований повністю. Коли три клітинки блоку зафарбовані, четверта лишається незафарбованою, і вона мусить належати прямокутнику якогось числа. Так знайдіть область четвірки внизу, а тоді розв\'яжіть поле.';

  @override
  String get tutGlades3 =>
      'Усі незафарбовані області мають утворювати одну мережу, де дотик кутами теж рахується. Кожна 1 у кутку оточена зафарбованими клітинками з боків, тож дістатися решти може лише через клітинку навскіс від неї: ці клітинки лишаються незафарбованими. Розв\'яжіть поле.';

  @override
  String get tutGlades4 =>
      'Область завжди заповнює прямокутник навколо себе. Тож клітинка поруч з областю зафарбована, якщо без цього той прямокутник містив би два числа, більше клітинок, ніж каже число, або зафарбовану клітинку. Клітинка між 3 і 1 об\'єднала б обидва числа в одну область, тож її зафарбовано. Розв\'яжіть поле.';

  @override
  String get tutGlades5 =>
      'Тепер справжнє поле. Почніть з одиниць, лишайте незафарбованою четверту клітинку кожного блоку 2×2 із трьома зафарбованими і пам\'ятайте, що кожна область мусить дістатися інших, хоча б через кут.';

  @override
  String get tutGladesS1 =>
      'Область числа — це один прямокутник із такою кількістю клітинок. Спробуйте кожен прямокутник, яким вона може бути: він не може охоплювати зафарбовану клітинку чи інше число або торкатися ззовні незафарбованої клітинки. Клітинки, які вкриває кожен із них, незафарбовані, а клітинки поруч із кожним — зафарбовані. Так розмістіть четвірку.';

  @override
  String get tutGladesS2 =>
      'Ще дві ідеї для цього поля. Клітинка, до якої не дістає прямокутник жодного числа, зафарбована. А якщо зафарбування клітинки розрізало б незафарбовані клітинки на частини, що не можуть зустрітися навіть через кути, вона лишається незафарбованою.';

  @override
  String get tutGladesS3 =>
      'Складне поле. Коли застрягнете, зафарбуйте клітинку й простежте наслідки: якщо якийсь блок 2×2 стане повністю зафарбованим, область вийде не того розміру чи форми або незафарбовані клітинки розпадуться, ця клітинка незафарбована.';

  @override
  String exGladesPool(Object cell, Object area) {
    return '$cell незафарбована: решту блоку 2×2 у $area зафарбовано, а жоден блок не може бути зафарбований повністю.';
  }

  @override
  String exGladesBox(Object cell, Object area) {
    return '$cell незафарбована: незафарбована область у $area має бути прямокутником, а ця клітинка лежить у прямокутнику навколо неї.';
  }

  @override
  String exGladesFull(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'усі свої клітинки',
      one: 'свою одну клітинку',
    );
    return '$cell зафарбовано: область числа $count у $clue уже має $_temp0.';
  }

  @override
  String exGladesGrow(Object cell, Object clue, int count) {
    return '$cell незафарбована: області числа $count у $clue бракує клітинок, і це її єдиний вихід.';
  }

  @override
  String exGladesGrowNone(Object cell, Object area) {
    return '$cell незафарбована: незафарбована область у $area ще не має числа, і це її єдиний вихід.';
  }

  @override
  String exGladesJoinMix(Object cell, Object a, Object b) {
    return '$cell зафарбовано: якби вона лишилася незафарбованою, її область заповнила б прямокутник з обома числами в $a і $b.';
  }

  @override
  String exGladesJoinBig(Object cell, Object clue, int count) {
    return '$cell зафарбовано: якби вона лишилася незафарбованою, область числа $count у $clue заповнила б прямокутник із понад $count клітинок.';
  }

  @override
  String exGladesCorner(Object cell, Object other) {
    return '$cell зафарбовано: якби вона лишилася незафарбованою, її область заповнила б прямокутник, що охоплює зафарбовану $other.';
  }

  @override
  String exGladesIsolated(Object cell) {
    return '$cell зафарбовано: зафарбовані клітинки відрізають її від чисел, навіть через кути.';
  }

  @override
  String exGladesEscape(Object cell, Object area) {
    return '$cell незафарбована: це єдиний шлях, через сторону чи кут, яким незафарбовані клітинки біля $area дістануться решти.';
  }

  @override
  String exGladesCut(Object cell) {
    return '$cell незафарбована: якщо її зафарбувати, незафарбовані клітинки розпадуться на частини, що не зустрінуться навіть через кути.';
  }

  @override
  String exGladesRectIn(Object cell, Object clue, int count) {
    return '$cell незафарбована: її вкриває кожен прямокутник із $count клітинок, що підходить числу $count у $clue.';
  }

  @override
  String exGladesRectOut(Object cell, Object clue, int count) {
    return '$cell зафарбовано: кожен прямокутник, що підходить числу $count у $clue, лежить поруч із нею.';
  }

  @override
  String exGladesOrphan(Object cell) {
    return '$cell зафарбовано: до неї не дістає прямокутник жодного числа.';
  }

  @override
  String exGladesFailPool(Object area) {
    return 'Але тоді блок 2×2 у $area зафарбовано повністю.';
  }

  @override
  String exGladesFailMix(Object a, Object b) {
    return 'Але тоді числа в $a і $b опиняються в одній області.';
  }

  @override
  String exGladesFailBig(Object clue, int count) {
    return 'Але тоді область числа $count у $clue має понад $count клітинок.';
  }

  @override
  String exGladesFailShape(Object area) {
    return 'Але тоді незафарбована область у $area не може бути прямокутником.';
  }

  @override
  String exGladesFailSize(Object clue, int count) {
    return 'Але тоді область числа $count у $clue замкнена з неправильною кількістю клітинок.';
  }

  @override
  String exGladesFailNoNum(Object area) {
    return 'Але тоді незафарбована область у $area замкнена без числа.';
  }

  @override
  String exGladesFailNoRect(Object clue, int count) {
    return 'Але тоді жоден прямокутник із $count клітинок не підходить числу $count у $clue.';
  }

  @override
  String exGladesFailOrphan(Object cell) {
    return 'Але тоді до незафарбованої $cell не дістає прямокутник жодного числа.';
  }

  @override
  String get quarryName => 'Каменоломня';

  @override
  String get quarryTagline => 'Виріжте з поля кожен камінь набору';

  @override
  String get quarryRules =>
      '• Зафарбуйте клітинки кожного каменя, показаного під полем: кожен камінь один раз, повернутий або віддзеркалений як завгодно.\n• Камені не стикаються сторонами; дотик кутами дозволено.\n• Суцільний кружок — частина каменя, порожній кружок лишається незафарбованим.\n• Усі незафарбовані клітинки утворюють одну область, з\'єднану сторонами.\n\nТоркніться клітинки, щоб перемикати: зафарбовано → крапка (ваша позначка «ця лишається незафарбованою») → порожньо. Правий клік перемикає назад. Довге натискання ставить крапки біля кожного готового каменя. Камінь під полем блідне, поки на полі є область його форми. Крапки необов\'язкові: головоломку розв\'язано, щойно зафарбовано правильні клітинки.';

  @override
  String get tutQuarry1 =>
      'Зафарбуйте камені, показані під полем, кожен один раз, повернутий або віддзеркалений як завгодно. Суцільний кружок — частина каменя, порожній кружок лишається незафарбованим. Прямий камінь мусить накрити суцільний кружок, а порожній лишає йому лише одне положення. Розв\'яжіть поле.';

  @override
  String get tutQuarry2 =>
      'Камені не стикаються сторонами, лише кутами. Тож кожна клітинка поруч із покладеним каменем лишається незафарбованою, а інший камінь мусить триматися на відстані. Розв\'яжіть поле.';

  @override
  String get tutQuarry3 =>
      'Усі незафарбовані клітинки утворюють одну область. Клітинка, замурована каменями й краєм, не може лишитися незафарбованою, тож вона належить каменю. Розв\'яжіть поле.';

  @override
  String get tutQuarry4 =>
      'Незафарбовані клітинки мусять дістатися одна до одної. Порожній кружок угорі разом із сусідніми клітинками, яких не накриє жоден камінь, має лише один вихід: клітинку під собою. Тож вона лишається незафарбованою, і жоден камінь не може її накрити. Розв\'яжіть поле.';

  @override
  String get tutQuarry5 =>
      'Тепер справжнє поле. Шукайте, куди ще може лягти кожен камінь: клітинки, які накривають усі його положення, зафарбовані, клітинки поруч з усіма ними лишаються незафарбованими, і не розривайте незафарбовані клітинки.';

  @override
  String get tutQuarryS1 =>
      'Каменям потрібне місце одне для одного. Положення, у якому один камінь не лишає іншому жодного місця окремо й без дотику, відпадає. Розв\'яжіть поле.';

  @override
  String get tutQuarryS2 =>
      'Якщо зафарбування клітинки розрізало б незафарбовані клітинки на частини, вона лишається незафарбованою. Розв\'яжіть поле.';

  @override
  String get tutQuarryS3 =>
      'Складне поле. Коли застрягнете, зафарбуйте клітинку й простежте наслідки: якщо якийсь камінь більше ніде не вміщається або незафарбовані клітинки розпадуться, ця клітинка незафарбована. Це працює й навпаки.';

  @override
  String exQuarryFits(Object cell, Object piece) {
    return '$cell зафарбовано: хоч би де ще вмістився камінь $piece, він накриває цю клітинку.';
  }

  @override
  String exQuarryBeside(Object cell, Object piece) {
    return '$cell незафарбована: хоч би де ще вмістився камінь $piece, він лежить поруч із цією клітинкою, а камені не стикаються.';
  }

  @override
  String exQuarryOnly(Object cell, Object piece, Object other) {
    return '$cell зафарбовано: лише камінь $piece ще може накрити зафарбовану $other, і хоч би як він це робив, він накриває цю клітинку.';
  }

  @override
  String exQuarryOnlyBeside(Object cell, Object piece, Object other) {
    return '$cell незафарбована: лише камінь $piece ще може накрити зафарбовану $other, і хоч би як він це робив, він лежить поруч із цією клітинкою.';
  }

  @override
  String exQuarryOrphan(Object cell) {
    return '$cell незафарбована: жоден камінь більше на ній не вміщається.';
  }

  @override
  String exQuarryIsolated(Object cell, Object other) {
    return '$cell зафарбовано: зафарбовані клітинки відрізають її від незафарбованої $other.';
  }

  @override
  String exQuarryRoom(Object cell, Object piece) {
    return '$cell зафарбовано: хоч би де вмістився камінь $piece, лишаючи місце іншим каменям, він накриває цю клітинку.';
  }

  @override
  String exQuarryRoomBeside(Object cell, Object piece) {
    return '$cell незафарбована: хоч би де вмістився камінь $piece, лишаючи місце іншим каменям, він лежить поруч із цією клітинкою.';
  }

  @override
  String exQuarryFailNoRoom(Object piece) {
    return 'Але тоді камінь $piece ніде не вміщається.';
  }

  @override
  String exQuarryFailNoPiece(Object cell) {
    return 'Але тоді жоден камінь не вміщається на зафарбованій $cell.';
  }

  @override
  String get betweenName => 'Дужки';

  @override
  String get betweenTagline => 'Додайте числа між зафарбованими клітинками';

  @override
  String get betweenRules =>
      '• Зафарбуйте рівно дві клітинки в кожному рядку й стовпці.\n• Заповніть решту клітинок числами від 1 до N−2 (N — розмір сітки), кожним один раз у рядку й стовпці.\n• Число ліворуч від рядка чи над стовпцем — це сума чисел між двома його зафарбованими клітинками (0, коли вони поруч).\n\nВиберіть зафарбування або число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім значення. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get tutBetween1 =>
      'У кожному рядку й стовпці дві зафарбовані клітинки та числа 1, 2 і 3 по одному разу. Виберіть зафарбування чи число в палітрі й заповніть порожні клітинки.';

  @override
  String get tutBetween2 =>
      'Число ліворуч від рядка чи над стовпцем — це сума чисел між двома його зафарбованими клітинками. 0 ставить їх поруч. Найбільша сума, 1 + 2 + 3 = 6, потребує всіх чисел між ними, тож вони стоять на обох кінцях. Завершіть поле.';

  @override
  String get tutBetween3 =>
      'Коли зафарбовані клітинки рядка відомі, його підказка каже, які числа стоять між ними, а решта чисел іде назовні. Завершіть поле.';

  @override
  String get tutBetween4 =>
      'Тепер ціле поле. Думайте, де можуть бути зафарбовані клітинки, щоб числа між ними дали підказку, і позначайте олівцем, що ще може бути в клітинці.';

  @override
  String get tutBetweenS1 =>
      'Застрягли? Візьміть рядок чи стовпець із підказкою й переберіть усі способи розставити його зафарбовані клітинки й числа між ними, що пасують до ваших позначок. Значення, яке ніколи не потрапляє в клітинку, там можна викреслити.';

  @override
  String get tutBetweenS2 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одне з двох-трьох останніх значень (зафарбування теж рахується), і міркуйте далі; якщо дійдете до суперечності, викресліть це значення.';

  @override
  String exBetweenTwoShaded(Object cell, Object line, String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядок $line',
        'other': 'стовпець $line',
      },
    );
    return '$cell не зафарбовано: $_temp0 уже має дві зафарбовані клітинки.';
  }

  @override
  String exBetweenNaked(Object cell, Object value) {
    return 'У $cell має бути $value: усе інше там виключено.';
  }

  @override
  String exBetweenHidden(Object cell, Object value, Object line, String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'у рядку $line',
        'other': 'у стовпці $line',
      },
    );
    return 'У $cell має бути $value: це єдине місце для $value $_temp0.';
  }

  @override
  String exBetweenShadePair(Object cell, Object line, String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядка $line',
        'other': 'стовпця $line',
      },
    );
    return '$cell зафарбовано: це одна з двох клітинок $_temp0, які ще можна зафарбувати.';
  }

  @override
  String exBetweenSpan(Object cell, Object line, String kind, Object sum) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядок $line',
        'other': 'стовпець $line',
      },
    );
    return '$cell не зафарбовано: $_temp0 має $sum між зафарбованими клітинками, а жодна клітинка, яку можна зафарбувати, не стоїть від неї на такій відстані, щоб на це вистачило місця.';
  }

  @override
  String exBetweenSumOut(Object line, String kind, Object sum, Object digits, Object cell, Object gone) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядка $line',
        'other': 'стовпця $line',
      },
    );
    return 'Щоб між зафарбованими клітинками $_temp0 вийшло $sum, там можуть стояти лише $digits, тож у $cell не може бути $gone.';
  }

  @override
  String exBetweenSumIn(Object line, String kind, Object sum, Object cell, Object gone) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядка $line',
        'other': 'стовпця $line',
      },
    );
    return 'Кожен спосіб дати $sum між зафарбованими клітинками $_temp0 використовує $gone, тож у $cell, поза ними, не може бути $gone.';
  }

  @override
  String exBetweenLine(Object line, String kind, Object sum, Object cell, Object gone) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядок $line',
        'other': 'стовпець $line',
      },
    );
    return 'Жоден спосіб заповнити $_temp0 із $sum між зафарбованими клітинками не ставить $gone у $cell.';
  }

  @override
  String exBetweenFailEmpty(Object cell) {
    return 'Але тоді для $cell нічого не лишається.';
  }

  @override
  String exBetweenFailNoPlace(Object value, Object line, String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'у рядку $line',
        'other': 'у стовпці $line',
      },
    );
    return 'Але тоді для $value не лишається місця $_temp0.';
  }

  @override
  String exBetweenFailShade(Object line, String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядок $line',
        'other': 'стовпець $line',
      },
    );
    return 'Але тоді $_temp0 не може мати двох зафарбованих клітинок.';
  }

  @override
  String exBetweenFailLine(Object line, String kind, Object sum) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'рядок $line',
        'other': 'стовпець $line',
      },
    );
    return 'Але тоді $_temp0 уже не може мати $sum між зафарбованими клітинками.';
  }

  @override
  String get straightsName => 'Драбинки';

  @override
  String get straightsTagline => 'Заповніть кожен відрізок числами поспіль';

  @override
  String get straightsRules =>
      '• Заповніть порожні клітинки числами від 1 до N (N — розмір сітки), ніколи не повторюючи число в рядку чи стовпці.\n• Стіни ділять рядки й стовпці на відрізки клітинок. Кожен відрізок містить числа поспіль у будь-якому порядку, як-от 4, 2, 3.\n• Число на стіні не належить жодному відрізку, але все одно рахується для свого рядка й стовпця: там воно вже не може з’явитися.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім числа. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get tutStraights1 =>
      'Заповніть порожні клітинки числами від 1 до 4, не повторюючи число в рядку чи стовпці. Стіни ділять лінії на відрізки, і кожен відрізок містить числа поспіль у будь-якому порядку, як-от 3, 1, 2.';

  @override
  String get tutStraights2 =>
      'Число на стіні не належить жодному відрізку, але рахується для свого рядка й стовпця. Тут 4 не пускає 4 у верхній рядок, тож його відрізок із трьох клітинок містить 1, 2 і 3. Завершіть поле.';

  @override
  String get tutStraights3 =>
      'Деякі числа є в кожному проміжку, який може містити відрізок: чотири клітинки з чисел від 1 до 5 містять 1–4 або 2–5, тож завжди 2, 3 і 4. Цих чисел не може бути більше ніде в рядку чи стовпці відрізка. Завершіть поле.';

  @override
  String get tutStraights4 =>
      'Тепер ціле поле. Для кожного відрізка думайте, які проміжки чисел поспіль ще йому пасують, і позначайте олівцем, що ще може бути в клітинці.';

  @override
  String get tutStraightsS1 =>
      'Застрягли? Шукайте дві клітинки рядка чи стовпця, у яких можуть бути лише ті самі два числа (або три клітинки з трьома числами): цих чисел не може бути більше ніде в цій лінії. І переберіть усі способи заповнити відрізок за вашими позначками: число, яке ніколи не пасує клітинці, там можна викреслити.';

  @override
  String get tutStraightsS2 =>
      'Найважчі поля потребують припущення, яке можна спростувати. Припустіть, що в клітинці одне з двох-трьох останніх чисел, і міркуйте далі; якщо дійдете до суперечності, викресліть це число.';

  @override
  String exStraightsNaked(Object cell, Object value) {
    return 'У $cell має бути $value: усе інше там виключено.';
  }

  @override
  String exStraightsRange(Object run, Object digits, Object cell, Object gone) {
    return 'Відрізок $run містить числа поспіль, і з огляду на те, що ще може бути в його клітинках, серед них можуть бути лише $digits, тож у $cell не може бути $gone.';
  }

  @override
  String exStraightsSure(Object run, Object gone, Object cell, Object line, String kind) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'в рядку $line',
        'other': 'у стовпці $line',
      },
    );
    return 'Хоч би які числа поспіль містив відрізок $run, серед них є $gone, тож у $cell, деінде $_temp0, не може бути $gone.';
  }

  @override
  String exStraightsHidden(Object cell, Object value, Object run) {
    return 'У $cell має бути $value: відрізку $run потрібне $value, а жодна інша його клітинка його не вмістить.';
  }

  @override
  String exStraightsSubset(Object cells, Object digits, Object cell, Object line, String kind, Object gone) {
    String _temp0 = intl.Intl.selectLogic(
      kind,
      {
        'row': 'в рядку $line',
        'other': 'у стовпці $line',
      },
    );
    return 'У $cells можуть бути лише $digits, тож у $cell, деінде $_temp0, не може бути $gone.';
  }

  @override
  String exStraightsFill(Object run, Object gone, Object cell) {
    return 'Жоден спосіб заповнити відрізок $run різними числами поспіль, що пасують його клітинкам, не ставить $gone у $cell.';
  }

  @override
  String exStraightsFailEmpty(Object cell) {
    return 'Але тоді для $cell нічого не лишається.';
  }

  @override
  String exStraightsFailRun(Object run) {
    return 'Але тоді відрізок $run не може містити числа поспіль.';
  }

  @override
  String get ripplesName => 'Відлуння';

  @override
  String get ripplesTagline => 'Однакові числа тримають дистанцію';

  @override
  String get ripplesRules =>
      '• Заповніть кожну клітинку числом.\n• Область із k клітинок містить кожне число від 1 до k рівно один раз (в області з однієї клітинки стоїть 1).\n• Коли те саме число N двічі трапляється в рядку чи стовпці, між ними щонайменше N клітинок: дві 1 ніколи не стоять поруч, між двома 2 — дві клітинки або більше, і так далі.\n• Задані числа змінювати не можна.\n\nВиберіть число в палітрі й торкайтеся клітинок, щоб поставити його, або спершу торкніться клітинки, а потім числа. Кнопка з олівцем вмикає дрібні позначки. Довге натискання / правий клік очищає клітинку.';

  @override
  String get tutRipples1 =>
      'Кожна область із k клітинок містить числа від 1 до k по одному разу. Кожна виділена клітинка — остання порожня у своїй області: виберіть число, якого бракує, у палітрі й торкніться клітинки.';

  @override
  String get tutRipples2 =>
      'Однаковим числам у рядку чи стовпці потрібне місце: між ними щонайменше стільки клітинок, скільки саме число. Тож дві 1 ніколи не стоять поруч. Кожна виділена клітинка стоїть поруч з 1, тож у ній 2 її області з двох клітинок. Завершіть поле.';

  @override
  String get tutRipples3 =>
      'Більшим числам потрібно більше місця: між двома 3 щонайменше три клітинки, між двома 4 — чотири. Виділена клітинка надто близько до 1, 2 і 4 у своєму рядку й стовпці, тож у ній 3, якої ще бракує її області. Завершіть поле.';

  @override
  String get tutRipples4 =>
      'Тепер справжнє поле. Почніть із малих областей і великих чисел: вони виключають найбільше клітинок навколо. Позначки олівцем допомагають.';

  @override
  String get tutRipplesS1 =>
      'Вказівка: позначте, де область ще може поставити число. Якщо одна клітинка поза областю надто близько до всіх цих місць у їхніх рядках і стовпцях, цього числа в ній бути не може. А дві клітинки області, де можуть бути лише ті самі два числа, забирають їх в решти області.';

  @override
  String get tutRipplesS2 =>
      'Складне поле. Коли більше нічого не працює, виберіть клітинку лише з двома можливими числами й спробуйте одне: якщо незабаром якійсь області ніде поставити число, правильне інше.';

  @override
  String exRipplesNaked(Object cell, Object value) {
    return 'У $cell має бути $value: усі інші числа вже є в її області або надто близько в її рядку чи стовпці.';
  }

  @override
  String exRipplesHidden(Object cell, Object value) {
    return 'У $cell має бути $value: це єдине місце для $value в її області.';
  }

  @override
  String exRipplesPointing(Object cell, Object value, Object region) {
    return 'У $cell не може бути $value: вона надто близько, у рядку чи стовпці, до всіх клітинок, де область з $region ще може мати $value.';
  }

  @override
  String exRipplesPair(Object a, Object b, Object v1, Object v2) {
    return '$a і $b ділять між собою $v1 і $v2, тож інші клітинки їхньої області їх не мають.';
  }

  @override
  String exRipplesFailEmpty(Object cell) {
    return 'Але тоді для $cell не лишається жодного числа.';
  }

  @override
  String exRipplesFailNoPlace(Object region, Object value) {
    return 'Але тоді в області з $region не лишається місця для $value.';
  }

  @override
  String exRipplesAlone(Object cell) {
    return 'У $cell має бути 1: її область — лише ця одна клітинка.';
  }

  @override
  String get ninesName => 'Мох';

  @override
  String get ninesTagline => 'Зафарбуйте клітинки, щоб кожне число рахувало зафарбовані навколо себе';

  @override
  String get ninesRules =>
      '• Зафарбуйте деякі клітинки.\n• Число показує, скільки клітинок зафарбовано у квадраті 3×3 навколо нього, разом із його власною: до дев\'яти, біля краю до шести, а в куті до чотирьох.\n• Клітинки з числами теж можна зафарбовувати. Про власну клітинку число не каже нічого особливого, а просто рахує її, як інші.\n\nТоркніться клітинки, щоб перемикати: зафарбовано → крапка (ваша позначка «ця лишається незафарбованою») → порожньо. Правий клік перемикає назад. Довге натискання на число завершує його квадрат, коли все ясно: ставить крапки в решті клітинок, якщо число вже має всі свої зафарбовані, або зафарбовує решту, якщо йому потрібні вони всі. Крапки необов\'язкові: головоломку розв\'язано, щойно зафарбовано правильні клітинки.';

  @override
  String get tutNines1 =>
      'Кожне число рахує зафарбовані клітинки у квадраті 3×3 навколо себе, разом зі своєю. У куті від цього квадрата лишаються тільки чотири клітинки, тож числу 4 потрібні вони всі. Зафарбуйте їх, і ту, що з числом, теж, а потім перевірте інші кути: кожен уже має своє число, тож більше нічого не зафарбовано.';

  @override
  String get tutNines2 =>
      'Навколо 0 немає зафарбованих клітинок, і його власна теж не зафарбована. Торкніться клітинки двічі, щоб поставити крапку: це ваша позначка, що вона лишається незафарбованою. Тоді для 5 посередині лишається рівно п\'ять клітинок, тож їй потрібні вони всі.';

  @override
  String get tutNines3 =>
      'Біля краю у квадраті шість клітинок, тож числу 6 потрібні вони всі. Тоді обидві 2 вже мають свої зафарбовані клітинки, а решта їхніх квадратів лишається незафарбованою. Довге натискання на число саме завершує такий квадрат: спробуйте на 6, а потім на обох 2.';

  @override
  String get tutNines4 =>
      'Тепер справжнє поле. Почніть з великих чисел на краях і в кутах, з 9 і 0, а потім дивіться на числа поруч із клітинками, які вже визначили.';

  @override
  String get tutNinesS1 =>
      'Порівнюйте два числа, чиї квадрати перекриваються. Увесь квадрат числа 1 ліворуч лежить усередині квадрата числа 4 посередині. 1 допускає там одну зафарбовану клітинку, тож решту три 4 знаходить у правому стовпці: лише ці клітинки в них не спільні. Зафарбуйте цей стовпець і розв\'яжіть поле до кінця.';

  @override
  String get tutNinesS2 =>
      'Порівняння працює в обидва боки. Якщо числу треба більше, ніж сусіднє допускає у спільних клітинках, різниця припадає на клітинки, які рахує лише воно; коли вона дорівнює їхній кількості, зафарбуйте їх усі. А якщо сусіднє число вже дає у спільних клітинках усе, що першому потрібно, то клітинки, які рахує лише перше, не зафарбовано.';

  @override
  String get tutNinesS3 =>
      'Складне поле. Коли порівняння чисел більше не допомагає, припустіть, що клітинку зафарбовано, і простежте наслідки: якщо якесь число дістане забагато зафарбованих клітинок або не зможе набрати достатньо, ця клітинка незафарбована. Так само й навпаки.';

  @override
  String exNinesFull(Object cell, Object clue, int count) {
    return '$cell зафарбовано: числу $count у $clue потрібні всі ще відкриті клітинки його квадрата.';
  }

  @override
  String exNinesDone(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$cell залишається: число $count у $clue вже має свої $count зафарбованої клітинки.',
      many: '$cell залишається: число $count у $clue вже має свої $count зафарбованих клітинок.',
      few: '$cell залишається: число $count у $clue вже має свої $count зафарбовані клітинки.',
      one: '$cell залишається: число 1 у $clue вже має свою зафарбовану клітинку.',
      zero: '$cell залишається: у квадраті числа 0 у $clue немає зафарбованих клітинок.',
    );
    return '$_temp0';
  }

  @override
  String exNinesPairShade(Object cell, Object clue, int count, Object other, int count2, int need, int most) {
    return '$cell зафарбовано: числу $count у $clue бракує ще $need, а число $count2 у $other допускає у спільних клітинках щонайбільше $most. Тож числу $count потрібні всі відкриті клітинки, які в них не спільні.';
  }

  @override
  String exNinesPairKeep(Object cell, Object clue, int count, Object other, int count2, int least) {
    return '$cell залишається: числу $count2 у $other треба ще щонайменше $least у клітинках, спільних із числом $count у $clue, а числу $count більше й не треба. Тож відкриті клітинки, які в них не спільні, залишаються.';
  }

  @override
  String exNinesFailMany(Object clue, int count) {
    return 'Але тоді число $count у $clue має у своєму квадраті більше зафарбованих клітинок, ніж $count.';
  }

  @override
  String exNinesFailFew(Object clue, int count) {
    return 'Але тоді число $count у $clue вже не набере стільки зафарбованих клітинок: буде менше ніж $count.';
  }

  @override
  String exNinesFailPair(Object clue, int count, Object other, int count2) {
    return 'Але тоді число $count у $clue і число $count2 у $other не можуть бути правильними разом: одному треба у спільних клітинках більше зафарбованих, ніж допускає інше.';
  }

  @override
  String get cavernName => 'Грот';

  @override
  String get cavernTagline =>
      'Заповнюйте скелею від краю, доки кожне число бачитиме стільки вільних клітинок, скільки каже';

  @override
  String get cavernRules =>
      '• Заповніть деякі клітинки скелею. Контур рухається разом із нею й показує, що ще вільне.\n• Кожне число показує, скільки вільних клітинок воно бачить по горизонталі й вертикалі, разом із собою: уздовж свого рядка і стовпця до першої скелі або краю.\n• У клітинках із числами скелі не буває.\n• Вільні клітинки утворюють одну область, з\'єднану сторонами.\n• Кожна скеля дістається краю поля через інші скелі, сторона до сторони. Окремих скель усередині немає.\n\nТоркніться клітинки, щоб перебрати: скеля → крапка (ваша позначка «вільна») → порожньо. Правий клік перебирає назад. Проведіть пальцем, щоб заповнити кілька клітинок. Довге натискання ставить крапки в кожній клітинці, яку бачить число, коли скеля вже обмежила його погляд рівно його числом, і заповнює клітинки, які скеля відрізала від чисел. Крапки необов\'язкові: головоломку розв\'язано, щойно скеля стоїть у потрібних клітинках.';

  @override
  String get tutCavern1 =>
      'Кожне число рахує вільні клітинки, які воно бачить уздовж свого рядка і стовпця, разом із собою, до першої скелі або краю. Самі числа ніколи не стають скелею. 4 вже бачить чотири клітинки: себе, 2 поруч і дві 3 під собою. Тож ліворуч її погляд зупиняється: торкніться тієї клітинки, щоб заповнити її скелею. Іншим числам теж уже досить, тож закрийте і їхні погляди.';

  @override
  String get tutCavern2 =>
      'Порахуйте, як далеко число може бачити щонайбільше. 5 могла б бачити щонайбільше п\'ять клітинок: себе і чотири навколо. Тож усі вони вільні. Тепер кожна 3 бачить свої три клітинки, і скеля в кутах закриває їхній погляд. Розв\'яжіть поле до кінця.';

  @override
  String get tutCavern3 =>
      'Вільні клітинки утворюють одну область, з\'єднану сторонами. Спершу поставте скелю поруч із трійками. Нижній правий кут тоді не бачить жодне число, але скеля відрізає його від вільних клітинок, тож там теж скеля.';

  @override
  String get tutCavern4 =>
      'Кожна скеля має дістатися краю поля через інші скелі, сторона до сторони. Коли 2 закриє свій погляд, скеля над нижнім рядом із числами матиме лише один шлях до краю: виділену клітинку. Розв\'яжіть поле до кінця.';

  @override
  String get tutCavern5 =>
      'Тепер справжнє поле. Почніть із чисел, які ледве бачать досить далеко, і з тих, що вже бачать усе, що можуть. Потім шукайте скелі, яким лишився один шлях до краю.';

  @override
  String get tutCavernS1 =>
      'Вільні клітинки ніколи не торкаються лише кутами, і скелі теж: обхідний шлях, що їх з\'єднує, замкнув би одну з двох інших клітинок. Тож коли дві клітинки навскіс вільні, а одна з клітинок між ними — скеля, то друга вільна. Так само і зі скелями. Придивіться до виділених клітинок.';

  @override
  String get tutCavernS2 =>
      'Перебирайте всі способи розподілити число між чотирма напрямками так, щоб кожен погляд закінчувався на краю або на клітинці, де може бути скеля. Клітинка, яку бачить кожен спосіб, вільна; де зупиняється кожен спосіб, там скеля. Шукайте й вузькі місця: клітинка, яка розрізала б вільні клітинки надвоє, вільна, а клітинка, що є для якоїсь скелі єдиним шляхом до краю, — скеля.';

  @override
  String get tutCavernS3 =>
      'Складне поле. Коли застрягнете, заповніть клітинку скелею й дивіться, що буде далі: якщо якесь число бачить замало чи забагато клітинок, якісь вільні клітинки відрізано або якусь скелю замкнено, ця клітинка вільна.';

  @override
  String exCavernSupposeRock(Object cell) {
    return 'Припустімо, $cell — скеля.';
  }

  @override
  String exCavernSupposeOpen(Object cell) {
    return 'Припустімо, $cell вільна.';
  }

  @override
  String exCavernRefutedRock(Object cell) {
    return '$cell вільна: скеля тут веде до суперечності.';
  }

  @override
  String exCavernRefutedOpen(Object cell) {
    return '$cell — скеля: якщо лишити вільною, виникне суперечність.';
  }

  @override
  String exCavernReach(Object cell, Object clue, int count) {
    return '$cell вільна: число $count у $clue не бачить досить клітинок в інших напрямках, тож бачить щонайменше аж сюди.';
  }

  @override
  String exCavernClose(Object cell, Object clue, int count) {
    return '$cell — скеля: число $count у $clue вже бачить у цьому напрямку стільки клітинок, скільки може, тож його погляд зупиняється тут.';
  }

  @override
  String exCavernCornerOpen(Object cell, Object a, Object b) {
    return '$cell вільна: інакше вільні клітинки $a і $b торкалися б тут лише кутами, а обхідний шлях, що їх з\'єднує, замкнув би одну зі скель між ними.';
  }

  @override
  String exCavernCornerRock(Object cell, Object a, Object b) {
    return '$cell — скеля: інакше скелі $a і $b торкалися б тут лише кутами, а вільні клітинки між ними, з\'єднані в обхід, замкнули б одну з них.';
  }

  @override
  String exCavernExitOpen(Object cell, Object other) {
    return '$cell вільна: це єдиний шлях від $other до інших вільних клітинок.';
  }

  @override
  String exCavernExitRock(Object cell, Object other) {
    return '$cell — скеля: це єдиний шлях від скелі в $other до краю.';
  }

  @override
  String exCavernSealedOpen(Object cell) {
    return '$cell вільна: вільні клітинки відрізають її від краю, а скеля має діставатися краю.';
  }

  @override
  String exCavernSealedRock(Object cell) {
    return '$cell — скеля: скеля вже відрізає її від інших вільних клітинок.';
  }

  @override
  String exCavernWaysOpen(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинку',
    );
    return '$cell вільна: її бачить кожен спосіб, у який число $count у $clue бачить рівно $_temp0.';
  }

  @override
  String exCavernWaysRock(Object cell, Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинку',
    );
    return '$cell — скеля: кожен спосіб, у який число $count у $clue бачить рівно $_temp0, зупиняє його погляд тут.';
  }

  @override
  String exCavernCutOpen(Object cell) {
    return '$cell вільна: скеля тут розрізала б вільні клітинки надвоє.';
  }

  @override
  String exCavernCutRock(Object cell) {
    return '$cell — скеля: якби вона була вільною, якась скеля вже не дісталася б краю.';
  }

  @override
  String exCavernFailMany(Object clue, int count) {
    return 'Але тоді число $count у $clue бачить більше клітинок, ніж $count.';
  }

  @override
  String exCavernFailFew(Object clue, int count) {
    return 'Але тоді число $count у $clue не бачить достатньо клітинок: менше ніж $count.';
  }

  @override
  String exCavernFailCorner(Object a, Object b, Object c, Object d) {
    return 'Але тоді $a і $b торкаються лише кутами, і $c і $d теж: одну зі скель замкнено або вільні клітинки розрізано.';
  }

  @override
  String exCavernFailWays(Object clue, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинку',
    );
    return 'Але тоді число $count у $clue не може бачити рівно $_temp0: жоден погляд потрібної довжини не закінчується на краю чи на клітинці, де може бути скеля.';
  }

  @override
  String exCavernFailApart(Object a, Object b) {
    return 'Але тоді $a і $b відрізано одна від одної.';
  }

  @override
  String exCavernFailShut(Object a) {
    return 'Але тоді скеля в $a не може дістатися краю.';
  }

  @override
  String get hauntName => 'Привиди';

  @override
  String get hauntTagline => 'Знайдіть привидів, вампірів і зомбі в лабіринті дзеркал';

  @override
  String get hauntRules =>
      '• Поставте привида, вампіра або зомбі в кожну клітинку без дзеркала.\n• Кожне число на краю дивиться вглиб поля вздовж свого рядка чи стовпця, повертаючи біля кожного дзеркала. Воно рахує монстрів, яких бачить на цьому шляху.\n• Вампіра видно лише напряму, до першого дзеркала. Привида видно лише в дзеркалі, після хоча б одного. Зомбі видно завжди.\n• Якщо шлях проходить клітинку двічі, її монстр рахується щоразу, коли його видно.\n• Числа під полем показують, скільки всього монстрів кожного виду.\n\nТоркніться числа, щоб побачити його шлях: суцільний там, де воно дивиться напряму, пунктирний після дзеркала. Довге натискання записує олівцем у кожну порожню клітинку монстрів, яких там ще допускають числа, кожне окремо.';

  @override
  String get tutHaunt1 =>
      'У кожній клітинці буде привид, вампір або зомбі: торкайтеся клітинки, щоб перебирати їх. Число на краю рахує монстрів, яких бачить уздовж свого рядка чи стовпця. Напряму видно вампірів і зомбі, а привидів — ні. Біля першого стовпця стоїть 0, тож в обох його клітинках привиди. Під полем показано, скільки монстрів кожного виду: вампірів тут немає, тож решта — зомбі.';

  @override
  String get tutHaunt2 =>
      'Дзеркала повертають погляд. Після дзеркала все навпаки: привидів видно, а вампірів — ні. Зомбі видно завжди. Торкніться числа, щоб побачити його шлях: суцільний там, де воно дивиться напряму, пунктирний після дзеркала. Виділену клітинку справа видно напряму, а згори — в дзеркалі, і обидва числа — 1: з обох боків видно лише зомбі. Заповніть решту.';

  @override
  String get tutHaunt3 =>
      'Рахуйте за підсумками під полем. Коли всіх монстрів одного виду поставлено, в інших клітинках їх немає. А коли для виду лишилося рівно стільки клітинок, скільки треба, він стоїть у кожній із них. Виконаний підсумок тьмяніє. Заповніть поле.';

  @override
  String get tutHaunt4 =>
      'Три дзеркала квадратом повертають погляд назад у клітинку, з якої він прийшов. Числа над виділеною клітинкою і ліворуч від неї проходять її двічі: спершу напряму, потім у дзеркалах. Зомбі там рахується двічі, а привид чи вампір — лише раз. Торкніться цих чисел, щоб це побачити, а тоді заповніть поле.';

  @override
  String get tutHaunt5 =>
      'Тепер справжнє поле. Почніть із нулів і з чисел, які не можуть бути більшими. Допоможуть позначки олівцем: довге натискання записує, які монстри ще можуть бути в кожній клітинці.';

  @override
  String get tutHauntS1 =>
      'Числа на двох кінцях шляху дивляться на ті самі клітинки, але бачать їх по-різному: вампір перед першим дзеркалом рахується лише з одного кінця, і привид там теж. Клітинки між двома дзеркалами з обох кінців видно в дзеркалі. Тож не зупиняйтеся на одному числі: переберіть способи заповнити клітинки, які підходять обом одразу, і відкиньте кожного монстра, що не трапляється в жодному з них.';

  @override
  String get tutHauntS2 =>
      'Складне поле. Коли застрягнете, візьміть клітинку, де лишилося два монстри, і припустіть одного з них. Якщо тоді якесь число бачить забагато чи замало монстрів або підсумок не сходиться, там інший.';

  @override
  String exHauntMany(Object cell, Object value, int count, Object end) {
    return 'У $cell не може бути $value: число $count біля $end бачило б забагато монстрів.';
  }

  @override
  String exHauntFew(Object cell, Object value, int count, Object end) {
    return 'У $cell не може бути $value: число $count біля $end бачило б замало монстрів.';
  }

  @override
  String exHauntTotalDone(Object value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усіх $value уже поставлено ($count): в інших клітинках їх немає.',
      zero: 'На цьому полі немає жодного $value.',
    );
    return '$_temp0';
  }

  @override
  String exHauntTotalNeed(Object cell, Object value, int count) {
    return 'У $cell стоїть $value: клітинок для всіх $value лишилося рівно стільки, скільки треба ($count).';
  }

  @override
  String exHauntLast(Object cell, Object value) {
    return 'У $cell стоїть $value: нічого іншого не лишилося.';
  }

  @override
  String exHauntFill(Object cell, Object value, int count, Object end, int count2, Object end2) {
    return 'У $cell не може бути $value: з ним жоден спосіб заповнити цю лінію не підходить одразу числу $count біля $end і числу $count2 біля $end2.';
  }

  @override
  String exHauntFailEmpty(Object cell) {
    return 'Але тоді в $cell нічого не підходить.';
  }

  @override
  String exHauntFailMany(int count, Object end) {
    return 'Але тоді число $count біля $end бачить забагато монстрів.';
  }

  @override
  String exHauntFailFew(int count, Object end) {
    return 'Але тоді число $count біля $end бачить замало монстрів.';
  }

  @override
  String exHauntFailTotalMany(Object value, int count) {
    return 'Але тоді забагато $value (має бути $count).';
  }

  @override
  String exHauntFailTotalFew(Object value, int count) {
    return 'Але тоді для всіх $value не вистачає клітинок (має бути $count).';
  }

  @override
  String exHauntFailFill(int count, Object end, int count2, Object end2) {
    return 'Але тоді число $count біля $end і число $count2 біля $end2 не можуть справдитися разом.';
  }
}
