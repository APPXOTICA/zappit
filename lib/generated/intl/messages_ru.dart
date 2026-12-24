// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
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
  String get localeName => 'ru';

  static String m0(site) => "Добавить ${site} в избранное";

  static String m1(count) => "Назад на ${count} с";

  static String m2(browser) =>
      "${browser} не ответил. Проверьте, что браузер открыт.";

  static String m3(name) => "Канал: ${name}";

  static String m4(current, total) => "Глава ${current}/${total}";

  static String m5(browser) => "Подключено к ${browser}";

  static String m6(count) => "Вперёд на ${count} с";

  static String m7(count) => "Бесплатно: ${count} дн.";

  static String m8(count) => "Бесплатно: ${count} мес.";

  static String m9(count) => "Бесплатно: ${count} нед.";

  static String m10(count) => "Бесплатно: ${count} г.";

  static String m11(price) => "Всего ${price}/мес.";

  static String m12(count) => "${count} мин";

  static String m13(time) => "Новый код через ${time}";

  static String m14(url) =>
      "Откройте ${url} в браузере на компьютере, чтобы установить расширение Zappit.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "Шаг ${current} из ${total}";

  static String m17(platforms) => "Управляйте ${platforms} с телефона";

  static String m18(site) => "Открыть ${site}";

  static String m19(browser) => "Открыто в ${browser}";

  static String m20(browser) => "Открываем в ${browser}…";

  static String m21(price) => "${price} / мес.";

  static String m22(price) => "${price} / год";

  static String m23(date) =>
      "Бесплатный доступ к Pro действует до ${date}. Оформите подписку до его окончания, чтобы без перерыва пользоваться всеми функциями Pro.";

  static String m24(proName) =>
      "Бесплатный доступ к Pro закончился. Оформите ${proName}, чтобы и дальше пользоваться всеми функциями Pro.";

  static String m25(days) =>
      "Пользуйтесь всеми функциями Zappit Pro бесплатно ${days} дн. Без привязки карты и автосписаний.";

  static String m26(date) => "Pro бесплатно до ${date}";

  static String m27(proName) => "${proName} восстановлен";

  static String m28(site) => "Удалить ${site} из избранного";

  static String m29(site) => "${site} удалён из избранного";

  static String m30(site) => "Переместить ${site}";

  static String m31(percent) => "Выгода ${percent}%";

  static String m32(number) => "Сезон ${number}";

  static String m33(count) => "${count} с";

  static String m34(site) => "Настройки ${site}";

  static String m35(count) =>
      "Снова 1x. Без Pro эта скорость доступна ${count} с.";

  static String m36(browser) => "Подключено к ${browser}";

  static String m37(browser) => "Не подключено к ${browser}";

  static String m38(price, date) =>
      "Бесплатный пробный период заканчивается завтра. ${date} будет списано ${price}. Если не хотите продолжать, отмените подписку до этого дня.";

  static String m39(price) =>
      "Сначала бесплатный пробный период, затем ${price}/год.";

  static String m40(count, price) =>
      "Сначала бесплатно ${count} дн., затем ${price}/год.";

  static String m41(count, price) =>
      "Сначала бесплатно ${count} мес., затем ${price}/год.";

  static String m42(count, price) =>
      "Сначала бесплатно ${count} г., затем ${price}/год.";

  static String m43(count) => "Далее · через ${count} с";

  static String m44(count) => "Пробный Voice Boost, осталось ${count} с";

  static String m45(count) =>
      "Voice Boost выключен. Без Pro Voice Boost доступен ${count} с.";

  static String m46(proName) => "🎉 ${proName} активирован! 🤗";

  static String m47(number) => "Окно ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "Число повторов A-B Loop",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "A-B Loop недоступен в прямых эфирах",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Подключение"),
    "adBadge": MessageLookupByLibrary.simpleMessage("РЕКЛАМА"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage("Все категории"),
    "allSites": MessageLookupByLibrary.simpleMessage("Все сайты"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "У вас уже есть эта подписка. Попробуйте «Восстановить покупки».",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Назад"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "Браузер не отвечает",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Разрешите доступ к камере в настройках, чтобы отсканировать код.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Камера сейчас недоступна.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Отмена"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Подписку можно отменить в любой момент.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить страницу",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Это видео нельзя открыть на телефоне",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Браузер недоступен",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "Это видео нельзя перематывать",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("Язык субтитров"),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Субтитры снизу",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Субтитры посередине",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage(
      "Субтитры сверху",
    ),
    "captions": MessageLookupByLibrary.simpleMessage("Субтитры"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Субтитры выключены"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Субтитры включены"),
    "categories": MessageLookupByLibrary.simpleMessage("Категории"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Нажмите на звёздочку у категории, чтобы добавить её сюда.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Главы"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Во время рекламы нельзя переключать главы",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Проверьте подключение к интернету и попробуйте ещё раз.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Проверьте подключение и попробуйте ещё раз.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Выберите следующее видео",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Очистить"),
    "close": MessageLookupByLibrary.simpleMessage("Закрыть"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Подключить новый браузер",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Сначала подключитесь к браузеру",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Подключено"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Связаться с нами"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Пожалуйста, не удаляйте информацию ниже.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Не удалось получить ссылку на видео",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить серии",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Не удалось загрузить плейлист",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Не удалось открыть ссылку",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Не удалось прочитать варианты качества на странице.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Удалить"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Отключить"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Отключить этот телефон",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Этот телефон больше не будет управлять компьютером. Чтобы подключить его снова, отсканируйте QR-код на компьютере.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Вниз"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Введите ссылку, которая начинается с http или https",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Серии"),
    "error": MessageLookupByLibrary.simpleMessage("Ошибка"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Не удалось найти эту кнопку на странице",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Во время рекламы это недоступно",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "Конечная точка должна быть позже начальной",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Что-то пошло не так"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Не удаётся открыть эту ссылку",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage("Браузер не выбран"),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Видео не воспроизводится",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Сайт не применил изменение",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Этот сайт не поддерживает эту функцию",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "Начальная точка должна быть раньше конечной",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Эта вкладка уже закрыта",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Выйти из полноэкранного режима",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "Расширение Zappit обновилось. Перезагрузите вкладку в браузере, чтобы снова пользоваться всеми функциями пульта.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("Вопросы и ответы"),
    "favorites": MessageLookupByLibrary.simpleMessage("Избранное"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Нажмите на звёздочку у сайта, чтобы добавить его сюда.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Покадрово"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Пробный период"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Все функции открыты",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Во весь экран"),
    "generalSettings": MessageLookupByLibrary.simpleMessage("Общие настройки"),
    "gotIt": MessageLookupByLibrary.simpleMessage("Понятно"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Скрыть чат"),
    "home": MessageLookupByLibrary.simpleMessage("Главная"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("Субтитры крупнее"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "Это последнее видео в плейлисте",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Подробнее"),
    "left": MessageLookupByLibrary.simpleMessage("Влево"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Вставьте ссылку на видео и нажмите «Отправить». Она откроется в новой вкладке браузера.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("ЭФИР"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Этот эфир нельзя перемотать назад",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Скорость при удержании",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Конец повтора"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Повтор выключен"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Повтор включён"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Начало повтора"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Управлять подпиской",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Этот плейлист бесконечно добавляет новые видео, поэтому его нельзя повторять",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Этот плейлист бесконечно добавляет новые видео, поэтому его нельзя перемешать",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("На месяц"),
    "mute": MessageLookupByLibrary.simpleMessage("Выключить звук"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Следующая глава"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Следующая серия"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Следующий кадр"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Следующая вкладка"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Следующее видео"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Нет подключённого браузера. Откройте браузер с расширением Zappit и попробуйте ещё раз.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Откройте на компьютере подключённый браузер.\n2. Если он не подключается, нажмите значок Zappit на панели инструментов браузера.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Категории не найдены",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "В отправленном тексте нет ссылки",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Больше вкладок нет"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage(
      "Следующей серии нет",
    ),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Нет открытых вкладок"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Нет предыдущей страницы",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Для этого сайта пока нет настроек.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "У этого видео нет субтитров",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Нет, спасибо"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "На этой странице нет видео.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Недоступно во время рекламы",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Недоступно для фотопубликаций",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Не подключено"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage("Видео не найдено"),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "На этом экране нет видео. Выберите другую вкладку или вставьте ссылку на видео.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Нечего восстанавливать",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "В этом аккаунте не найдено активной подписки Zappit Pro.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Добавить расширение",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Добавлено"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Подключитесь к компьютеру",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Подключите телефон",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Пульт подключён",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Отсканируйте этот код в приложении Zappit на телефоне.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Забудьте про мышь."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Ваши телефоны"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Проверьте подключение к интернету. Zappit переподключится сам.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Нажатие кнопки воспроизведения/паузы в приложении Zappit ставит видео на ноутбуке на паузу и снова запускает его",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "В браузере вводится zappit.tv/get и добавляется расширение Zappit",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Сначала добавьте расширение Zappit в браузер",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Нажатие на значок Zappit в браузере, затем сканирование QR-кода телефоном",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Нажмите значок Zappit на панели инструментов браузера, затем отсканируйте QR-код. Когда подключение установится, запустите видео на YouTube и увидите волшебство!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage(
      "Отсканируйте QR-код",
    ),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Нажатие на значок Zappit на панели инструментов браузера",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage(
      "Повтор A-B",
    ),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Покадрово",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Пропуск рекламы",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage("Скорость"),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Начать"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Не видите значок Zappit?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Не видите значок Zappit? Открывает ответ в разделе «Вопросы и ответы»",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Далее"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "Открыть QR-сканер",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Отправить ссылку для установки",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Пауза, перемотка и пропуск рекламы прямо из кровати.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Открыть ссылку"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Открыть ссылку в браузере",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Срок действия кода истёк. Отсканируйте новый код на компьютере.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Этот код больше недействителен. Отсканируйте новый код на компьютере.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Этот код уже использован. Отсканируйте новый код на компьютере.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось подключиться. Проверьте подключение к интернету и попробуйте ещё раз.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Как установить расширение",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "К этому компьютеру уже подключено 5 телефонов. Откройте Zappit на одном из других подключённых телефонов и нажмите «Отключить этот телефон» в разделе «Ещё». Если у вас нет доступа к другим телефонам, нажмите «Сбросить» в разделе «Настройки» расширения Zappit на компьютере.",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Подключитесь к расширению браузера",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Вставить"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Вставить ссылку"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Вставьте ссылку на видео",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Пауза"),
    "paymentPending": MessageLookupByLibrary.simpleMessage(
      "Платёж обрабатывается",
    ),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "Pro включится, как только оплата будет подтверждена.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Имя телефона"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Введите имя."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Показывается в расширении Zappit на компьютере.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Выбрать вкладку"),
    "play": MessageLookupByLibrary.simpleMessage("Воспроизвести"),
    "playInApp": MessageLookupByLibrary.simpleMessage("Продолжить на телефоне"),
    "playNow": MessageLookupByLibrary.simpleMessage("Смотреть сейчас"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Сначала включите видео в браузере",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Воспроизводится"),
    "playlist": MessageLookupByLibrary.simpleMessage("Плейлист"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Этот плейлист нельзя повторять",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Этот плейлист нельзя перемешать",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage("Предыдущая глава"),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Предыдущий кадр"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Предыдущая вкладка"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Предыдущее видео"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Политика конфиденциальности",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Нажатия на кнопки начала и конца на телефоне отмечают A и B, и фрагмент между ними повторяется на ноутбуке больше трёх раз",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "Нажатия на 2×, а затем на 0,5× на телефоне ускоряют, а затем замедляют видео на ноутбуке",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "На телефоне «Пропустить рекламу» пропускает рекламу на ноутбуке, а нажатие на главу переносит видео к ней",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Когда видео на паузе, вращение колеса на телефоне двигает мяч на ноутбуке по одному кадру",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Когда на телефоне включён повтор, видео на ноутбуке начинается заново после каждого окончания, больше трёх раз",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "Если включить Voice Boost на телефоне, голос на ноутбуке становится громче, а фоновая музыка тише, и он остаётся включённым",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Раскройте все возможности пульта",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Показывает, как это работает",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "Безлимитный A-B Loop",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Отметьте начало и конец, и этот фрагмент будет повторяться сколько угодно. Бесплатно — не больше 3 повторов.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Выбор любой скорости воспроизведения",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "Все скорости от 0,5× до 3×. Бесплатно доступны 1× и 1,25×.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Специальные пульты для поддерживаемых сайтов",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Кнопки для каждого сайта: «Пропустить рекламу» и главы на YouTube, «Пропустить заставку» и серии на Netflix и многое другое.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Колесо покадровой перемотки",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Поставьте видео на паузу и вращайте колесо, чтобы переходить на один кадр. Резко прокрутите, чтобы двигаться быстрее.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Безлимитный повтор видео",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Воспроизводите всё видео снова и снова. Бесплатно — не больше 3 повторов.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Безлимитный Voice Boost",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "Голоса выделяются на фоне музыки и шума. Бесплатно — по 10 секунд, с Pro работает постоянно.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Понравился Zappit Pro? Оформите подписку, чтобы и дальше без перерыва пользоваться всеми функциями Pro.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Бесплатный доступ к Pro закончился",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Бесплатный доступ к Pro закончится завтра",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Подписка Pro закончилась",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Раскройте все возможности пульта.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage(
      "Покупка отменена",
    ),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Деньги не списаны. Можно попробовать снова в любой момент.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось совершить покупку",
    ),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Покупка не активирована",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "Оплата прошла, но Pro ещё не включился. Попробуйте «Восстановить покупки».",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "На этом устройстве или в этом аккаунте покупки запрещены.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "Качество не изменилось",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Оценить Zappit"),
    "reload": MessageLookupByLibrary.simpleMessage("Перезагрузить"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Напомнить"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage("Настройки пульта"),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Нажмите и удерживайте элемент, затем перетащите, чтобы изменить порядок",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Повтор выключен"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage("Повтор выключен"),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Повтор включён"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Плейлист повторяется",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Смотреть сначала"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "Не удалось восстановить",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Восстановить покупки",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Вправо"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "Zappit не может подключиться к этой странице. Завершите Safari и откройте его снова.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage("Поиск категорий"),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Шаг перемотки"),
    "select": MessageLookupByLibrary.simpleMessage("Выбрать"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Ничего не воспроизводится",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Нажмите на любое видео на компьютере, чтобы включить его. Тогда здесь появится пульт.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Отправить"),
    "settings": MessageLookupByLibrary.simpleMessage("Настройки"),
    "showChat": MessageLookupByLibrary.simpleMessage("Показать чат"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage(
      "Перемешивание выключено",
    ),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Перемешивание выключено",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage("Перемешивание включено"),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Плейлист воспроизводится в случайном порядке",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Веб"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Пропустить рекламу"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Пропустить заставку"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Пропустить пересказ"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("Субтитры мельче"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Нажмите, чтобы узнать, как включить звук.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Почему нет звука?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Звук"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Начать пробный период",
    ),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Во время покупки произошла ошибка. Попробуйте ещё раз чуть позже.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "Покупка сейчас недоступна. Попробуйте позже.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Оформить подписку"),
    "success": MessageLookupByLibrary.simpleMessage("Готово"),
    "support": MessageLookupByLibrary.simpleMessage("Поддержка"),
    "supportedSites": MessageLookupByLibrary.simpleMessage(
      "Поддерживаемые сайты",
    ),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Для этих сайтов есть специальный пульт. На любых других сайтах Zappit работает как обычный пульт.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Подключить"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "При подключении к новому браузеру этот телефон отключится от текущего браузера.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Ещё"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Пульт"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Вкладки"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Нажмите, чтобы сохранить доступ ко всем функциям Pro.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("Рассказать другу"),
    "termsOfService": MessageLookupByLibrary.simpleMessage(
      "Условия использования",
    ),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Широкоэкранный режим"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Напоминание о пробном периоде",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Напоминание перед концом пробного периода",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Напомнить за день до конца пробного периода, чтобы оплата не стала неожиданностью?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Пробный период Zappit Pro скоро закончится",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Напоминание о пробном периоде",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Повторить"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Сначала выключите A-B Loop",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Руководство"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Недоступно"),
    "undo": MessageLookupByLibrary.simpleMessage("Отменить"),
    "unmute": MessageLookupByLibrary.simpleMessage("Включить звук"),
    "untitled": MessageLookupByLibrary.simpleMessage("Без названия"),
    "up": MessageLookupByLibrary.simpleMessage("Вверх"),
    "upNext": MessageLookupByLibrary.simpleMessage("Далее"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Перейти на Pro"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Качество видео"),
    "view": MessageLookupByLibrary.simpleMessage("Открыть"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Voice Boost недоступен во время рекламы",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage(
      "Voice Boost выключен",
    ),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost включён"),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost включён: голоса слышно лучше",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Это видео не поддерживает Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Тише"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Громче"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage("Ждём браузер…"),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Посмотреть ещё раз"),
    "watching": MessageLookupByLibrary.simpleMessage("Вы смотрите"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("На год"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("браузере"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Подключено!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage(
      "Нет подключения к интернету",
    ),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("Главная YouTube"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Курсы"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Скачанные"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Навигатор"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Видеоигры"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("История"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Хайп"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("Понравившиеся"),
    "ytLive": MessageLookupByLibrary.simpleMessage("Трансляции"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("Спонсорство"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Музыка"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Плейлисты"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Подкасты"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Подписки"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Видео"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Смотреть позже"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Вы"),
  };
}
