// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a hu locale. All the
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
  String get localeName => 'hu';

  static String m0(site) => "${site} hozzáadása a Kedvencekhez";

  static String m1(count) => "${count} mp vissza";

  static String m2(browser) =>
      "Nincs válasz innen: ${browser}. Ellenőrizd, hogy a böngésző nyitva van-e.";

  static String m3(name) => "Csatorna: ${name}";

  static String m4(current, total) => "${current}/${total}. fejezet";

  static String m5(browser) => "Csatlakoztatva: ${browser}";

  static String m6(count) => "${count} mp előre";

  static String m7(count) => "Ingyenes próba: ${count} nap";

  static String m8(count) => "Ingyenes próba: ${count} hónap";

  static String m9(count) => "Ingyenes próba: ${count} hét";

  static String m10(count) => "Ingyenes próba: ${count} év";

  static String m11(price) => "Csak ${price}/hó";

  static String m12(count) => "${count} perc";

  static String m13(time) => "Új kód ${time} múlva";

  static String m14(url) =>
      "Nyisd meg ezt a számítógép böngészőjében: ${url}, és telepítsd a Zappit bővítményt.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "${current}/${total}. lépés";

  static String m17(platforms) =>
      "Irányítsd a ${platforms} lejátszását telefonról";

  static String m18(site) => "${site} megnyitása";

  static String m19(browser) => "Megnyitva: ${browser}";

  static String m20(browser) => "Megnyitás: ${browser}…";

  static String m21(price) => "${price} / hó";

  static String m22(price) => "${price} / év";

  static String m23(date) =>
      "Az ingyenes Pro-próbaidőszakod lejárata: ${date}. Fizess elő, mielőtt lejár, és minden Pro funkció megszakítás nélkül megmarad.";

  static String m24(proName) =>
      "Az ingyenes Pro-próbaidőszakod véget ért. A ${proName} előfizetéssel minden Pro funkció megmarad.";

  static String m25(days) =>
      "Használd ingyen a Zappit Pro összes funkcióját ${days} napig. Teljesen ingyenes, a végén sincs automatikus fizetés.";

  static String m26(date) => "Pro-próbaidőszak vége: ${date}";

  static String m27(proName) => "${proName} visszaállítva";

  static String m28(site) => "${site} eltávolítása a Kedvencekből";

  static String m29(site) => "${site} eltávolítva a Kedvencekből";

  static String m30(site) => "${site} áthelyezése";

  static String m31(percent) => "${percent}% megtakarítás";

  static String m32(number) => "${number}. évad";

  static String m33(count) => "${count} mp";

  static String m34(site) => "${site} beállításai";

  static String m35(count) =>
      "Visszaállt 1x-es sebességre. Pro nélkül ezt a sebességet ${count} másodpercig használhatod.";

  static String m36(browser) => "Csatlakoztatva: ${browser}";

  static String m37(browser) => "Nincs csatlakoztatva: ${browser}";

  static String m38(price, date) =>
      "Az ingyenes próbád holnap lejár. ${date} napon ${price} terhelés történik. Ha nem szeretnéd folytatni, mondd le előtte az előfizetést.";

  static String m39(price) =>
      "Ingyenes próbaidőszakkal indul, utána ${price}/év.";

  static String m40(count, price) =>
      "${count} napos ingyenes próbaidőszakkal indul, utána ${price}/év.";

  static String m41(count, price) =>
      "${count} hónapos ingyenes próbaidőszakkal indul, utána ${price}/év.";

  static String m42(count, price) =>
      "${count} éves ingyenes próbaidőszakkal indul, utána ${price}/év.";

  static String m43(count) => "Következik · ${count} mp múlva";

  static String m44(count) => "Voice Boost próba, még ${count} másodperc";

  static String m45(count) =>
      "A Voice Boost kikapcsolt. Pro nélkül a Voice Boostot ${count} másodpercig használhatod.";

  static String m46(proName) => "🎉 ${proName} aktiválva! 🤗";

  static String m47(number) => "${number}. ablak";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage("A-B Loop ismétlések"),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "Élő közvetítésnél az A-B Loop ki van kapcsolva",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Kapcsolódás"),
    "adBadge": MessageLookupByLibrary.simpleMessage("HIRDETÉS"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage("Összes kategória"),
    "allSites": MessageLookupByLibrary.simpleMessage("Összes oldal"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "Már van ilyen előfizetésed. Koppints a „Vásárlások visszaállítása” lehetőségre.",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Vissza"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "A böngésző nem válaszol",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "A kód beolvasásához engedélyezd a kamerát a Beállításokban.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "A kamera most nem érhető el.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Mégse"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Az előfizetést bármikor lemondhatod.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Az oldal nem tölthető be",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Ez a videó nem nyitható meg a telefonon",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Nem érhető el böngésző",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "Ebben a videóban nem lehet tekerni",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("Felirat nyelve"),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Felirat alul",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Felirat középen",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage("Felirat felül"),
    "captions": MessageLookupByLibrary.simpleMessage("Feliratok"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Feliratok ki"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Feliratok be"),
    "categories": MessageLookupByLibrary.simpleMessage("Kategóriák"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Koppints egy kategória csillagára, hogy ide kerüljön.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Fejezetek"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Hirdetés közben nem lehet fejezetet ugrani",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Ellenőrizd az internetkapcsolatot, és próbáld újra.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Ellenőrizd a kapcsolatot, és próbáld újra.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Válaszd ki a következő videót",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Törlés"),
    "close": MessageLookupByLibrary.simpleMessage("Bezárás"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Új böngésző csatlakoztatása",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Előbb csatlakozz egy böngészőhöz",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Csatlakoztatva"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Kapcsolat"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Kérjük, ne töröld az alábbi adatokat.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Nem sikerült lekérni a videó linkjét",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Nem sikerült betölteni az epizódokat",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Nem sikerült betölteni a lejátszási listát",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Nem sikerült megnyitni a linket",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Nem sikerült beolvasni az elérhető minőségeket az oldalról.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Törlés"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Leválasztás"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Telefon leválasztása",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Ez a telefon többé nem irányítja a számítógépedet. Ha újra csatlakoztatni szeretnéd, olvasd be a QR-kódot a számítógépen.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Le"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Adj meg egy http-vel vagy https-sel kezdődő linket",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Epizódok"),
    "error": MessageLookupByLibrary.simpleMessage("Hiba"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Ez a gomb nem található az oldalon",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Hirdetés közben ez nem lehetséges",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "A végpontnak a kezdőpont után kell lennie",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Valami hiba történt"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Ez a link nem nyitható meg",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Nincs kiválasztott böngésző",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Nincs lejátszás alatt álló videó",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Az oldal nem alkalmazta a módosítást",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Ez az oldal ezt nem támogatja",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "A kezdőpontnak a végpont előtt kell lennie",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Ez a lap már be van zárva",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Kilépés a teljes képernyőből",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "A Zappit bővítmény frissült. Töltsd újra a lapot a böngészőben, hogy továbbra is minden vezérlőt használhass.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("GYIK"),
    "favorites": MessageLookupByLibrary.simpleMessage("Kedvencek"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Koppints egy oldal csillagára, hogy ide kerüljön.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Képkockánként"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Ingyenes próbaidőszak"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Minden funkció feloldva",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Teljes képernyő"),
    "generalSettings": MessageLookupByLibrary.simpleMessage(
      "Általános beállítások",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Értem"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Csevegés elrejtése"),
    "home": MessageLookupByLibrary.simpleMessage("Kezdőlap"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("Nagyobb felirat"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "Ez a lejátszási lista utolsó videója",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Tudj meg többet"),
    "left": MessageLookupByLibrary.simpleMessage("Balra"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Illeszd be a videó linkjét, és koppints a Küldés gombra. A böngésződ új lapján nyílik meg.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("ÉLŐ"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Ez az élő közvetítés nem tekerhető vissza",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Sebesség hosszú nyomásnál",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Ismétlés vége"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Ismétlés ki"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Ismétlés be"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Ismétlés kezdete"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Előfizetés kezelése",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Ez a lejátszási lista végtelenül új videókat játszik le, ezért nem ismételhető",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Ez a lejátszási lista végtelenül új videókat játszik le, ezért nem keverhető",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("Havi"),
    "mute": MessageLookupByLibrary.simpleMessage("Némítás"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Következő fejezet"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Következő epizód"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Következő képkocka"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Következő lap"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Következő videó"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Nincs csatlakoztatott böngésző. Nyisd meg a böngészőt a Zappit bővítménnyel, és próbáld újra.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Nyisd meg a számítógépen a csatlakoztatott böngészőt.\n2. Ha nem csatlakozik, kattints a Zappit ikonra a böngésző felső eszköztárán.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Nincs ilyen kategória",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "A megosztott tartalomban nincs link",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Nincs több lap"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage(
      "Nincs következő epizód",
    ),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Nincs nyitott lap"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage("Nincs előző oldal"),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Ehhez az oldalhoz még nincsenek beállítások.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "Ehhez a videóhoz nincs felirat",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Köszönöm, nem"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "Ezen az oldalon nincs videó.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Hirdetés közben nem érhető el",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Fotós bejegyzéseknél nem érhető el",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage(
      "Nincs csatlakoztatva",
    ),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage("Nincs videó"),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "Ezen a képernyőn nincs videó. Válassz másik lapot, vagy illessz be egy videólinket.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Nincs mit visszaállítani",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Ehhez a fiókhoz nem található aktív Zappit Pro előfizetés.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Bővítmény hozzáadása",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Hozzáadva"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Csatlakozz a számítógépedhez",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Csatlakoztasd a telefonod",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Távirányító csatlakoztatva",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Olvasd be ezt a kódot a telefonodon lévő Zappit alkalmazással.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Búcsú az egértől."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Telefonjaid"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Ellenőrizd az internetkapcsolatot. A Zappit magától újracsatlakozik.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "A Zappit alkalmazás lejátszás/szünet gombjára koppintva a laptopon szünetel, majd folytatódik a videó",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "A zappit.tv/get begépelése a böngészőbe és a Zappit bővítmény hozzáadása",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Először add hozzá a Zappit bővítményt a böngésződhöz",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Kattintás a Zappit ikonra a böngészőben, majd a QR-kód beolvasása telefonnal",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Kattints a Zappit ikonra a böngésző eszköztárán, majd olvasd be a QR-kódot. Csatlakozás után indíts el egy YouTube-videót, és nézd, hogy történik a varázslat!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage(
      "Olvasd be a QR-kódot",
    ),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Kattintás a Zappit ikonra a böngésző eszköztárán",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage(
      "A-B ismétlés",
    ),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Képkockánként",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Reklám átugrása",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage("Sebesség"),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Kezdjük"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Nem látod a Zappit ikont?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Nem látod a Zappit ikont? Megnyitja a választ a GYIK-ben",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Tovább"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "QR-olvasó megnyitása",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Telepítési link küldése",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Szüneteltess, tekerj és ugord át a reklámokat az ágyból.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Link megnyitása"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Link megnyitása a böngészőben",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Ez a kód lejárt. Olvasd be az új kódot a számítógépen.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Ez a kód már nem érvényes. Olvasd be az új kódot a számítógépen.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Ezt a kódot már használták. Olvasd be az új kódot a számítógépen.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Nem sikerült csatlakozni. Ellenőrizd az internetkapcsolatot, és próbáld újra.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Így telepítsd a bővítményt",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "Ehhez a számítógéphez már 5 telefon csatlakozik. Nyisd meg a Zappitot egy másik csatlakoztatott telefonodon, és a „Továbbiak” menüben koppints a „Telefon leválasztása” lehetőségre. Ha egyik ilyen telefonhoz sem férsz hozzá, a számítógépen nyisd meg a Zappit bővítmény „Beállítások” menüjét, és kattints a „Visszaállítás” gombra.",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Csatlakozz a böngészőbővítményhez",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Beillesztés"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Link beillesztése"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Illeszd be a videó linkjét",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Szünet"),
    "paymentPending": MessageLookupByLibrary.simpleMessage(
      "Függőben lévő fizetés",
    ),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "A Pro azonnal bekapcsol, amint a fizetésedet megerősítik.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Telefon neve"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage(
      "Adj meg egy nevet.",
    ),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "A számítógépen a Zappit bővítményben jelenik meg.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Lap választása"),
    "play": MessageLookupByLibrary.simpleMessage("Lejátszás"),
    "playInApp": MessageLookupByLibrary.simpleMessage("Folytatás a telefonon"),
    "playNow": MessageLookupByLibrary.simpleMessage("Lejátszás most"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Előbb indíts el egy videót a böngészőben",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Lejátszás alatt"),
    "playlist": MessageLookupByLibrary.simpleMessage("Lejátszási lista"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Ez a lejátszási lista nem ismételhető",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Ez a lejátszási lista nem keverhető",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage("Előző fejezet"),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Előző képkocka"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Előző lap"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Előző videó"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Adatvédelmi irányelvek",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "A telefonon a kezdő- és végpont gombjára koppintva megjelenik az A és a B, és a köztük lévő rész a laptopon háromnál többször ismétlődik",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "A telefonon előbb a 2×-ra, majd a 0,5×-ra koppintva a laptopon a videó felgyorsul, majd lelassul",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "A telefonon a Hirdetés átugrása átugorja a hirdetést a laptopon, majd egy fejezetre koppintva a videó oda ugrik",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Megállított videónál a telefon tárcsáját forgatva a labda a laptopon képkockánként mozog",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Ha a telefonon be van kapcsolva az ismétlés, a laptopon a videó minden vége után újraindul, háromnál többször",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "A Voice Boost bekapcsolásával a telefonon a laptopon a hang hangosabb, a háttérzene halkabb lesz, és bekapcsolva marad",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Hozd ki a legtöbbet a távirányítódból",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Megmutatja, hogyan működik",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "Korlátlan A-B Loop",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Jelölj ki egy kezdő- és egy végpontot, és az a rész addig ismétlődik, ameddig akarod. Ingyen legfeljebb 3 ismétlés.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Az összes lejátszási sebesség elérhető",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "Minden sebesség 0,5×-tól 3×-ig. Ingyen az 1× és az 1,25× érhető el.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Támogatott oldalakra szabott távirányítók",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Minden oldalra szabott gombok: Hirdetés átugrása és fejezetek a YouTube-on, Intró átugrása és epizódok a Netflixen, és még sok más.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Képkockánkénti tárcsa",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Állítsd meg, majd forgasd a tárcsát, hogy képkockánként lépkedj. Pörgesd meg, ha gyorsabban akarsz haladni.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Korlátlan videóismétlés",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Játszd le az egész videót újra meg újra. Ingyen legfeljebb 3 ismétlés.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Korlátlan Voice Boost",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "A hangok kiemelkednek a zenéből és a háttérzajból. Ingyen egyszerre 10 másodpercig, Pro-val bekapcsolva marad.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Köszönjük, hogy kipróbáltad a Zappit Pro-t! Fizess elő, és minden Pro funkció megszakítás nélkül megmarad.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Véget ért az ingyenes Pro-próbaidőszakod",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Holnap lejár az ingyenes Pro-próbaidőszakod",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "A Pro előfizetésed lejárt",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Hozd ki a legtöbbet a távirányítódból.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage(
      "Vásárlás megszakítva",
    ),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Nem történt terhelés. Bármikor újra megpróbálhatod.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage(
      "A vásárlás nem sikerült",
    ),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "A vásárlás nincs aktiválva",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "A fizetés sikerült, de a Pro még nem aktív. Koppints a „Vásárlások visszaállítása” lehetőségre.",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Ezen az eszközön vagy fiókon nem engedélyezett a vásárlás.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "A minőség nem változott",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Zappit értékelése"),
    "reload": MessageLookupByLibrary.simpleMessage("Újratöltés"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Kérek emlékeztetőt"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage(
      "Távirányító beállításai",
    ),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Tarts lenyomva egy elemet, majd húzd a sorrend módosításához",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Ismétlés ki"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage(
      "Ismétlés kikapcsolva",
    ),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Ismétlés be"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "A lejátszási lista ismétlődik",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Lejátszás az elejéről"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "A visszaállítás nem sikerült",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Vásárlások visszaállítása",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Jobbra"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "A Zappit nem éri el ezt a lapot. Lépj ki a Safariból, majd nyisd meg újra.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Mentés"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage(
      "Kategóriák keresése",
    ),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Ugrás hossza"),
    "select": MessageLookupByLibrary.simpleMessage("Kiválasztás"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Nincs lejátszás",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Kattints egy videóra a számítógépen, és indítsd el. Ezután itt megjelenik a távirányító.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Küldés"),
    "settings": MessageLookupByLibrary.simpleMessage("Beállítások"),
    "showChat": MessageLookupByLibrary.simpleMessage("Csevegés mutatása"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage("Véletlen sorrend ki"),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Véletlen sorrend kikapcsolva",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage("Véletlen sorrend be"),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "A lejátszási lista véletlen sorrendben megy",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Web"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Hirdetés átugrása"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Intró átugrása"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Összefoglaló átugrása"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("Kisebb felirat"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Koppints, és megnézheted, hogyan kapcsold be a hangot.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Miért nincs hang?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Hang"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Ingyenes próba indítása",
    ),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Hiba történt a vásárlás során. Próbáld újra egy kicsit később.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "A vásárlás most nem lehetséges. Próbáld újra később.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Előfizetés"),
    "success": MessageLookupByLibrary.simpleMessage("Kész"),
    "support": MessageLookupByLibrary.simpleMessage("Támogatás"),
    "supportedSites": MessageLookupByLibrary.simpleMessage(
      "Támogatott oldalak",
    ),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Ezekhez az oldalakhoz külön, rájuk szabott távirányító tartozik. Minden más oldalon a Zappit normál távirányítóként működik.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Csatlakozás"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Ha új böngészőhöz csatlakozol, ez a telefon leválik a jelenlegi böngészőről.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Továbbiak"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Távirányító"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Lapok"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Koppints, és megtarthatod az összes Pro funkciót.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage(
      "Ajánld egy barátodnak",
    ),
    "termsOfService": MessageLookupByLibrary.simpleMessage(
      "Felhasználási feltételek",
    ),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Moziüzemmód"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Ingyenes próba emlékeztető",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Emlékeztető az ingyenes próba vége előtt",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Szóljunk az ingyenes próba vége előtti napon, hogy ne érjen meglepetésként a terhelés?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Hamarosan lejár az ingyenes próbaidőszakod",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Próbaidőszak-emlékeztető",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Újra"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Előbb kapcsold ki az A-B Loopot",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Útmutató"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Nem érhető el"),
    "undo": MessageLookupByLibrary.simpleMessage("Visszavonás"),
    "unmute": MessageLookupByLibrary.simpleMessage("Hang be"),
    "untitled": MessageLookupByLibrary.simpleMessage("Névtelen"),
    "up": MessageLookupByLibrary.simpleMessage("Fel"),
    "upNext": MessageLookupByLibrary.simpleMessage("Következik"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Váltás Pro-ra"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Videóminőség"),
    "view": MessageLookupByLibrary.simpleMessage("Megtekintés"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Hirdetés közben a Voice Boost nem érhető el",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage("Voice Boost ki"),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost be"),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost be: a beszéd jobban érthető",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Ez a videó nem támogatja a Voice Boostot",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Halkítás"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Hangosítás"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "Várakozás a böngészőre…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Újranézés"),
    "watching": MessageLookupByLibrary.simpleMessage("Ezt nézed"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("Éves"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("a böngésződ"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Csatlakoztatva!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage("Offline vagy"),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("YouTube kezdőlap"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Kurzusok"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Letöltések"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Felfedezés"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Játékok"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Előzmények"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("Kedvelt videók"),
    "ytLive": MessageLookupByLibrary.simpleMessage("Élő"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("Tagságok"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Zene"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Lejátszási listák"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Podcastok"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Feliratkozások"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Videók"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Megnézendő"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Te"),
  };
}
