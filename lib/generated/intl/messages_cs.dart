// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a cs locale. All the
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
  String get localeName => 'cs';

  static String m0(site) => "Přidat ${site} do Oblíbených";

  static String m1(count) => "Zpět o ${count} s";

  static String m2(browser) =>
      "${browser} neodpověděl. Zkontrolujte, že je prohlížeč otevřený.";

  static String m3(name) => "Kanál: ${name}";

  static String m4(current, total) => "Kapitola ${current}/${total}";

  static String m5(browser) => "Připojeno k ${browser}";

  static String m6(count) => "Vpřed o ${count} s";

  static String m7(count) => "Zdarma: ${count} dní";

  static String m8(count) => "Zdarma: ${count} měs.";

  static String m9(count) => "Zdarma: ${count} týd.";

  static String m10(count) => "Zdarma: ${count} r.";

  static String m11(price) => "Jen ${price}/měs.";

  static String m12(count) => "${count} min";

  static String m13(time) => "Nový kód za ${time}";

  static String m14(url) =>
      "Otevřete ${url} v prohlížeči v počítači a nainstalujte rozšíření Zappit.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "Krok ${current} z ${total}";

  static String m17(platforms) => "Ovládejte ${platforms} z telefonu";

  static String m18(site) => "Otevřít ${site}";

  static String m19(browser) => "Otevřeno v ${browser}";

  static String m20(browser) => "Otevírá se v ${browser}…";

  static String m21(price) => "${price} / měs.";

  static String m22(price) => "${price} / rok";

  static String m23(date) =>
      "Období Pro zdarma trvá do ${date}. Když si Pro předplatíte ještě před jeho koncem, všechny funkce Pro vám zůstanou bez přerušení.";

  static String m24(proName) =>
      "Období Pro zdarma skončilo. Předplaťte si ${proName} a všechny funkce Pro vám zůstanou.";

  static String m25(days) =>
      "Všechny funkce Zappit Pro teď máte ${days} dní zdarma. Po skončení se nic automaticky neplatí.";

  static String m26(date) => "Pro zdarma do ${date}";

  static String m27(proName) => "${proName} obnoveno";

  static String m28(site) => "Odebrat ${site} z Oblíbených";

  static String m29(site) => "${site} odebráno z Oblíbených";

  static String m30(site) => "Přesunout ${site}";

  static String m31(percent) => "Ušetříte ${percent} %";

  static String m32(number) => "Série ${number}";

  static String m33(count) => "${count} s";

  static String m34(site) => "Nastavení ${site}";

  static String m35(count) =>
      "Zpět na 1x. Bez Pro můžete tuto rychlost používat ${count} s.";

  static String m36(browser) => "Připojeno k ${browser}";

  static String m37(browser) => "Nepřipojeno k ${browser}";

  static String m38(price, date) =>
      "Vaše zkušební verze zdarma zítra končí. Dne ${date} vám bude účtováno ${price}. Pokud nechcete pokračovat, zrušte předplatné do té doby.";

  static String m39(price) =>
      "Nejdřív zkušební verze zdarma, pak ${price}/rok.";

  static String m40(count, price) =>
      "Nejdřív ${count} dní zdarma, pak ${price}/rok.";

  static String m41(count, price) =>
      "Nejdřív ${count} měs. zdarma, pak ${price}/rok.";

  static String m42(count, price) =>
      "Nejdřív ${count} r. zdarma, pak ${price}/rok.";

  static String m43(count) => "Další · za ${count} s";

  static String m44(count) => "Zkouška Voice Boost, zbývá ${count} s";

  static String m45(count) =>
      "Voice Boost je vypnutý. Bez Pro můžete Voice Boost používat ${count} s.";

  static String m46(proName) => "🎉 ${proName} je aktivní! 🤗";

  static String m47(number) => "Okno ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "Počet opakování smyčky A-B",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "Smyčka A-B je u živého vysílání vypnutá",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Připojení"),
    "adBadge": MessageLookupByLibrary.simpleMessage("REKLAMA"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage("Všechny kategorie"),
    "allSites": MessageLookupByLibrary.simpleMessage("Všechny weby"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "Toto předplatné už máte. Zkuste „Obnovit nákupy“.",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Zpět"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "Prohlížeč neodpovídá",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Pro naskenování kódu povolte v Nastavení přístup k fotoaparátu.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Fotoaparát teď není k dispozici.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Zrušit"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Předplatné můžete kdykoli zrušit v nastavení předplatných.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Stránku nejde načíst",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Toto video nejde otevřít v telefonu",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Prohlížeč není dostupný",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "V tomto videu nejde přetáčet",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("Jazyk titulků"),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Titulky dole",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Titulky uprostřed",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage(
      "Titulky nahoře",
    ),
    "captions": MessageLookupByLibrary.simpleMessage("Titulky"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Titulky vypnuty"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Titulky zapnuty"),
    "categories": MessageLookupByLibrary.simpleMessage("Kategorie"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Klepnutím na hvězdičku u kategorie ji sem přidáte.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Kapitoly"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Během reklamy nejde přeskakovat kapitoly",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte připojení k internetu a zkuste to znovu.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte připojení a zkuste to znovu.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Vyberte další video",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Vymazat"),
    "close": MessageLookupByLibrary.simpleMessage("Zavřít"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Připojit nový prohlížeč",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Nejdřív se připojte k prohlížeči",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Připojeno"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Kontaktujte nás"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Informace níže prosím nemažte.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Odkaz na video se nepodařilo získat",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Díly se nepodařilo načíst",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist se nepodařilo načíst",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Odkaz se nepodařilo otevřít",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Možnosti kvality se ze stránky nepodařilo načíst.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Smazat"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Odpojit"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Odpojit tento telefon",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Tento telefon přestane ovládat váš počítač. Chcete-li ho znovu připojit, naskenujte QR kód v počítači.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Dolů"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Zadejte odkaz začínající http nebo https",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Díly"),
    "error": MessageLookupByLibrary.simpleMessage("Chyba"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Toto tlačítko se na stránce nepodařilo najít",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Během reklamy to nejde",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "Konec musí být za začátkem",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Něco se pokazilo"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Tento odkaz nejde otevřít",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Není vybraný žádný prohlížeč",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Nepřehrává se žádné video",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Web změnu neprovedl",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Tento web to nepodporuje",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "Začátek musí být před koncem",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Tato karta je už zavřená",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Ukončit celou obrazovku",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "Rozšíření Zappit bylo aktualizováno. Načtěte znovu stránku v prohlížeči, abyste mohli dál používat všechny funkce ovladače.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("Časté dotazy"),
    "favorites": MessageLookupByLibrary.simpleMessage("Oblíbené"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Klepnutím na hvězdičku u webu ho sem přidáte.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Snímek po snímku"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Zkušební verze zdarma"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Všechny funkce odemčeny",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Celá obrazovka"),
    "generalSettings": MessageLookupByLibrary.simpleMessage("Obecná nastavení"),
    "gotIt": MessageLookupByLibrary.simpleMessage("Rozumím"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Skrýt chat"),
    "home": MessageLookupByLibrary.simpleMessage("Domů"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("Větší titulky"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "Toto je poslední video v playlistu",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Více informací"),
    "left": MessageLookupByLibrary.simpleMessage("Doleva"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Vložte odkaz na video a klepněte na Odeslat. Otevře se v nové kartě prohlížeče.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("ŽIVĚ"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Toto živé vysílání nejde přetočit zpět",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Rychlost při podržení",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Konec smyčky"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Opakování vypnuto"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Opakování zapnuto"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Začátek smyčky"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Spravovat předplatné",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Tento playlist donekonečna přidává nová videa, takže ho nejde opakovat",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Tento playlist donekonečna přidává nová videa, takže ho nejde přehrávat náhodně",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("Měsíční"),
    "mute": MessageLookupByLibrary.simpleMessage("Ztlumit"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Další kapitola"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Další díl"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Další snímek"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Další karta"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Další video"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Není připojený žádný prohlížeč. Otevřete prohlížeč s rozšířením Zappit a zkuste to znovu.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Otevřete v počítači připojený prohlížeč.\n2. Pokud se nepřipojí, klikněte na ikonu Zappit na panelu nástrojů prohlížeče.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Žádné kategorie nenalezeny",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "Ve sdíleném obsahu není žádný odkaz",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Žádné další karty"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage("Další díl není"),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Žádné otevřené karty"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Není kam se vrátit",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Tento web zatím nemá nastavení.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "Toto video nemá titulky",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Ne, díky"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "Na stránce v prohlížeči nejsou žádná videa.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Během reklamy nedostupné",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Nedostupné u příspěvků s fotkami",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Nepřipojeno"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage(
      "Žádné video nenalezeno",
    ),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "Na této kartě prohlížeče není žádné video. Vyberte jinou kartu nebo vložte odkaz na video.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage("Není co obnovit"),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Pro tento účet nebylo nalezeno žádné aktivní předplatné Zappit Pro.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Přidat rozšíření",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Přidáno"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Připojte se k počítači",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Připojte telefon",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Ovladač připojen",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Naskenujte tento kód aplikací Zappit v telefonu.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Sbohem, myši."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Vaše telefony"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte připojení k internetu. Zappit se znovu připojí sám.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Klepnutí na přehrát/pozastavit v aplikaci Zappit pozastaví a znovu spustí video v notebooku",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Zadání zappit.tv/get do prohlížeče a přidání rozšíření Zappit",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Nejdřív přidejte do prohlížeče rozšíření Zappit",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Kliknutí na ikonu Zappit v prohlížeči a naskenování QR kódu telefonem",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Klikněte na ikonu Zappit na panelu nástrojů prohlížeče a naskenujte QR kód. Po připojení spusťte video na YouTube a uvidíte, jak to funguje!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage(
      "Naskenujte QR kód",
    ),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Kliknutí na ikonu Zappit na panelu nástrojů prohlížeče",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage(
      "Smyčka A-B",
    ),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Po snímcích",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Přeskočit reklamy",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage(
      "Rychlost přehrávání",
    ),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Začít"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Nevidíte ikonu Zappit?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Nevidíte ikonu Zappit? Otevře odpověď v častých dotazech",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Další"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "Otevřít čtečku QR kódů",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Poslat odkaz na instalaci",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Pozastavte, přetáčejte a přeskakujte reklamy z postele.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Otevřít odkaz"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Otevřít odkaz v prohlížeči",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Platnost kódu vypršela. Naskenujte nový kód v počítači.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Tento kód už neplatí. Naskenujte nový kód v počítači.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Tento kód už byl použit. Naskenujte nový kód v počítači.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Připojení se nezdařilo. Zkontrolujte připojení k internetu a zkuste to znovu.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Jak nainstalovat rozšíření",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "K tomuto počítači je už připojeno 5 telefonů. Otevřete Zappit na jednom z dalších připojených telefonů a v sekci „Více“ klepněte na „Odpojit tento telefon“. Pokud k ostatním telefonům nemáte přístup, otevřete v počítači rozšíření Zappit a v „Nastavení“ klikněte na „Resetovat“.",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Připojte se k rozšíření prohlížeče",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Vložit"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Vložit odkaz"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Vložte odkaz na video",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Pozastavit"),
    "paymentPending": MessageLookupByLibrary.simpleMessage(
      "Platba čeká na potvrzení",
    ),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "Pro se zapne, jakmile bude platba potvrzena.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Název telefonu"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Zadejte název."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Zobrazuje se v rozšíření Zappit v počítači.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Vybrat kartu"),
    "play": MessageLookupByLibrary.simpleMessage("Přehrát"),
    "playInApp": MessageLookupByLibrary.simpleMessage("Pokračovat v telefonu"),
    "playNow": MessageLookupByLibrary.simpleMessage("Přehrát hned"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Nejdřív pusťte video v prohlížeči",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Přehrává se"),
    "playlist": MessageLookupByLibrary.simpleMessage("Playlist"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Tento playlist nejde opakovat",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Tento playlist nejde přehrávat náhodně",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage(
      "Předchozí kapitola",
    ),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Předchozí snímek"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Předchozí karta"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Předchozí video"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Zásady ochrany soukromí",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Klepnutí na tlačítka začátku a konce v telefonu označí A a B a úsek mezi nimi se na notebooku opakuje víc než třikrát",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "Klepnutí na 2× a pak na 0,5× v telefonu video na notebooku zrychlí a pak zpomalí",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "Na telefonu Přeskočit reklamu přeskočí reklamu na notebooku a klepnutí na kapitolu přesune video na ni",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Při pozastaveném videu otáčení ovladače v telefonu posouvá míček na notebooku po jednom snímku",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Se zapnutým opakováním v telefonu se video na notebooku po každém konci spustí znovu, víc než třikrát",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "Zapnutí Voice Boost v telefonu zesílí hlas na notebooku a ztiší hudbu v pozadí a zůstane zapnutý",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Využijte svůj ovladač naplno",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Ukáže, jak to funguje",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "Neomezená smyčka A-B",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Označte začátek a konec a tento úsek se bude opakovat, jak dlouho chcete. Zdarma nejvýše 3 opakování.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Přehrávání jakoukoli rychlostí",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "Všechny rychlosti od 0,5× do 3×. Zdarma jsou 1× a 1,25×.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Odemkněte ovladače na míru jednotlivým webům",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Tlačítka na míru každému webu: Přeskočit reklamu a kapitoly na YouTube, Přeskočit úvod a díly na Netflixu a další.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Ovladač posunu po snímcích",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Pozastavte video a otáčením ovladače se posouvejte po jednom snímku. Rychlým roztočením se posunete rychleji.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Neomezené opakování celého videa",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Přehrávejte celé video pořád dokola. Zdarma nejvýše 3 opakování.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Neomezený Voice Boost",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "Hlasy vyniknou nad hudbou a hlukem v pozadí. Zdarma vždy na 10 sekund, s Pro zůstane zapnutý.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Děkujeme, že jste vyzkoušeli Zappit Pro! Předplaťte si ho a všechny funkce Pro vám zůstanou bez přerušení.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Období Pro zdarma skončilo",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Období Pro zdarma zítra končí",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Vaše předplatné Pro skončilo",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Využijte svůj ovladač naplno.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage("Nákup zrušen"),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Nic vám nebylo účtováno. Můžete to kdykoli zkusit znovu.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage("Nákup se nezdařil"),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Nákup nebyl aktivován",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "Platba proběhla, ale Pro ještě není aktivní. Zkuste „Obnovit nákupy“.",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Na tomto zařízení nebo účtu nejsou nákupy povolené.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "Kvalita se nezměnila",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Ohodnotit Zappit"),
    "reload": MessageLookupByLibrary.simpleMessage("Načíst znovu"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Připomenout"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage(
      "Nastavení ovladače",
    ),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Podržte položku a přetažením změňte pořadí",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Opakování vypnuto"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage(
      "Opakování vypnuto",
    ),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Opakování zapnuto"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist se opakuje",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Přehrát od začátku"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "Obnovení se nezdařilo",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage("Obnovit nákupy"),
    "right": MessageLookupByLibrary.simpleMessage("Doprava"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "Zappit se k této stránce nemůže připojit. Ukončete Safari a znovu ho otevřete.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Uložit"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage(
      "Hledat kategorie",
    ),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Délka skoku"),
    "select": MessageLookupByLibrary.simpleMessage("Vybrat"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Nic se nepřehrává",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Klikněte v počítači na libovolné video a pusťte ho. Pak se tady objeví ovladač.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Odeslat"),
    "settings": MessageLookupByLibrary.simpleMessage("Nastavení"),
    "showChat": MessageLookupByLibrary.simpleMessage("Zobrazit chat"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage(
      "Náhodné přehrávání vypnuto",
    ),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Náhodné přehrávání vypnuto",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage(
      "Náhodné přehrávání zapnuto",
    ),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Playlist se přehrává náhodně",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Web"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Přeskočit reklamu"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Přeskočit úvod"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Přeskočit shrnutí"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("Menší titulky"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Klepněte a zjistěte, jak zapnout zvuk.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Proč nic neslyším?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Zvuk"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage("Vyzkoušet zdarma"),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Při nákupu nastal problém. Zkuste to za chvíli znovu.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "Nákup teď není možný. Zkuste to později.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Předplatit"),
    "success": MessageLookupByLibrary.simpleMessage("Hotovo"),
    "support": MessageLookupByLibrary.simpleMessage("Podpora"),
    "supportedSites": MessageLookupByLibrary.simpleMessage("Podporované weby"),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Tyto weby mají ovladač přímo na míru. Na všech ostatních webech funguje Zappit jako běžný ovladač.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Připojit"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Připojením k novému prohlížeči se tento telefon odpojí od současného prohlížeče.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Více"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Ovladač"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Karty"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Klepněte a ponechte si všechny funkce Pro.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("Doporučit známým"),
    "termsOfService": MessageLookupByLibrary.simpleMessage("Podmínky služby"),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Režim kina"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Připomenutí zkušební verze",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Připomenutí před koncem zkušební verze zdarma",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Máme vám den před koncem zkušební verze zdarma připomenout, aby vás platba nepřekvapila?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Zkušební verze Zappit Pro brzy skončí",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Připomenutí zkušební verze",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Zkusit znovu"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Nejdřív vypněte smyčku A-B",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Průvodce"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Nedostupné"),
    "undo": MessageLookupByLibrary.simpleMessage("Zpět"),
    "unmute": MessageLookupByLibrary.simpleMessage("Zapnout zvuk"),
    "untitled": MessageLookupByLibrary.simpleMessage("Bez názvu"),
    "up": MessageLookupByLibrary.simpleMessage("Nahoru"),
    "upNext": MessageLookupByLibrary.simpleMessage("Další"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Přejít na Pro"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Kvalita videa"),
    "view": MessageLookupByLibrary.simpleMessage("Zobrazit"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Voice Boost není během reklamy dostupný",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage("Voice Boost vypnut"),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost zapnut"),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost zapnut: hlasy jsou lépe slyšet",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Toto video nepodporuje Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Ztišit"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Zesílit"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "Čeká se na prohlížeč…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Přehrát znovu"),
    "watching": MessageLookupByLibrary.simpleMessage("Sledujete"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("Roční"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("prohlížeči"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Připojeno!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage("Jste offline"),
    "youtubeHome": MessageLookupByLibrary.simpleMessage(
      "Domovská stránka YouTube",
    ),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Kurzy"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Stažené"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Prozkoumat"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Hry"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Historie"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("Líbí se mi"),
    "ytLive": MessageLookupByLibrary.simpleMessage("Živě"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("Členství"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Hudba"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Playlisty"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Podcasty"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Odběry"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Videa"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Na později"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Vy"),
  };
}
