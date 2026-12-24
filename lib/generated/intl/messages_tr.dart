// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a tr locale. All the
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
  String get localeName => 'tr';

  static String m0(site) => "${site} sitesini Favorilere ekle";

  static String m1(count) => "${count} saniye geri";

  static String m2(browser) =>
      "${browser} yanıt vermedi. Tarayıcının açık olduğundan emin olun.";

  static String m3(name) => "Kanal: ${name}";

  static String m4(current, total) => "Bölüm ${current}/${total}";

  static String m5(browser) => "${browser} ile bağlantı kuruldu";

  static String m6(count) => "${count} saniye ileri";

  static String m7(count) => "${count} günlük ücretsiz deneme";

  static String m8(count) => "${count} aylık ücretsiz deneme";

  static String m9(count) => "${count} haftalık ücretsiz deneme";

  static String m10(count) => "${count} yıllık ücretsiz deneme";

  static String m11(price) => "Ayda yalnızca ${price}";

  static String m12(count) => "${count} dk";

  static String m13(time) => "${time} sonra yeni kod";

  static String m14(url) =>
      "Zappit uzantısını yüklemek için bilgisayarınızın tarayıcısında ${url} adresini açın.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "Adım ${current}/${total}";

  static String m17(platforms) =>
      "${platforms} oynatımını telefonunuzdan kontrol edin";

  static String m18(site) => "${site} sitesini aç";

  static String m19(browser) => "Açıldı: ${browser}";

  static String m20(browser) => "Açılıyor: ${browser}…";

  static String m21(price) => "${price} / ay";

  static String m22(price) => "${price} / yıl";

  static String m23(date) =>
      "Ücretsiz Pro süreniz ${date} tarihine kadar geçerli. Süre bitmeden abone olursanız tüm Pro özelliklerini kesintisiz kullanmaya devam edebilirsiniz.";

  static String m24(proName) =>
      "Ücretsiz Pro süreniz sona erdi. ${proName} ile tüm Pro özelliklerini kullanmaya devam edin.";

  static String m25(days) =>
      "Zappit Pro’nun tüm özelliklerini ${days} gün boyunca ücretsiz kullanın. Tamamen ücretsiz; süre bitince hiçbir ücret alınmaz.";

  static String m26(date) => "${date} tarihine kadar ücretsiz Pro";

  static String m27(proName) => "${proName} geri yüklendi";

  static String m28(site) => "${site} sitesini Favorilerden kaldır";

  static String m29(site) => "${site} Favorilerden kaldırıldı";

  static String m30(site) => "${site} sırasını değiştir";

  static String m31(percent) => "%${percent} tasarruf";

  static String m32(number) => "${number}. Sezon";

  static String m33(count) => "${count} sn";

  static String m34(site) => "${site} ayarları";

  static String m35(count) =>
      "1x’e dönüldü. Pro olmadan bu hızı ${count} saniye kullanabilirsiniz.";

  static String m36(browser) => "${browser} ile bağlı";

  static String m37(browser) => "${browser} ile bağlı değil";

  static String m38(price, date) =>
      "Ücretsiz denemeniz yarın bitiyor. ${date} tarihinde ${price} ücret alınacak. Devam etmek istemiyorsanız aboneliğinizi o tarihten önce iptal edin.";

  static String m39(price) =>
      "Ücretsiz denemeyle başlar, ardından yıllık ${price} ücret alınır.";

  static String m40(count, price) =>
      "${count} günlük ücretsiz denemeyle başlar, ardından yıllık ${price} ücret alınır.";

  static String m41(count, price) =>
      "${count} aylık ücretsiz denemeyle başlar, ardından yıllık ${price} ücret alınır.";

  static String m42(count, price) =>
      "${count} yıllık ücretsiz denemeyle başlar, ardından yıllık ${price} ücret alınır.";

  static String m43(count) => "Sıradaki · ${count} sn sonra başlıyor";

  static String m44(count) => "Voice Boost denemesi, ${count} saniye kaldı";

  static String m45(count) =>
      "Voice Boost kapandı. Pro olmadan Voice Boost’u ${count} saniye kullanabilirsiniz.";

  static String m46(proName) => "🎉 ${proName} etkinleştirildi 🤗";

  static String m47(number) => "Pencere ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "A-B döngüsü tekrar sayısı",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "A-B döngüsü canlı yayınlarda kapalıdır",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Bağlantı"),
    "adBadge": MessageLookupByLibrary.simpleMessage("REKLAM"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage("Tüm kategoriler"),
    "allSites": MessageLookupByLibrary.simpleMessage("Tüm siteler"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "Bu aboneliğe zaten sahipsiniz. ‘Satın alımları geri yükle’ seçeneğine dokunun.",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Geri"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "Tarayıcı yanıt vermiyor",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Kodu taramak için Ayarlar’dan kamera erişimine izin verin.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Kamera şu anda kullanılamıyor.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("İptal"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "İstediğiniz zaman abonelik ayarlarınızdan iptal edebilirsiniz.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Bu sayfa yüklenemiyor",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Bu video telefonda açılamıyor",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıya ulaşılamıyor",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "Bu videoda ileri veya geri gidilemez",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("Altyazı dili"),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Altyazı altta",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Altyazı ortada",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage("Altyazı üstte"),
    "captions": MessageLookupByLibrary.simpleMessage("Altyazılar"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Altyazılar kapalı"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Altyazılar açık"),
    "categories": MessageLookupByLibrary.simpleMessage("Kategoriler"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Buraya eklemek için bir kategorideki yıldıza dokunun.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Bölümler"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Reklam sırasında bölüm atlanamaz",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "İnternet bağlantınızı kontrol edip tekrar deneyin.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Bağlantınızı kontrol edip tekrar deneyin.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Sonraki videoyu seç",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Temizle"),
    "close": MessageLookupByLibrary.simpleMessage("Kapat"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Yeni tarayıcı bağla",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Önce bir tarayıcıya bağlanın",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Bağlı"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Bize ulaşın"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Lütfen aşağıdaki bilgileri silmeyin.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Video bağlantısı alınamadı",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Bölümler yüklenemedi",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Oynatma listesi yüklenemedi",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Bağlantı açılamadı",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Kalite seçenekleri sayfadan okunamadı.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Sil"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Bağlantıyı kes"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Bu telefonun bağlantısını kes",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Bu telefon artık bilgisayarınızı kontrol etmeyecek. Yeniden bağlanmak için bilgisayarınızdaki QR kodunu tarayın.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Aşağı"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "http veya https ile başlayan bir bağlantı girin",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Bölümler"),
    "error": MessageLookupByLibrary.simpleMessage("Hata"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Bu düğme sayfada bulunamadı",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Reklam sırasında yapılamaz",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "Bitiş noktası başlangıç noktasından sonra olmalı",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Bir sorun oluştu"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Bu bağlantı açılamıyor",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Tarayıcı seçilmedi",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Oynatılan bir video yok",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Site bunu değiştirmedi",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Bu site bunu desteklemiyor",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "Başlangıç noktası bitiş noktasından önce olmalı",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Bu sekme zaten kapalı",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("Tam ekrandan çık"),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "Zappit uzantısı güncellendi. Tüm kontrolleri kullanmaya devam etmek için tarayıcıdaki sayfayı yenileyin.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("SSS"),
    "favorites": MessageLookupByLibrary.simpleMessage("Favoriler"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Buraya eklemek için bir sitedeki yıldıza dokunun.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Kare kare"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Ücretsiz deneme"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Tüm özelliklerin kilidi açıldı",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Tam ekran"),
    "generalSettings": MessageLookupByLibrary.simpleMessage("Genel ayarlar"),
    "gotIt": MessageLookupByLibrary.simpleMessage("Anladım"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Sohbeti gizle"),
    "home": MessageLookupByLibrary.simpleMessage("Ana sayfa"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage(
      "Daha büyük altyazı",
    ),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "Bu, oynatma listesindeki son video",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Daha fazla bilgi"),
    "left": MessageLookupByLibrary.simpleMessage("Sol"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Bir video bağlantısı yapıştırıp Gönder’e dokunun. Tarayıcınızda yeni bir sekmede açılır.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("CANLI"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Bu canlı yayın geri sarılamaz",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage("Basılı tutma hızı"),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Döngü sonu"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Döngü kapalı"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Döngü açık"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Döngü başlangıcı"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Aboneliği yönet",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Bu oynatma listesi sürekli yeni videolar çalar, bu yüzden tekrarlanamaz",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Bu oynatma listesi sürekli yeni videolar çalar, bu yüzden karıştırılamaz",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("Aylık"),
    "mute": MessageLookupByLibrary.simpleMessage("Sessize al"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Sonraki bölüm"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Sonraki bölüm"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Sonraki kare"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Sonraki sekme"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Sonraki video"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Bağlı tarayıcı yok. Zappit uzantısının yüklü olduğu tarayıcıyı açıp tekrar deneyin.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Bilgisayarınızda bağlı tarayıcıyı açın.\n2. Bağlanmazsa tarayıcınızın üst araç çubuğundaki Zappit simgesine tıklayın.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Kategori bulunamadı",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "Paylaştığınız içerikte bağlantı bulunamadı",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Başka sekme yok"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage("Sonraki bölüm yok"),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Açık sekme yok"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Geri dönülecek önceki sayfa yok",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Bu site için henüz ayar yok.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "Bu videonun altyazısı yok",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Hayır, teşekkürler"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "Bu sayfada video yok.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Reklam sırasında kullanılamaz",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Fotoğraf gönderilerinde kullanılamaz",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Bağlı değil"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage("Video bulunamadı"),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "Bu ekranda video yok. Başka bir sekme seçin veya bir video bağlantısı yapıştırın.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Geri yüklenecek bir şey yok",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Bu hesapta etkin bir Zappit Pro aboneliği bulunamadı.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage("Uzantıyı ekle"),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Eklendi"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Bilgisayarınıza bağlanın",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Telefonunuzu bağlayın",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Kumanda bağlandı",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Bu kodu telefonunuzdaki Zappit uygulamasıyla tarayın.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Fareye elveda."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Telefonlarınız"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "İnternet bağlantınızı kontrol edin. Zappit kendiliğinden yeniden bağlanır.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Zappit uygulamasında oynat/duraklat düğmesine dokunmak, dizüstü bilgisayardaki videoyu duraklatıp yeniden başlatır",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıya zappit.tv/get yazılıyor ve Zappit uzantısı ekleniyor",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Önce Zappit uzantısını tarayıcınıza ekleyin",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıda Zappit simgesine tıklanıyor, ardından QR kodu telefonla taranıyor",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Tarayıcınızın araç çubuğundaki Zappit simgesine tıklayın, ardından QR kodunu tarayın. Bağlandıktan sonra bir YouTube videosu oynatın ve sihrin gerçekleşmesini izleyin!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage(
      "QR kodunu tarayın",
    ),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Tarayıcı araç çubuğundaki Zappit simgesine tıklama",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage(
      "A-B döngüsü",
    ),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Kare kare",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Reklamları atla",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage(
      "Hız kontrolü",
    ),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Başlayalım"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Zappit simgesini göremiyor musunuz?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Zappit simgesini göremiyor musunuz? Yanıtı SSS’de açar",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("İleri"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "QR tarayıcıyı aç",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Yükleme bağlantısını gönder",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Yatağınızdan duraklatın, ileri geri sarın ve reklamları atlayın.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Bağlantı aç"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıda bağlantı aç",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Bu kodun süresi doldu. Bilgisayarınızdaki yeni kodu tarayın.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Bu kod artık geçerli değil. Bilgisayarınızdaki yeni kodu tarayın.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Bu kod zaten kullanıldı. Bilgisayarınızdaki yeni kodu tarayın.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Bağlanılamadı. İnternet bağlantınızı kontrol edip tekrar deneyin.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Uzantı nasıl yüklenir",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "Bu bilgisayara zaten 5 telefon bağlı. Bağlı diğer telefonlarınızdan birinde Zappit’i açın ve ‘Diğer’ bölümünde ‘Bu telefonun bağlantısını kes’e dokunun. Diğer telefonlarınıza erişiminiz yoksa bilgisayarınızdaki Zappit uzantısında ‘Ayarlar’ → ‘Sıfırla’ya tıklayın.",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Tarayıcı uzantısına bağlanın",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Yapıştır"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Bağlantı yapıştır"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Video bağlantısı yapıştırın",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Duraklat"),
    "paymentPending": MessageLookupByLibrary.simpleMessage("Ödeme bekleniyor"),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "Ödemeniz onaylanır onaylanmaz Pro açılır.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Telefon adı"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Bir ad girin."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Bilgisayarınızdaki Zappit uzantısında görünür.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Sekme seç"),
    "play": MessageLookupByLibrary.simpleMessage("Oynat"),
    "playInApp": MessageLookupByLibrary.simpleMessage("Telefonda devam et"),
    "playNow": MessageLookupByLibrary.simpleMessage("Şimdi oynat"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Önce tarayıcıda bir video oynatın",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Oynatılıyor"),
    "playlist": MessageLookupByLibrary.simpleMessage("Oynatma listesi"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Bu oynatma listesi tekrarlanamaz",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Bu oynatma listesi karıştırılamaz",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage("Önceki bölüm"),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Önceki kare"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Önceki sekme"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Önceki video"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Gizlilik Politikası",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Telefonda başlangıç ve bitiş düğmelerine dokunmak A ve B’yi işaretler; aradaki bölüm dizüstünde üç kereden fazla tekrarlanır",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "Telefonda önce 2×’e, sonra 0,5×’e dokunmak dizüstündeki videoyu hızlandırır, sonra yavaşlatır",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "Telefonda Reklamı atla, dizüstündeki reklamı geçer; ardından bir bölüme dokunmak videoyu oraya götürür",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Video duraklatılmışken telefondaki düğmeyi çevirmek, dizüstündeki topu kare kare ilerletir",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Telefonda döngü açıkken dizüstündeki video her bittiğinde baştan başlar, üç kereden fazla",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "Telefonda Voice Boost’u açmak dizüstündeki sesi yükseltir, arka plan müziğini kısar ve açık kalır",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Kumandanızın tüm gücünü açığa çıkarın",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Nasıl çalıştığını gösterir",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "Sınırsız A-B döngüsü",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Bir başlangıç ve bir bitiş işaretleyin, o bölüm istediğiniz kadar tekrarlansın. Ücretsiz sürüm 3 tekrarla sınırlıdır.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Tüm oynatma hızlarına erişim",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "0,5×’ten 3×’e kadar tüm hızlar. Ücretsiz sürümde 1× ve 1,25× var.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Belirli sitelere özel kumandaların kilidini açın",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Her siteye özel düğmeler: YouTube’da Reklamı atla ve bölümler, Netflix’te Girişi atla ve bölümler ve daha fazlası.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Kare kare çevirme düğmesi",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Duraklatın, ardından kareler arasında tek tek ilerlemek için düğmeyi çevirin. Daha hızlı gitmek için hızlıca çevirin.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Sınırsız tam video döngüsü",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Videonun tamamını tekrar tekrar oynatın. Ücretsiz sürüm 3 tekrarla sınırlıdır.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Sınırsız Voice Boost",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "Sesler müzikten ve arka plan gürültüsünden ayrışır. Ücretsiz: her seferinde 10 saniye; Pro ile açık kalır.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Zappit Pro’yu beğendiniz mi? Tüm Pro özelliklerini kesintisiz kullanmaya devam etmek için abone olun.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Ücretsiz Pro süreniz sona erdi",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Ücretsiz Pro süreniz yarın bitiyor",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Pro aboneliğiniz sona erdi",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Kumandanızın tüm gücünü açığa çıkarın.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage(
      "Satın alma iptal edildi",
    ),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Hiçbir ücret alınmadı. İstediğiniz zaman tekrar deneyebilirsiniz.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage(
      "Satın alma başarısız oldu",
    ),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Satın alma etkinleşmedi",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "Ödemeniz alındı ama Pro henüz etkin değil. ‘Satın alımları geri yükle’ seçeneğine dokunun.",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Bu cihazda veya hesapta satın almaya izin verilmiyor.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "Kalite değişmedi",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Zappit’i değerlendir"),
    "reload": MessageLookupByLibrary.simpleMessage("Yenile"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Hatırlat"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage("Kumanda ayarları"),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Sırasını değiştirmek için bir öğeyi basılı tutup sürükleyin",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Tekrar kapalı"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage("Tekrar kapalı"),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Tekrar açık"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Bu oynatma listesi tekrarlanıyor",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Baştan oynat"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "Geri yükleme başarısız oldu",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Satın alımları geri yükle",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Sağ"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "Zappit bu sayfaya erişemiyor. Safari’den çıkıp yeniden açın.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Kaydet"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage("Kategori ara"),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Atlama aralığı"),
    "select": MessageLookupByLibrary.simpleMessage("Seç"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Oynatılan bir şey yok",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Bilgisayarınızda bir videoya tıklayıp oynatın. Ardından kumanda burada görünecek.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Gönder"),
    "settings": MessageLookupByLibrary.simpleMessage("Ayarlar"),
    "showChat": MessageLookupByLibrary.simpleMessage("Sohbeti göster"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage("Karıştırma kapalı"),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Karıştırma kapalı",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage("Karıştırma açık"),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Bu oynatma listesi karışık çalınıyor",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Web"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Reklamı atla"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Girişi atla"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Özeti atla"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage(
      "Daha küçük altyazı",
    ),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Sesi nasıl açacağınızı görmek için dokunun.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Neden ses gelmiyor?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Ses"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Ücretsiz denemeyi başlat",
    ),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Satın alma sırasında bir sorun oluştu. Lütfen birazdan tekrar deneyin.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "Şu anda satın alma yapılamıyor. Lütfen daha sonra tekrar deneyin.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Abone ol"),
    "success": MessageLookupByLibrary.simpleMessage("Tamamlandı"),
    "support": MessageLookupByLibrary.simpleMessage("Destek"),
    "supportedSites": MessageLookupByLibrary.simpleMessage(
      "Desteklenen siteler",
    ),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Bu siteler için özel olarak hazırlanmış bir kumanda var. Diğer tüm sitelerde Zappit standart bir kumanda olarak çalışır.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Bağlan"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Yeni bir tarayıcıya bağlanırsanız bu telefonun mevcut tarayıcıyla bağlantısı kesilir.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Diğer"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Kumanda"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Sekmeler"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Tüm Pro özelliklerini kullanmaya devam etmek için dokunun.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("Bir arkadaşa öner"),
    "termsOfService": MessageLookupByLibrary.simpleMessage("Hizmet Şartları"),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Sinema modu"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Ücretsiz deneme hatırlatıcısı",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Ücretsiz denemeniz bitmeden önce bir hatırlatma",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Sürpriz bir ücretle karşılaşmamanız için ücretsiz denemeniz bitmeden bir gün önce size hatırlatalım mı?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Zappit Pro ücretsiz denemesi yakında bitiyor",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Deneme hatırlatıcısı",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Tekrar dene"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Önce A-B döngüsünü kapatın",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Kılavuz"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Kullanılamıyor"),
    "undo": MessageLookupByLibrary.simpleMessage("Geri al"),
    "unmute": MessageLookupByLibrary.simpleMessage("Sesi aç"),
    "untitled": MessageLookupByLibrary.simpleMessage("Başlıksız"),
    "up": MessageLookupByLibrary.simpleMessage("Yukarı"),
    "upNext": MessageLookupByLibrary.simpleMessage("Sıradaki"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Yükselt"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Video kalitesi"),
    "view": MessageLookupByLibrary.simpleMessage("Görüntüle"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Voice Boost reklam sırasında kullanılamaz",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage("Voice Boost kapalı"),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost açık"),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost açık: sesler daha net duyuluyor",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Bu video Voice Boost’u desteklemiyor",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Sesi azalt"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Sesi artır"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "Tarayıcınız bekleniyor…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Tekrar izle"),
    "watching": MessageLookupByLibrary.simpleMessage("İzleniyor"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("Yıllık"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("tarayıcınız"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Bağlandınız!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage("Çevrimdışısınız"),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("YouTube ana sayfası"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Kurslar"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("İndirilenler"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Keşfet"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Oyun"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Geçmiş"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("Beğenilen videolar"),
    "ytLive": MessageLookupByLibrary.simpleMessage("Canlı"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("Üyelikler"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Müzik"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Oynatma listeleri"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Podcast’ler"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Abonelikler"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Videolar"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Daha sonra izle"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Siz"),
  };
}
