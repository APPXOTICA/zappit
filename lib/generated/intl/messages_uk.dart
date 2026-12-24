// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a uk locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'uk';

  static String m0(site) => "Додати ${site} до обраного";

  static String m1(count) => "Назад на ${count} с";

  static String m2(browser) =>
      "${browser} не відповів. Перевірте, чи браузер відкритий.";

  static String m3(name) => "Канал: ${name}";

  static String m4(current, total) => "Розділ ${current}/${total}";

  static String m5(browser) => "Підключено до ${browser}";

  static String m6(count) => "Уперед на ${count} с";

  static String m7(count) => "Безкоштовно: ${count} дн.";

  static String m8(count) => "Безкоштовно: ${count} міс.";

  static String m9(count) => "Безкоштовно: ${count} тиж.";

  static String m10(count) => "Безкоштовно: ${count} р.";

  static String m11(price) => "Лише ${price}/міс.";

  static String m12(count) => "${count} хв";

  static String m13(time) => "Новий код через ${time}";

  static String m14(url) =>
      "Відкрийте ${url} у браузері на комп’ютері, щоб установити розширення Zappit.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "Крок ${current} з ${total}";

  static String m17(platforms) => "Керуйте ${platforms} зі смартфона";

  static String m18(site) => "Відкрити ${site}";

  static String m19(browser) => "Відкрито в ${browser}";

  static String m20(browser) => "Відкриваємо в ${browser}…";

  static String m21(price) => "${price} / міс.";

  static String m22(price) => "${price} / рік";

  static String m23(date) =>
      "Безкоштовний пробний доступ до Pro діє до ${date}. Оформіть підписку до його завершення, щоб без перерви користуватися всіма функціями Pro.";

  static String m24(proName) =>
      "Пробний доступ до Pro закінчився. Оформіть підписку ${proName}, щоб і далі користуватися всіма функціями Pro.";

  static String m25(days) =>
      "Користуйтеся всіма функціями Zappit Pro безкоштовно ${days} дн. Жодних платежів і автоматичних списань.";

  static String m26(date) => "Пробний доступ до Pro діє до ${date}";

  static String m27(proName) => "${proName} відновлено";

  static String m28(site) => "Видалити ${site} з обраного";

  static String m29(site) => "${site} видалено з обраного";

  static String m30(site) => "Перемістити ${site}";

  static String m31(percent) => "Вигода ${percent}%";

  static String m32(number) => "Сезон ${number}";

  static String m33(count) => "${count} с";

  static String m34(site) => "Налаштування ${site}";

  static String m35(count) =>
      "Знову 1x. Без Pro ця швидкість доступна ${count} с.";

  static String m36(browser) => "Підключено до ${browser}";

  static String m37(browser) => "Не підключено до ${browser}";

  static String m38(price, date) =>
      "Безкоштовний період закінчується завтра. ${date} буде списано ${price}. Якщо не хочете продовжувати, скасуйте підписку до цього дня.";

  static String m39(price) =>
      "Спочатку безкоштовний період, потім ${price}/рік.";

  static String m40(count, price) =>
      "Спочатку безкоштовно ${count} дн., потім ${price}/рік.";

  static String m41(count, price) =>
      "Спочатку безкоштовно ${count} міс., потім ${price}/рік.";

  static String m42(count, price) =>
      "Спочатку безкоштовно ${count} р., потім ${price}/рік.";

  static String m43(count) => "Далі · через ${count} с";

  static String m44(count) => "Пробний Voice Boost, лишилося ${count} с";

  static String m45(count) =>
      "Voice Boost вимкнено. Без Pro Voice Boost доступний ${count} с.";

  static String m46(proName) => "🎉 ${proName} активовано! 🤗";

  static String m47(number) => "Вікно ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "Кількість повторів A-B Loop",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "A-B Loop недоступний у прямих трансляціях",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Підключення"),
    "adBadge": MessageLookupByLibrary.simpleMessage("РЕКЛАМА"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage("Усі категорії"),
    "allSites": MessageLookupByLibrary.simpleMessage("Усі сайти"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "У вас уже є ця підписка. Спробуйте «Відновити покупки».",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Назад"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "Браузер не відповідає",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Дозвольте доступ до камери в налаштуваннях, щоб відсканувати код.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Камера зараз недоступна.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Скасувати"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Підписку можна скасувати будь-коли в налаштуваннях підписок.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Не вдалося завантажити сторінку",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Це відео не можна відкрити на телефоні",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Браузер недоступний",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "Це відео не можна перемотувати",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("Мова субтитрів"),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Субтитри внизу",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Субтитри посередині",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage(
      "Субтитри вгорі",
    ),
    "captions": MessageLookupByLibrary.simpleMessage("Субтитри"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Субтитри вимкнено"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Субтитри ввімкнено"),
    "categories": MessageLookupByLibrary.simpleMessage("Категорії"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Натисніть зірочку біля категорії, щоб додати її сюди.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Розділи"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Під час реклами не можна перемикати розділи",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Перевірте підключення до інтернету й спробуйте ще раз.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Перевірте підключення й спробуйте ще раз.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Виберіть наступне відео",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Очистити"),
    "close": MessageLookupByLibrary.simpleMessage("Закрити"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Підключити новий браузер",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Спочатку підключіться до браузера",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Підключено"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Зв’язатися з нами"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Будь ласка, не видаляйте інформацію нижче.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Не вдалося отримати посилання на відео",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Не вдалося завантажити серії",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Не вдалося завантажити плейлист",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Не вдалося відкрити посилання",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Не вдалося прочитати варіанти якості на сторінці.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Видалити"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Відключити"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Відключити цей телефон",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Цей телефон більше не керуватиме комп’ютером. Щоб підключити його знову, відскануйте QR-код на комп’ютері.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Униз"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Введіть посилання, що починається з http або https",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Серії"),
    "error": MessageLookupByLibrary.simpleMessage("Помилка"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Не вдалося знайти цю кнопку на сторінці",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Під час реклами це недоступно",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "Кінцева точка має бути пізніше за початкову",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Щось пішло не так"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Не вдається відкрити це посилання",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Браузер не вибрано",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Відео не відтворюється",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Сайт не застосував зміну",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Цей сайт цього не підтримує",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "Початкова точка має бути раніше за кінцеву",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Цю вкладку вже закрито",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Вийти з повноекранного режиму",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "Розширення Zappit оновилося. Перезавантажте сторінку в браузері на комп’ютері, щоб і далі користуватися всіма кнопками.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("Запитання й відповіді"),
    "favorites": MessageLookupByLibrary.simpleMessage("Обране"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Натисніть зірочку біля сайту, щоб додати його сюди.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Покадрово"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Безкоштовний період"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Усі функції відкрито",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("На весь екран"),
    "generalSettings": MessageLookupByLibrary.simpleMessage(
      "Загальні налаштування",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Зрозуміло"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Сховати чат"),
    "home": MessageLookupByLibrary.simpleMessage("Головна"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("Більші субтитри"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "Це останнє відео в плейлисті",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Докладніше"),
    "left": MessageLookupByLibrary.simpleMessage("Ліворуч"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Вставте посилання на відео й натисніть «Надіслати». Воно відкриється в новій вкладці браузера.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("ЕФІР"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Цю трансляцію не можна перемотати назад",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Швидкість під час утримання",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Кінець повтору"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Повтор вимкнено"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Повтор увімкнено"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Початок повтору"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Керувати підпискою",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Цей плейлист безкінечно додає нові відео, тому його не можна повторювати",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Цей плейлист безкінечно додає нові відео, тому його не можна перемішати",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("На місяць"),
    "mute": MessageLookupByLibrary.simpleMessage("Вимкнути звук"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Наступний розділ"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Наступна серія"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Наступний кадр"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Наступна вкладка"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Наступне відео"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Немає підключеного браузера. Відкрийте браузер із розширенням Zappit і спробуйте ще раз.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Відкрийте на комп’ютері підключений браузер.\n2. Якщо він не підключається, натисніть значок Zappit на панелі інструментів браузера.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Категорій не знайдено",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "У надісланому немає посилання",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Більше вкладок немає"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage(
      "Наступної серії немає",
    ),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage(
      "Немає відкритих вкладок",
    ),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Немає попередньої сторінки",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Для цього сайту поки немає налаштувань.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "Це відео не має субтитрів",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Ні, дякую"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "На цій сторінці немає відео.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Недоступно під час реклами",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Недоступно для фотодописів",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Не підключено"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage("Відео не знайдено"),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "На цьому екрані немає відео. Виберіть іншу вкладку або вставте посилання на відео.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Немає чого відновлювати",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Для цього облікового запису не знайдено активної підписки Zappit Pro.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Додати розширення",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Додано"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Підключіться до комп’ютера",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Підключіть телефон",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Пульт підключено",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Відскануйте цей код у застосунку Zappit на телефоні.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Забудьте про мишу."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Ваші телефони"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Перевірте підключення до інтернету. Zappit перепідключиться сам.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Натискання кнопки відтворення/паузи в застосунку Zappit ставить відео на ноутбуці на паузу й знову запускає його",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "У браузері вводиться zappit.tv/get і додається розширення Zappit",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Спочатку додайте розширення Zappit у браузер",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Натискання значка Zappit у браузері, потім сканування QR-коду телефоном",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Натисніть значок Zappit на панелі інструментів браузера, потім скануйте QR-код. Коли з’єднання буде встановлено, запустіть відео на YouTube і побачите магію!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage(
      "Відскануйте QR-код",
    ),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Натискання значка Zappit на панелі інструментів браузера",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage(
      "Повтор A-B",
    ),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Покадрово",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Пропуск реклами",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage("Швидкість"),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Почати"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Не бачите значка Zappit?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Не бачите значка Zappit? Відкриває відповідь у розділі «Запитання й відповіді»",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Далі"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "Відкрити QR-сканер",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Надіслати посилання для встановлення",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Пауза, перемотування й пропуск реклами просто з ліжка.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Відкрити посилання"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Відкрити посилання в браузері",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Термін дії коду минув. Відскануйте новий код на комп’ютері.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Цей код уже недійсний. Відскануйте новий код на комп’ютері.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Цей код уже використано. Відскануйте новий код на комп’ютері.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Не вдалося підключитися. Перевірте підключення до інтернету й спробуйте ще раз.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Як установити розширення",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "До цього комп’ютера вже підключено 5 телефонів. Відкрийте Zappit на одному з інших підключених телефонів і натисніть «Відключити цей телефон» у розділі «Більше». Якщо доступу до інших телефонів немає, у розширенні Zappit на комп’ютері відкрийте «Налаштування» й натисніть «Скинути».",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Підключіться до розширення браузера",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Вставити"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Вставити посилання"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Вставте посилання на відео",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Пауза"),
    "paymentPending": MessageLookupByLibrary.simpleMessage("Оплата очікується"),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "Pro ввімкнеться, щойно оплату буде підтверджено.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Назва телефону"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Введіть назву."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Показується в розширенні Zappit на комп’ютері.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Вибрати вкладку"),
    "play": MessageLookupByLibrary.simpleMessage("Відтворити"),
    "playInApp": MessageLookupByLibrary.simpleMessage("Продовжити на телефоні"),
    "playNow": MessageLookupByLibrary.simpleMessage("Дивитися зараз"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Спочатку ввімкніть відео в браузері",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Відтворюється"),
    "playlist": MessageLookupByLibrary.simpleMessage("Плейлист"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Цей плейлист не можна повторювати",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Цей плейлист не можна перемішати",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage(
      "Попередній розділ",
    ),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Попередній кадр"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Попередня вкладка"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Попереднє відео"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Політика конфіденційності",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Натискання на кнопки початку й кінця на телефоні позначають A і B, і фрагмент між ними повторюється на ноутбуці більше трьох разів",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "Натискання на 2×, а потім на 0,5× на телефоні прискорюють, а потім сповільнюють відео на ноутбуці",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "На телефоні «Пропустити рекламу» пропускає рекламу на ноутбуці, а натискання на розділ переносить відео до нього",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Коли відео на паузі, обертання коліщатка на телефоні рухає м’яч на ноутбуці по одному кадру",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Коли на телефоні ввімкнено повтор, відео на ноутбуці починається знову після кожного завершення, більше трьох разів",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "Якщо ввімкнути Voice Boost на телефоні, голос на ноутбуці стає гучнішим, а фонова музика тихішою, і він лишається ввімкненим",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Розкрийте всі можливості пульта",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Показує, як це працює",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "Необмежений A-B Loop",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Позначте початок і кінець, і цей фрагмент повторюватиметься скільки завгодно. Безкоштовно — не більше 3 повторів.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Вибір будь-якої швидкості відтворення",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "Усі швидкості від 0,5× до 3×. Безкоштовно доступні 1× і 1,25×.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Спеціальні пульти для підтримуваних сайтів",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Кнопки для кожного сайту: «Пропустити рекламу» й розділи на YouTube, «Пропустити заставку» й серії на Netflix та інше.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Коліщатко покадрового перегляду",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Поставте відео на паузу й обертайте коліщатко, щоб переходити на один кадр. Різко прокрутіть, щоб рухатися швидше.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Необмежений повтор відео",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Відтворюйте все відео знову і знову. Безкоштовно — не більше 3 повторів.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Необмежений Voice Boost",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "Голоси виділяються на тлі музики й шуму. Безкоштовно — по 10 секунд, із Pro працює постійно.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Дякуємо, що спробували Zappit Pro! Оформіть підписку, щоб і далі без перерви користуватися всіма функціями Pro.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Пробний доступ до Pro закінчився",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Пробний доступ до Pro закінчиться завтра",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Підписка Pro закінчилася",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Розкрийте всі можливості пульта.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage(
      "Покупку скасовано",
    ),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Кошти не списано. Можна спробувати знову будь-коли.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage(
      "Не вдалося здійснити покупку",
    ),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Покупку не активовано",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "Оплата пройшла, але Pro ще не ввімкнувся. Спробуйте «Відновити покупки».",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "На цьому пристрої або в цьому обліковому записі покупки заборонені.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "Якість не змінилася",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Оцінити Zappit"),
    "reload": MessageLookupByLibrary.simpleMessage("Перезавантажити"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Нагадати"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage(
      "Налаштування пульта",
    ),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Натисніть і утримуйте елемент, потім перетягніть, щоб змінити порядок",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Повтор вимкнено"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage("Повтор вимкнено"),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Повтор увімкнено"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Плейлист повторюється",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Дивитися спочатку"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "Не вдалося відновити",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Відновити покупки",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Праворуч"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "Zappit не може підключитися до цієї сторінки. Завершіть роботу Safari й відкрийте його знову.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Зберегти"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage("Пошук категорій"),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Крок перемотування"),
    "select": MessageLookupByLibrary.simpleMessage("Вибрати"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Нічого не відтворюється",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Натисніть будь-яке відео на комп’ютері, щоб увімкнути його. Тоді тут з’явиться пульт.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Надіслати"),
    "settings": MessageLookupByLibrary.simpleMessage("Налаштування"),
    "showChat": MessageLookupByLibrary.simpleMessage("Показати чат"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage(
      "Перемішування вимкнено",
    ),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Перемішування вимкнено",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage(
      "Перемішування ввімкнено",
    ),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Плейлист відтворюється у випадковому порядку",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Веб"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Пропустити рекламу"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Пропустити заставку"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Пропустити переказ"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("Менші субтитри"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Натисніть, щоб дізнатися, як увімкнути звук.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Чому немає звуку?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Звук"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Почати безкоштовний період",
    ),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Під час покупки сталася помилка. Спробуйте ще раз трохи згодом.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "Зараз покупка недоступна. Спробуйте пізніше.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Оформити підписку"),
    "success": MessageLookupByLibrary.simpleMessage("Готово"),
    "support": MessageLookupByLibrary.simpleMessage("Підтримка"),
    "supportedSites": MessageLookupByLibrary.simpleMessage(
      "Підтримувані сайти",
    ),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Для цих сайтів є спеціальний пульт. На будь-яких інших сайтах Zappit працює як звичайний пульт.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Підключити"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Після підключення до нового браузера цей телефон від’єднається від поточного браузера.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Більше"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Пульт"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Вкладки"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Натисніть, щоб і далі користуватися всіма функціями Pro.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("Розповісти другові"),
    "termsOfService": MessageLookupByLibrary.simpleMessage(
      "Умови використання",
    ),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Режим кінотеатру"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Нагадування про безкоштовний період",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Нагадування перед кінцем безкоштовного періоду",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Нагадати за день до кінця безкоштовного періоду, щоб оплата не стала несподіванкою?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Безкоштовний період Zappit Pro скоро закінчиться",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Нагадування про безкоштовний період",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Повторити"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Спочатку вимкніть A-B Loop",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Посібник"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Недоступно"),
    "undo": MessageLookupByLibrary.simpleMessage("Скасувати"),
    "unmute": MessageLookupByLibrary.simpleMessage("Увімкнути звук"),
    "untitled": MessageLookupByLibrary.simpleMessage("Без назви"),
    "up": MessageLookupByLibrary.simpleMessage("Угору"),
    "upNext": MessageLookupByLibrary.simpleMessage("Далі"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Перейти на Pro"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Якість відео"),
    "view": MessageLookupByLibrary.simpleMessage("Переглянути"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Voice Boost недоступний під час реклами",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage(
      "Voice Boost вимкнено",
    ),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost увімкнено",
    ),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost увімкнено: голоси чути краще",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Це відео не підтримує Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Тихіше"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Гучніше"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "Чекаємо на браузер…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Переглянути ще раз"),
    "watching": MessageLookupByLibrary.simpleMessage("Ви дивитеся"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("На рік"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("браузері"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Підключено!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage(
      "Немає підключення до інтернету",
    ),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("Головна YouTube"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Курси"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Завантаження"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Огляд"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Ігри"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Історія"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Хайп"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage(
      "Відео, які сподобалися",
    ),
    "ytLive": MessageLookupByLibrary.simpleMessage("Наживо"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("Спонсорство"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Музика"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Плейлисти"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Подкасти"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Підписки"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Відео"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Переглянути пізніше"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Ви"),
  };
}
