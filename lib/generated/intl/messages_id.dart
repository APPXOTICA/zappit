// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a id locale. All the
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
  String get localeName => 'id';

  static String m0(site) => "Tambahkan ${site} ke Favorit";

  static String m1(count) => "Mundur ${count} detik";

  static String m2(browser) =>
      "${browser} tidak merespons. Pastikan browser terbuka.";

  static String m3(browsers) => "Terputus dari ${browsers}";

  static String m4(name) => "Channel: ${name}";

  static String m5(current, total) => "Bab ${current}/${total}";

  static String m6(browser) => "Terhubung ke ${browser}";

  static String m7(count) => "Maju ${count} detik";

  static String m8(count) => "Uji coba gratis ${count} hari";

  static String m9(count) => "Uji coba gratis ${count} bulan";

  static String m10(count) => "Uji coba gratis ${count} minggu";

  static String m11(count) => "Uji coba gratis ${count} tahun";

  static String m12(price) => "Hanya ${price}/bln";

  static String m13(count) => "${Intl.plural(count, other: '${count} menit')}";

  static String m14(count) => "${count} mnt";

  static String m15(time) => "Kode baru dalam ${time}";

  static String m16(url) =>
      "Buka ${url} di browser komputer Anda untuk memasang ekstensi Zappit.";

  static String m17(current, total) => "${current} / ${total}";

  static String m18(current, total) => "Langkah ${current} dari ${total}";

  static String m19(site) => "Buka ${site}";

  static String m20(browser) => "Dibuka di ${browser}";

  static String m21(browser) => "Membuka di ${browser}…";

  static String m22(price) => "${price} / bulan";

  static String m23(price) => "${price} / tahun";

  static String m24(date) =>
      "Akses Pro gratis Anda aktif hingga ${date}. Berlangganan sebelum berakhir agar semua fitur Pro tetap bisa digunakan tanpa terputus.";

  static String m25(proName) =>
      "Akses Pro gratis Anda telah berakhir. Dengan ${proName}, Anda bisa terus menggunakan semua fitur Pro.";

  static String m26(days) =>
      "Nikmati semua fitur Zappit Pro selama ${days} hari. Sepenuhnya gratis, tanpa tagihan otomatis.";

  static String m27(date) => "Akses Pro gratis hingga ${date}";

  static String m28(proName) => "${proName} dipulihkan";

  static String m29(site) => "Hapus ${site} dari Favorit";

  static String m30(site) => "${site} dihapus dari Favorit";

  static String m31(site) => "Ubah urutan ${site}";

  static String m32(percent) => "Hemat ${percent}%";

  static String m33(number) => "Musim ${number}";

  static String m34(count) => "${count} dtk";

  static String m35(site) => "Pengaturan ${site}";

  static String m36(count) =>
      "Kembali ke 1x. Tanpa Pro, kecepatan ini bisa dipakai selama ${count} detik.";

  static String m37(price, date) =>
      "Uji coba gratis Anda berakhir besok. Anda akan ditagih ${price} pada ${date}. Jika tidak ingin melanjutkan, batalkan langganan sebelum tanggal itu.";

  static String m38(price) => "Diawali uji coba gratis, lalu ${price}/tahun.";

  static String m39(count, price) =>
      "Diawali uji coba gratis ${count} hari, lalu ${price}/tahun.";

  static String m40(count, price) =>
      "Diawali uji coba gratis ${count} bulan, lalu ${price}/tahun.";

  static String m41(count, price) =>
      "Diawali uji coba gratis ${count} tahun, lalu ${price}/tahun.";

  static String m42(count) => "Berikutnya · diputar dalam ${count} dtk";

  static String m43(count) => "Uji coba Voice Boost, tersisa ${count} detik";

  static String m44(count) =>
      "Voice Boost nonaktif. Tanpa Pro, Voice Boost bisa dipakai selama ${count} detik.";

  static String m45(proName) => "${proName} sudah aktif!";

  static String m46(number) => "Jendela ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "Jumlah Ulangan A-B Loop",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "A-B Loop nonaktif untuk siaran langsung",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Koneksi"),
    "adBadge": MessageLookupByLibrary.simpleMessage("IKLAN"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage("Semua kategori"),
    "allSites": MessageLookupByLibrary.simpleMessage("Semua situs"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "Anda sudah memiliki langganan ini. Coba ketuk ‘Pulihkan pembelian’.",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Kembali"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "Browser tidak merespons",
    ),
    "browsers": MessageLookupByLibrary.simpleMessage("Browser"),
    "browsersDisconnected": m3,
    "browsersDisconnectedBody": MessageLookupByLibrary.simpleMessage(
      "Ponsel lain telah terhubung ke browser tersebut. Untuk menghubungkannya lagi, pindai kode QR di komputer itu.",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Izinkan akses kamera di Pengaturan untuk memindai kode.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "Kamera sedang tidak tersedia.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Batal"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Batalkan kapan saja di pengaturan langganan.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Halaman ini tidak dapat dimuat",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Video ini tidak bisa dibuka di ponsel",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat terhubung ke browser",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "Tidak bisa memajukan atau memundurkan video ini",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("Bahasa teks"),
    "captions": MessageLookupByLibrary.simpleMessage("Teks"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Teks nonaktif"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Teks aktif"),
    "categories": MessageLookupByLibrary.simpleMessage("Kategori"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Ketuk bintang pada kategori untuk menambahkannya di sini.",
    ),
    "channelLabel": m4,
    "chapterPosition": m5,
    "chapters": MessageLookupByLibrary.simpleMessage("Bab"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Bab tidak bisa dilewati saat iklan",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Periksa koneksi internet Anda, lalu coba lagi.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Periksa koneksi Anda, lalu coba lagi.",
    ),
    "chooseBrowser": MessageLookupByLibrary.simpleMessage("Pilih browser"),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Pilih video berikutnya",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Hapus"),
    "close": MessageLookupByLibrary.simpleMessage("Tutup"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage("Hubungkan browser"),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Hubungkan ke browser terlebih dahulu",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Terhubung"),
    "connectedTo": m6,
    "contactUs": MessageLookupByLibrary.simpleMessage("Hubungi kami"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Mohon jangan hapus info di bawah ini.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat mengambil link video",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memuat episode",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat memuat playlist",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat membuka link",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat membaca pilihan kualitas dari halaman.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Hapus"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Putuskan"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Putuskan ponsel ini",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Ponsel ini tidak akan lagi mengontrol komputer Anda. Untuk menghubungkannya lagi, pindai kode QR di komputer.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Bawah"),
    "endOfVideo": MessageLookupByLibrary.simpleMessage("Akhir video"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Masukkan link yang diawali http atau https",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Episode"),
    "error": MessageLookupByLibrary.simpleMessage("Kesalahan"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Tombol itu tidak ditemukan di halaman",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Tidak bisa dilakukan saat iklan",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "Titik akhir harus setelah titik awal",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Terjadi masalah"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Link itu tidak bisa dibuka",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Belum ada browser yang dipilih",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Tidak ada video yang diputar",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Situs tidak menerapkan perubahan",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Situs ini tidak mendukung fitur tersebut",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "Titik awal harus sebelum titik akhir",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Tab itu sudah ditutup",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Keluar dari layar penuh",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "Ekstensi Zappit telah diperbarui. Muat ulang halaman di browser Anda agar semua kontrol tetap bisa digunakan.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("FAQ"),
    "favorites": MessageLookupByLibrary.simpleMessage("Favorit"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Ketuk bintang pada situs untuk menambahkannya di sini.",
    ),
    "forwardSeconds": m7,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Per frame"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Uji coba gratis"),
    "freeTrialDays": m8,
    "freeTrialMonths": m9,
    "freeTrialWeeks": m10,
    "freeTrialYears": m11,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Semua fitur Pro aktif",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Layar penuh"),
    "generalSettings": MessageLookupByLibrary.simpleMessage("Pengaturan Umum"),
    "gotIt": MessageLookupByLibrary.simpleMessage("Oke"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Sembunyikan chat"),
    "home": MessageLookupByLibrary.simpleMessage("Beranda"),
    "justPerMonth": m12,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("Teks lebih besar"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "Ini video terakhir di playlist",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Pelajari Lebih Lanjut"),
    "left": MessageLookupByLibrary.simpleMessage("Kiri"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Tempel link video lalu ketuk Kirim. Video akan terbuka di tab baru browser Anda.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("LIVE"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Siaran langsung ini tidak bisa diputar mundur",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Kecepatan Tekan Lama",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Akhir loop"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Ulangi nonaktif"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Ulangi aktif"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Awal loop"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Kelola langganan",
    ),
    "minutesCount": m13,
    "minutesShort": m14,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Playlist ini terus memutar video baru tanpa henti, jadi tidak bisa diulang",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Playlist ini terus memutar video baru tanpa henti, jadi tidak bisa diacak",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("Bulanan"),
    "multipleBrowsersMessage": MessageLookupByLibrary.simpleMessage(
      "Ada beberapa browser yang online. Pilih browser yang akan dikontrol remote ini.",
    ),
    "mute": MessageLookupByLibrary.simpleMessage("Bisukan"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Bab berikutnya"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Episode berikutnya"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Frame berikutnya"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Tab berikutnya"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Video berikutnya"),
    "noBrowser": MessageLookupByLibrary.simpleMessage("Tidak ada browser"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Tidak ada browser yang terhubung. Buka browser yang memiliki ekstensi Zappit, lalu coba lagi.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Buka browser yang terhubung di komputer Anda.\n2. Jika tidak terhubung, klik ikon Zappit di toolbar atas browser Anda.",
    ),
    "noBrowserOnline": MessageLookupByLibrary.simpleMessage(
      "Tidak ada browser yang online.",
    ),
    "noBrowserOnlineShort": MessageLookupByLibrary.simpleMessage(
      "Tidak ada browser online",
    ),
    "noBrowserSelected": MessageLookupByLibrary.simpleMessage(
      "Belum ada browser dipilih",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Kategori tidak ditemukan",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "Tidak ada link dalam konten yang Anda bagikan",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Tidak ada tab lagi"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage(
      "Tidak ada episode berikutnya",
    ),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Tidak ada tab terbuka"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Tidak ada halaman sebelumnya",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Belum ada pengaturan untuk situs ini.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "Video ini tidak punya teks",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Tidak, terima kasih"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "Tidak ada video di halaman ini.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Tidak tersedia saat iklan",
    ),
    "notAvailableForLive": MessageLookupByLibrary.simpleMessage(
      "Tidak tersedia untuk live",
    ),
    "notAvailableForLiveStreams": MessageLookupByLibrary.simpleMessage(
      "Tidak tersedia untuk siaran langsung",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Tidak tersedia untuk postingan foto",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Tidak terhubung"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage(
      "Video tidak ditemukan",
    ),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "Tidak ada video di layar ini. Pilih tab lain, atau tempel link video.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Tidak ada yang bisa dipulihkan",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Tidak ditemukan langganan Zappit Pro yang aktif di akun ini.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Tambahkan ekstensi",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Ditambahkan"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Hubungkan ke komputer Anda",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Hubungkan ponsel Anda",
    ),
    "obAnimNewCode": m15,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Remote terhubung",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Pindai kode ini dengan aplikasi Zappit di ponsel Anda.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Lupakan mouse."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Ponsel Anda"),
    "off": MessageLookupByLibrary.simpleMessage("Nonaktif"),
    "offline": MessageLookupByLibrary.simpleMessage("Offline"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Periksa koneksi internet Anda. Zappit akan terhubung lagi dengan sendirinya.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Mengetuk tombol putar/jeda di aplikasi Zappit menjeda dan melanjutkan video di laptop",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Mengetik zappit.tv/get di browser dan menambahkan ekstensi Zappit",
    ),
    "onboarding1Body": m16,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Pertama, tambahkan ekstensi Zappit ke browser Anda",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Klik ikon Zappit di browser, lalu pindai kode QR dengan ponsel",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Klik ikon Zappit di toolbar browser, lalu pindai kode QR. Setelah terhubung, putar video YouTube dan saksikan keajaibannya!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage("Pindai kode QR"),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Mengklik ikon Zappit di toolbar browser",
    ),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Mulai"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Tidak melihat ikon Zappit?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Tidak melihat ikon Zappit? Membuka jawabannya di FAQ",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Berikutnya"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "Buka pemindai QR",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Kirim link pemasangan",
    ),
    "onboardingStepCount": m17,
    "onboardingStepLabel": m18,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Kontrol video apa pun di browser Anda. Penyiapannya cukup dua langkah singkat.",
    ),
    "onboardingWelcomeTitle": MessageLookupByLibrary.simpleMessage(
      "Ponsel Anda kini jadi remote",
    ),
    "openALink": MessageLookupByLibrary.simpleMessage("Buka link"),
    "openBrowserForTabs": MessageLookupByLibrary.simpleMessage(
      "Buka browser yang memiliki ekstensi Zappit untuk melihat tab-tabnya.",
    ),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Buka link di browser",
    ),
    "openSite": m19,
    "openedIn": m20,
    "openingIn": m21,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Kode ini sudah kedaluwarsa. Pindai kode baru di komputer Anda.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Kode ini sudah tidak berlaku. Pindai kode baru di komputer Anda.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Kode ini sudah dipakai. Pindai kode baru di komputer Anda.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Tidak dapat terhubung. Periksa koneksi internet Anda, lalu coba lagi.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Cara memasang ekstensi",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "Komputer ini sudah terhubung dengan 3 ponsel. Buka Zappit di salah satu ponsel lain yang terhubung, lalu ketuk ‘Putuskan ponsel ini’ di ‘Lainnya’. Jika Anda tidak bisa mengakses ponsel lain tersebut, buka ekstensi Zappit di komputer Anda, lalu klik ‘Pengaturan’ > ‘Reset’.",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Hubungkan ke ekstensi browser",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Tempel"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Tempel link"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage("Tempel link video"),
    "pause": MessageLookupByLibrary.simpleMessage("Jeda"),
    "paymentPending": MessageLookupByLibrary.simpleMessage(
      "Pembayaran tertunda",
    ),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "Pro akan aktif segera setelah pembayaran Anda dikonfirmasi.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Nama ponsel"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Masukkan nama."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Ditampilkan di ekstensi Zappit pada komputer Anda.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Pilih tab"),
    "pickBrowserForTabs": MessageLookupByLibrary.simpleMessage(
      "Pilih browser yang akan dikontrol remote ini untuk melihat tab-tabnya.",
    ),
    "pickVideosWithPro": MessageLookupByLibrary.simpleMessage(
      "Pilih video dari ponsel dengan Pro",
    ),
    "play": MessageLookupByLibrary.simpleMessage("Putar"),
    "playInApp": MessageLookupByLibrary.simpleMessage("Lanjutkan di ponsel"),
    "playNow": MessageLookupByLibrary.simpleMessage("Putar sekarang"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Putar video di browser terlebih dahulu",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Sedang diputar"),
    "playlist": MessageLookupByLibrary.simpleMessage("Playlist"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Playlist ini tidak bisa diulang",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Playlist ini tidak bisa diacak",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage("Bab sebelumnya"),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Frame sebelumnya"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Tab sebelumnya"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Video sebelumnya"),
    "pricePerMonth": m22,
    "pricePerYear": m23,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("Kebijakan Privasi"),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Manfaatkan seluruh kemampuan remote Anda",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "A-B Loop tanpa batas",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Bebas pilih semua kecepatan putar",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Remote khusus untuk situs tertentu",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Ulangi seluruh video tanpa batas",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Voice Boost tanpa batas",
    ),
    "proPreviewActiveBanner": m24,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Suka dengan Zappit Pro? Berlangganan agar bisa terus menikmati semua fitur Pro tanpa terputus.",
    ),
    "proPreviewEndedSubtitle": m25,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Akses Pro gratis Anda telah berakhir",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Akses Pro gratis berakhir besok",
    ),
    "proPreviewStarted": m26,
    "proPreviewUntil": m27,
    "proRestored": m28,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Langganan Pro Anda telah berakhir",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Manfaatkan seluruh kemampuan remote Anda.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage(
      "Pembelian dibatalkan",
    ),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Tidak ada biaya yang ditagih. Anda bisa mencoba lagi kapan saja.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage("Pembelian gagal"),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Pembelian belum aktif",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "Pembayaran berhasil, tetapi Pro belum aktif. Coba ketuk ‘Pulihkan pembelian’.",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Pembelian tidak diizinkan di perangkat atau akun ini.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "Kualitas tidak berubah",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Beri nilai Zappit"),
    "reload": MessageLookupByLibrary.simpleMessage("Muat ulang"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Ingatkan saya"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage("Pengaturan remote"),
    "removeFromFavorites": m29,
    "removedFromFavorites": m30,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Sentuh lama item, lalu seret untuk mengubah urutan",
    ),
    "reorderSite": m31,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Ulangi nonaktif"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage("Ulangi nonaktif"),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Ulangi aktif"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Mengulang playlist ini",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Putar dari awal"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage("Gagal memulihkan"),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Pulihkan pembelian",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Kanan"),
    "save": MessageLookupByLibrary.simpleMessage("Simpan"),
    "savePercent": m32,
    "searchCategories": MessageLookupByLibrary.simpleMessage("Cari kategori"),
    "seasonNumber": m33,
    "secondsShort": m34,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Jarak Lompat"),
    "select": MessageLookupByLibrary.simpleMessage("Pilih"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Tidak ada yang diputar",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Klik video apa saja di komputer untuk mulai menonton. Remote akan muncul di sini.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Kirim"),
    "settings": MessageLookupByLibrary.simpleMessage("Pengaturan"),
    "showChat": MessageLookupByLibrary.simpleMessage("Tampilkan chat"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage("Acak nonaktif"),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage("Acak nonaktif"),
    "shuffleOn": MessageLookupByLibrary.simpleMessage("Acak aktif"),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Memutar playlist ini secara acak",
    ),
    "siteSettings": m35,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Web"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Lewati Iklan"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Lewati Intro"),
    "sleepTimer": MessageLookupByLibrary.simpleMessage("Timer tidur"),
    "sleepTimerLabel": MessageLookupByLibrary.simpleMessage("Timer tidur"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("Teks lebih kecil"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Ketuk untuk melihat cara menyalakan suara.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Kenapa tidak ada suara?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Suara"),
    "speedTrialOver": m36,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Mulai uji coba gratis",
    ),
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Terjadi masalah saat pembelian. Silakan coba lagi dalam beberapa saat.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "Saat ini pembelian belum bisa dilakukan. Silakan coba lagi nanti.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Berlangganan"),
    "success": MessageLookupByLibrary.simpleMessage("Berhasil"),
    "support": MessageLookupByLibrary.simpleMessage("Dukungan"),
    "supportedSites": MessageLookupByLibrary.simpleMessage(
      "Situs yang didukung",
    ),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Situs-situs ini punya remote khusus. Di situs lain, Zappit berfungsi sebagai remote standar.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Lainnya"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Remote"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Tab"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Ketuk untuk tetap memakai semua fitur Pro.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("Beri tahu teman"),
    "termsOfService": MessageLookupByLibrary.simpleMessage("Ketentuan Layanan"),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Mode bioskop"),
    "trialReminderBody": m37,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Pengingat uji coba gratis",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Pengingat sebelum uji coba gratis Anda berakhir",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Mau kami ingatkan sehari sebelum uji coba gratis berakhir, supaya tidak ada tagihan mendadak?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Uji coba gratis Zappit Pro segera berakhir",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Pengingat uji coba",
    ),
    "trialTerms": m38,
    "trialTermsDays": m39,
    "trialTermsMonths": m40,
    "trialTermsYears": m41,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Coba lagi"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Matikan A-B Loop terlebih dahulu",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Panduan"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Tidak tersedia"),
    "undo": MessageLookupByLibrary.simpleMessage("Urungkan"),
    "unmute": MessageLookupByLibrary.simpleMessage("Aktifkan suara"),
    "untitled": MessageLookupByLibrary.simpleMessage("Tanpa judul"),
    "up": MessageLookupByLibrary.simpleMessage("Atas"),
    "upNext": MessageLookupByLibrary.simpleMessage("Berikutnya"),
    "upNextCountdown": m42,
    "upgrade": MessageLookupByLibrary.simpleMessage("Upgrade"),
    "videoLengthUnknown": MessageLookupByLibrary.simpleMessage(
      "Durasi video ini tidak diketahui",
    ),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Kualitas Video"),
    "view": MessageLookupByLibrary.simpleMessage("Lihat"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Voice Boost tidak tersedia saat iklan",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage(
      "Voice Boost nonaktif",
    ),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost aktif"),
    "voiceBoostTrialLeft": m43,
    "voiceBoostTrialOver": m44,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost aktif: suara lebih mudah terdengar",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Video ini tidak mendukung Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Kecilkan volume"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Besarkan volume"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "Menunggu browser Anda…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Tonton lagi"),
    "watching": MessageLookupByLibrary.simpleMessage("Sedang ditonton"),
    "welcomeToPro": m45,
    "windowNumber": m46,
    "yearly": MessageLookupByLibrary.simpleMessage("Tahunan"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("browser Anda"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Terhubung!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage("Anda sedang offline"),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("Beranda YouTube"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Kursus"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Download"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Jelajahi"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Game"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Histori"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("Video yang disukai"),
    "ytLive": MessageLookupByLibrary.simpleMessage("Live"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("Langganan"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Musik"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Playlist"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Podcast"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Subscription"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Video"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Tonton nanti"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Anda"),
  };
}
