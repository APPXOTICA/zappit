// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a pl locale. All the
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
  String get localeName => 'pl';

  static String m0(site) => "Dodaj ${site} do Ulubionych";

  static String m1(count) => "${count} s do tyłu";

  static String m2(browser) =>
      "${browser} nie odpowiada. Sprawdź, czy przeglądarka jest otwarta.";

  static String m3(name) => "Kanał: ${name}";

  static String m4(current, total) => "Rozdział ${current}/${total}";

  static String m5(browser) => "Połączono z ${browser}";

  static String m6(count) => "${count} s do przodu";

  static String m7(count) => "Za darmo: ${count} dni";

  static String m8(count) => "Za darmo: ${count} mies.";

  static String m9(count) => "Za darmo: ${count} tydz.";

  static String m10(count) => "Za darmo: ${count} r.";

  static String m11(price) => "Tylko ${price}/mies.";

  static String m12(count) => "${count} min";

  static String m13(time) => "Nowy kod za ${time}";

  static String m14(url) =>
      "Otwórz ${url} w przeglądarce na komputerze, aby zainstalować rozszerzenie Zappit.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "Krok ${current} z ${total}";

  static String m17(platforms) => "Steruj ${platforms} ze swojego telefonu";

  static String m18(site) => "Otwórz ${site}";

  static String m19(browser) => "Otwarto w ${browser}";

  static String m20(browser) => "Otwieranie w ${browser}…";

  static String m21(price) => "${price} / mies.";

  static String m22(price) => "${price} / rok";

  static String m23(date) =>
      "Darmowy dostęp Pro jest aktywny do ${date}. Zasubskrybuj przed jego końcem, aby bez przerwy korzystać ze wszystkich funkcji Pro.";

  static String m24(proName) =>
      "Darmowy dostęp Pro dobiegł końca. Z ${proName} zachowasz wszystkie funkcje Pro.";

  static String m25(days) =>
      "Korzystaj ze wszystkich funkcji Zappit Pro przez ${days} dni. Całkowicie za darmo, bez żadnych automatycznych opłat.";

  static String m26(date) => "Darmowy dostęp Pro do ${date}";

  static String m27(proName) => "Przywrócono ${proName}";

  static String m28(site) => "Usuń ${site} z Ulubionych";

  static String m29(site) => "Usunięto ${site} z Ulubionych";

  static String m30(site) => "Przenieś ${site}";

  static String m31(percent) => "Oszczędzasz ${percent}%";

  static String m32(number) => "Sezon ${number}";

  static String m33(count) => "${count} s";

  static String m34(site) => "Ustawienia: ${site}";

  static String m35(count) =>
      "Prędkość wróciła do 1x. Bez Pro możesz używać tej prędkości przez ${count} s.";

  static String m36(browser) => "Połączono z ${browser}";

  static String m37(browser) => "Nie połączono z ${browser}";

  static String m38(price, date) =>
      "Twój darmowy okres próbny kończy się jutro. ${date} zostanie pobrana opłata ${price}. Jeśli nie chcesz kontynuować, anuluj subskrypcję wcześniej.";

  static String m39(price) =>
      "Najpierw darmowy okres próbny, potem ${price}/rok.";

  static String m40(count, price) =>
      "Najpierw ${count} dni za darmo, potem ${price}/rok.";

  static String m41(count, price) =>
      "Najpierw ${count} mies. za darmo, potem ${price}/rok.";

  static String m42(count, price) =>
      "Najpierw ${count} r. za darmo, potem ${price}/rok.";

  static String m43(count) => "Następne · za ${count} s";

  static String m44(count) => "Próbny Voice Boost, zostało ${count} s";

  static String m45(count) =>
      "Voice Boost wyłączony. Bez Pro możesz używać Voice Boost przez ${count} s.";

  static String m46(proName) => "🎉 Aktywowano ${proName} 🤗";

  static String m47(number) => "Okno ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "Liczba powtórzeń pętli A-B",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "Pętla A-B jest wyłączona w transmisjach na żywo",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Połączenie"),
    "adBadge": MessageLookupByLibrary.simpleMessage("REKLAMA"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage(
      "Wszystkie kategorie",
    ),
    "allSites": MessageLookupByLibrary.simpleMessage("Wszystkie strony"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "Masz już tę subskrypcję. Dotknij „Przywróć zakupy”.",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Wstecz"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "Przeglądarka nie odpowiada",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Zezwól na dostęp do aparatu w Ustawieniach, aby zeskanować kod.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Aparat jest teraz niedostępny.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Anuluj"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Możesz zrezygnować w dowolnej chwili w ustawieniach subskrypcji.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Nie można wczytać tej strony",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Tego wideo nie można otworzyć na telefonie",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Brak połączenia z przeglądarką",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "W tym wideo nie można przewijać",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("Język napisów"),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Napisy na dole",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Napisy pośrodku",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage("Napisy u góry"),
    "captions": MessageLookupByLibrary.simpleMessage("Napisy"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Napisy wyłączone"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Napisy włączone"),
    "categories": MessageLookupByLibrary.simpleMessage("Kategorie"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Dotknij gwiazdki przy kategorii, aby dodać ją tutaj.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Rozdziały"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Podczas reklamy nie można przeskakiwać rozdziałów",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Sprawdź połączenie z internetem i spróbuj ponownie.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Sprawdź połączenie i spróbuj ponownie.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Wybierz następne wideo",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Wyczyść"),
    "close": MessageLookupByLibrary.simpleMessage("Zamknij"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Połącz nową przeglądarkę",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Najpierw połącz się z przeglądarką",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Połączono"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Kontakt"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Nie usuwaj poniższych informacji.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Nie udało się pobrać linku do wideo",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Nie udało się wczytać odcinków",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Nie udało się wczytać playlisty",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Nie udało się otworzyć linku",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Nie udało się odczytać opcji jakości ze strony.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Usuń"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Odłącz"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Odłącz ten telefon",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Ten telefon przestanie sterować komputerem. Aby połączyć go ponownie, zeskanuj kod QR na komputerze.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("W dół"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Wpisz link zaczynający się od http lub https",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Odcinki"),
    "error": MessageLookupByLibrary.simpleMessage("Błąd"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Nie znaleziono tego przycisku na stronie",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Nie można tego zrobić podczas reklamy",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "Punkt końcowy musi być po punkcie początkowym",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Coś poszło nie tak"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Nie można otworzyć tego linku",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Nie wybrano przeglądarki",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Żadne wideo nie jest odtwarzane",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Strona tego nie zmieniła",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Ta strona tego nie obsługuje",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "Punkt początkowy musi być przed punktem końcowym",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Ta karta jest już zamknięta",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Zamknij pełny ekran",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "Rozszerzenie Zappit zostało zaktualizowane. Odśwież stronę w przeglądarce, aby dalej korzystać ze wszystkich przycisków.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("Częste pytania"),
    "favorites": MessageLookupByLibrary.simpleMessage("Ulubione"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Dotknij gwiazdki przy stronie, aby dodać ją tutaj.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Klatka po klatce"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Darmowy okres próbny"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Wszystkie funkcje odblokowane",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Pełny ekran"),
    "generalSettings": MessageLookupByLibrary.simpleMessage(
      "Ustawienia ogólne",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Rozumiem"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Ukryj czat"),
    "home": MessageLookupByLibrary.simpleMessage("Strona główna"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("Większe napisy"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "To ostatnie wideo na playliście",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Dowiedz się więcej"),
    "left": MessageLookupByLibrary.simpleMessage("W lewo"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Wklej link do wideo i dotknij Wyślij. Otworzy się w nowej karcie przeglądarki.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("NA ŻYWO"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Tej transmisji na żywo nie można przewinąć",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Prędkość przy przytrzymaniu",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Koniec pętli"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Zapętlanie wyłączone"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Zapętlanie włączone"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Początek pętli"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Zarządzaj subskrypcją",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Ta playlista bez końca odtwarza nowe filmy, więc nie można jej powtarzać",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Ta playlista bez końca odtwarza nowe filmy, więc nie można jej odtwarzać losowo",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("Miesięcznie"),
    "mute": MessageLookupByLibrary.simpleMessage("Wycisz"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Następny rozdział"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Następny odcinek"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Następna klatka"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Następna karta"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Następne wideo"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Żadna przeglądarka nie jest połączona. Otwórz przeglądarkę z rozszerzeniem Zappit i spróbuj ponownie.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Otwórz na komputerze połączoną przeglądarkę.\n2. Jeśli się nie połączy, kliknij ikonę Zappit na pasku narzędzi przeglądarki.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Nie znaleziono kategorii",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "W udostępnionej treści nie ma linku",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Nie ma więcej kart"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage(
      "Brak następnego odcinka",
    ),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Brak otwartych kart"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Nie ma poprzedniej strony",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Ta strona nie ma jeszcze ustawień.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "To wideo nie ma napisów",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Nie, dzięki"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "Na tej stronie nie ma filmów.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Niedostępne podczas reklamy",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Niedostępne w postach ze zdjęciami",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Nie połączono"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage(
      "Nie znaleziono wideo",
    ),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "Na tym ekranie nie ma wideo. Wybierz inną kartę albo wklej link do wideo.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Nie ma czego przywracać",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Na tym koncie nie znaleziono aktywnej subskrypcji Zappit Pro.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Dodaj rozszerzenie",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Dodano"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Połącz się z komputerem",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Połącz telefon",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Pilot połączony",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Zeskanuj ten kod aplikacją Zappit na telefonie.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Pożegnaj myszkę."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Twoje telefony"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Sprawdź połączenie z internetem. Zappit połączy się ponownie automatycznie.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Dotknięcie odtwarzania/pauzy w aplikacji Zappit wstrzymuje i wznawia wideo na laptopie",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Wpisywanie zappit.tv/get w przeglądarce i dodawanie rozszerzenia Zappit",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Najpierw dodaj rozszerzenie Zappit do przeglądarki",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Kliknięcie ikony Zappit w przeglądarce, a potem skanowanie kodu QR telefonem",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Kliknij ikonę Zappit na pasku narzędzi przeglądarki, a potem zeskanuj kod QR. Po połączeniu włącz film na YouTube i zobacz, jak to działa!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage("Zeskanuj kod QR"),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Kliknięcie ikony Zappit na pasku narzędzi przeglądarki",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage(
      "Pętla A-B",
    ),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Klatka po klatce",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Pomijanie reklam",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage("Prędkość"),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Zaczynamy"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Nie widzisz ikony Zappit?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Nie widzisz ikony Zappit? Otwiera odpowiedź w częstych pytaniach",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Dalej"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "Otwórz skaner QR",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Wyślij link do instalacji",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Pauzuj, przewijaj i pomijaj reklamy prosto z łóżka.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Otwórz link"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Otwórz link w przeglądarce",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Ten kod wygasł. Zeskanuj nowy kod na komputerze.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Ten kod jest już nieważny. Zeskanuj nowy kod na komputerze.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Ten kod został już użyty. Zeskanuj nowy kod na komputerze.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Nie udało się połączyć. Sprawdź połączenie z internetem i spróbuj ponownie.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Jak zainstalować rozszerzenie",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "Z tym komputerem połączonych jest już 5 telefonów. Otwórz Zappit na jednym z pozostałych połączonych telefonów i dotknij „Odłącz ten telefon” w sekcji „Więcej”. Jeśli nie masz dostępu do żadnego z tych telefonów, otwórz rozszerzenie Zappit na komputerze i kliknij „Ustawienia” > „Resetuj”.",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Połącz się z rozszerzeniem przeglądarki",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Wklej"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Wklej link"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Wklej link do wideo",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Pauza"),
    "paymentPending": MessageLookupByLibrary.simpleMessage("Płatność w toku"),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "Pro włączy się, gdy tylko płatność zostanie potwierdzona.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Nazwa telefonu"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Wpisz nazwę."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Wyświetlana w rozszerzeniu Zappit na komputerze.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Wybierz kartę"),
    "play": MessageLookupByLibrary.simpleMessage("Odtwórz"),
    "playInApp": MessageLookupByLibrary.simpleMessage(
      "Oglądaj dalej na telefonie",
    ),
    "playNow": MessageLookupByLibrary.simpleMessage("Odtwórz teraz"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Najpierw włącz wideo w przeglądarce",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Odtwarzane"),
    "playlist": MessageLookupByLibrary.simpleMessage("Playlista"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Tej playlisty nie można powtarzać",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Tej playlisty nie można odtwarzać losowo",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage(
      "Poprzedni rozdział",
    ),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Poprzednia klatka"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Poprzednia karta"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Poprzednie wideo"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Polityka prywatności",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Dotknięcie przycisków początku i końca na telefonie zaznacza A i B, a fragment między nimi powtarza się na laptopie, więcej niż trzy razy",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "Dotknięcie 2×, a potem 0,5× na telefonie przyspiesza, a potem zwalnia wideo na laptopie",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "Na telefonie Pomiń reklamę pomija reklamę na laptopie, a dotknięcie rozdziału przenosi do niego wideo",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Przy zatrzymanym wideo obracanie pokrętła na telefonie przesuwa piłkę na laptopie o jedną klatkę",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Przy włączonym zapętlaniu na telefonie wideo na laptopie zaczyna się od nowa po każdym końcu, więcej niż trzy razy",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "Włączenie Voice Boost na telefonie sprawia, że głos na laptopie jest głośniejszy, a muzyka w tle cichsza, i zostaje włączony",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Wykorzystaj pełnię możliwości pilota",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Pokazuje, jak to działa",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "Nielimitowana pętla A-B",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Zaznacz początek i koniec, a ten fragment będzie się powtarzał, ile chcesz. Wersja bezpłatna ma limit 3 powtórzeń.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Wybór dowolnej prędkości odtwarzania",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "Każda prędkość od 0,5× do 3×. Wersja bezpłatna ma 1× i 1,25×.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Odblokuj specjalne piloty dla obsługiwanych stron",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Przyciski dopasowane do każdej strony: Pomiń reklamę i rozdziały w YouTube, Pomiń czołówkę i odcinki w Netflix i nie tylko.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Pokrętło klatka po klatce",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Zatrzymaj, a potem obracaj pokrętło, aby przechodzić o jedną klatkę. Zakręć mocniej, żeby przesuwać szybciej.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Nielimitowane zapętlanie całego wideo",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Odtwarzaj całe wideo w kółko. Wersja bezpłatna ma limit 3 powtórzeń.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Nielimitowany Voice Boost",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "Głosy wybijają się ponad muzykę i hałas w tle. Za darmo: 10 sekund naraz; z Pro zostaje włączony.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Jak wrażenia z Zappit Pro? Zasubskrybuj, aby dalej bez przerwy korzystać ze wszystkich funkcji Pro.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Darmowy dostęp Pro dobiegł końca",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Darmowy dostęp Pro kończy się jutro",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Twoja subskrypcja Pro się skończyła",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Wykorzystaj pełnię możliwości pilota.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage(
      "Zakup anulowany",
    ),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Nie pobrano żadnej opłaty. Możesz spróbować ponownie w dowolnej chwili.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage(
      "Zakup się nie udał",
    ),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Zakup nieaktywny",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "Płatność się powiodła, ale Pro nie jest jeszcze aktywne. Dotknij „Przywróć zakupy”.",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Zakupy są niedozwolone na tym urządzeniu lub koncie.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "Jakość się nie zmieniła",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Oceń Zappit"),
    "reload": MessageLookupByLibrary.simpleMessage("Odśwież"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Przypomnij"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage("Ustawienia pilota"),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Przytrzymaj element i przeciągnij, aby zmienić kolejność",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Powtarzanie wyłączone"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage(
      "Powtarzanie wyłączone",
    ),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Powtarzanie włączone"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Powtarzanie tej playlisty",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Odtwórz od początku"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "Nie udało się przywrócić",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage("Przywróć zakupy"),
    "right": MessageLookupByLibrary.simpleMessage("W prawo"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "Zappit nie może połączyć się z tą stroną. Zamknij całkowicie Safari i otwórz ponownie.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Zapisz"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage(
      "Szukaj kategorii",
    ),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Skok przewijania"),
    "select": MessageLookupByLibrary.simpleMessage("Wybierz"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Nic nie jest odtwarzane",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Kliknij dowolne wideo na komputerze, aby je odtworzyć. Wtedy pojawi się tu pilot.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Wyślij"),
    "settings": MessageLookupByLibrary.simpleMessage("Ustawienia"),
    "showChat": MessageLookupByLibrary.simpleMessage("Pokaż czat"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage(
      "Odtwarzanie losowe wyłączone",
    ),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Odtwarzanie losowe wyłączone",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage(
      "Odtwarzanie losowe włączone",
    ),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Losowe odtwarzanie tej playlisty",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Sieć"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Pomiń reklamę"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Pomiń czołówkę"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Pomiń streszczenie"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("Mniejsze napisy"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Dotknij, aby zobaczyć, jak włączyć dźwięk.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Dlaczego nic nie słychać?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Dźwięk"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Rozpocznij okres próbny",
    ),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Podczas zakupu wystąpił problem. Spróbuj ponownie za chwilę.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "Nie można teraz dokonać zakupu. Spróbuj ponownie później.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Subskrybuj"),
    "success": MessageLookupByLibrary.simpleMessage("Gotowe"),
    "support": MessageLookupByLibrary.simpleMessage("Pomoc"),
    "supportedSites": MessageLookupByLibrary.simpleMessage(
      "Obsługiwane strony",
    ),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Te strony mają pilota przygotowanego specjalnie dla nich. Na pozostałych stronach Zappit działa jak zwykły pilot.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Połącz"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Po połączeniu z nową przeglądarką ten telefon zostanie odłączony od obecnej przeglądarki.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Więcej"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Pilot"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Karty"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Dotknij, aby zachować wszystkie funkcje Pro.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("Poleć znajomemu"),
    "termsOfService": MessageLookupByLibrary.simpleMessage(
      "Warunki korzystania",
    ),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Tryb kinowy"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Przypomnienie o okresie próbnym",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Przypomnienie przed końcem darmowego okresu próbnego",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Przypomnieć Ci dzień przed końcem darmowego okresu próbnego, żeby opłata Cię nie zaskoczyła?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Darmowy okres próbny Zappit Pro wkrótce się skończy",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Przypomnienie o okresie próbnym",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Spróbuj ponownie"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Najpierw wyłącz pętlę A-B",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Przewodnik"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Niedostępne"),
    "undo": MessageLookupByLibrary.simpleMessage("Cofnij"),
    "unmute": MessageLookupByLibrary.simpleMessage("Włącz dźwięk"),
    "untitled": MessageLookupByLibrary.simpleMessage("Bez tytułu"),
    "up": MessageLookupByLibrary.simpleMessage("W górę"),
    "upNext": MessageLookupByLibrary.simpleMessage("Następne"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Przejdź na Pro"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Jakość wideo"),
    "view": MessageLookupByLibrary.simpleMessage("Pokaż"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Voice Boost jest niedostępny podczas reklamy",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage(
      "Voice Boost wyłączony",
    ),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost włączony",
    ),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost włączony: głosy są lepiej słyszalne",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "To wideo nie obsługuje Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Ciszej"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Głośniej"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "Czekam na przeglądarkę…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Obejrzyj ponownie"),
    "watching": MessageLookupByLibrary.simpleMessage("Oglądasz"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("Rocznie"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("przeglądarce"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Połączono!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage("Jesteś offline"),
    "youtubeHome": MessageLookupByLibrary.simpleMessage(
      "Strona główna YouTube",
    ),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Kursy"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Pobrane"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Odkrywaj"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Gry"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Historia"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("Polubione filmy"),
    "ytLive": MessageLookupByLibrary.simpleMessage("Na żywo"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("Wspieranie kanałów"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Muzyka"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Playlisty"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Podcasty"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Subskrypcje"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Filmy"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Do obejrzenia"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Ty"),
  };
}
