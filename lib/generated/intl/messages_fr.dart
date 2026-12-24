// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a fr locale. All the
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
  String get localeName => 'fr';

  static String m0(site) => "Ajouter ${site} aux favoris";

  static String m1(count) => "Reculer de ${count} secondes";

  static String m2(browser) =>
      "${browser} n’a pas répondu. Vérifiez qu’il est ouvert.";

  static String m3(name) => "Chaîne : ${name}";

  static String m4(current, total) => "Chapitre ${current}/${total}";

  static String m5(browser) => "Connecté à ${browser}";

  static String m6(count) => "Avancer de ${count} secondes";

  static String m7(count) => "Essai gratuit : ${count} j";

  static String m8(count) => "Essai gratuit : ${count} mois";

  static String m9(count) => "Essai gratuit : ${count} sem.";

  static String m10(count) => "Essai gratuit : ${count} an(s)";

  static String m11(price) => "Seulement ${price}/mois";

  static String m12(count) => "${count} min";

  static String m13(time) => "Nouveau code dans ${time}";

  static String m14(url) =>
      "Ouvrez ${url} dans le navigateur de votre ordinateur pour installer l’extension Zappit.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "Étape ${current} sur ${total}";

  static String m17(platforms) =>
      "Contrôlez ${platforms} depuis votre téléphone";

  static String m18(site) => "Ouvrir ${site}";

  static String m19(browser) => "Ouvert dans ${browser}";

  static String m20(browser) => "Ouverture dans ${browser}…";

  static String m21(price) => "${price} / mois";

  static String m22(price) => "${price} / an";

  static String m23(date) =>
      "Votre essai Pro gratuit est actif jusqu’au ${date}. Abonnez-vous avant la fin pour garder toutes les fonctions Pro sans interruption.";

  static String m24(proName) =>
      "Votre essai Pro gratuit est terminé. Continuez à profiter de toutes les fonctions Pro avec ${proName}.";

  static String m25(days) =>
      "Profitez gratuitement de toutes les fonctions de Zappit Pro pendant ${days} jours. Sans carte bancaire, sans prélèvement automatique.";

  static String m26(date) => "Essai Pro gratuit jusqu’au ${date}";

  static String m27(proName) => "${proName} restauré";

  static String m28(site) => "Retirer ${site} des favoris";

  static String m29(site) => "${site} retiré des favoris";

  static String m30(site) => "Déplacer ${site}";

  static String m31(percent) => "−${percent} %";

  static String m32(number) => "Saison ${number}";

  static String m33(count) => "${count} s";

  static String m34(site) => "Réglages ${site}";

  static String m35(count) =>
      "Retour à 1x. Sans Pro, cette vitesse est disponible pendant ${count} secondes.";

  static String m36(browser) => "Connecté à ${browser}";

  static String m37(browser) => "Non connecté à ${browser}";

  static String m38(price, date) =>
      "Votre essai gratuit se termine demain. ${price} sera débité le ${date}. Si vous ne souhaitez pas continuer, résiliez votre abonnement avant cette date.";

  static String m39(price) =>
      "Commence par un essai gratuit, puis ${price}/an.";

  static String m40(count, price) =>
      "Commence par un essai gratuit de ${count} jours, puis ${price}/an.";

  static String m41(count, price) =>
      "Commence par un essai gratuit de ${count} mois, puis ${price}/an.";

  static String m42(count, price) =>
      "Commence par un essai gratuit de ${count} an(s), puis ${price}/an.";

  static String m43(count) => "À suivre · lecture dans ${count} s";

  static String m44(count) => "Essai de Voice Boost, encore ${count} secondes";

  static String m45(count) =>
      "Voice Boost est désactivé. Sans Pro, Voice Boost est disponible pendant ${count} secondes.";

  static String m46(proName) => "🎉 Bienvenue dans ${proName} 🤗";

  static String m47(number) => "Fenêtre ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "Répétitions de la boucle A-B",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "La boucle A-B n’est pas disponible pour les directs",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Connexion"),
    "adBadge": MessageLookupByLibrary.simpleMessage("PUB"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage(
      "Toutes les catégories",
    ),
    "allSites": MessageLookupByLibrary.simpleMessage("Tous les sites"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "Vous avez déjà cet abonnement. Essayez « Restaurer les achats ».",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Retour"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "Le navigateur ne répond pas",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Autorisez l’accès à l’appareil photo dans Réglages pour scanner le code.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "L’appareil photo n’est pas disponible pour le moment.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Annuler"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Sans engagement : résiliez à tout moment dans vos abonnements.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger cette page",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Cette vidéo ne peut pas être ouverte sur le téléphone",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Aucun navigateur joignable",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "Impossible de se déplacer dans cette vidéo",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage(
      "Langue des sous-titres",
    ),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Sous-titres en bas",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Sous-titres au milieu",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage(
      "Sous-titres en haut",
    ),
    "captions": MessageLookupByLibrary.simpleMessage("Sous-titres"),
    "captionsOff": MessageLookupByLibrary.simpleMessage(
      "Sous-titres désactivés",
    ),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Sous-titres activés"),
    "categories": MessageLookupByLibrary.simpleMessage("Catégories"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Touchez l’étoile d’une catégorie pour l’ajouter ici.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Chapitres"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Impossible de changer de chapitre pendant une publicité",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Vérifiez votre connexion internet et réessayez.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Vérifiez votre connexion et réessayez.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Choisir la vidéo suivante",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Effacer"),
    "close": MessageLookupByLibrary.simpleMessage("Fermer"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Connecter un nouveau navigateur",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Connectez-vous d’abord à un navigateur",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Connecté"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Nous contacter"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Merci de ne pas effacer les informations ci-dessous.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Impossible de récupérer le lien de la vidéo",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger les épisodes",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Impossible de charger la playlist",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Impossible d’ouvrir le lien",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Impossible de lire les options de qualité sur la page.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Supprimer"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Déconnecter"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Déconnecter ce téléphone",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Ce téléphone ne contrôlera plus votre ordinateur. Pour le reconnecter, scannez le code QR sur votre ordinateur.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Bas"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Saisissez un lien commençant par http ou https",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Épisodes"),
    "error": MessageLookupByLibrary.simpleMessage("Erreur"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Ce bouton est introuvable sur la page",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Impossible pendant une publicité",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "Le point de fin doit être après le point de départ",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage(
      "Un problème est survenu",
    ),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Impossible d’ouvrir ce lien",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Aucun navigateur sélectionné",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Aucune vidéo n’est en cours de lecture",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "Le site ne l’a pas modifié",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Ce site ne le permet pas",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "Le point de départ doit être avant le point de fin",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Cet onglet est déjà fermé",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Quitter le plein écran",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "L’extension Zappit a été mise à jour. Rechargez la page dans votre navigateur pour continuer à utiliser toutes les commandes.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("FAQ"),
    "favorites": MessageLookupByLibrary.simpleMessage("Favoris"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Touchez l’étoile d’un site pour l’ajouter ici.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Image par image"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Essai gratuit"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Toutes les fonctions débloquées",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Plein écran"),
    "generalSettings": MessageLookupByLibrary.simpleMessage(
      "Réglages généraux",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("OK"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Masquer le chat"),
    "home": MessageLookupByLibrary.simpleMessage("Accueil"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage(
      "Sous-titres plus grands",
    ),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "C’est la dernière vidéo de la playlist",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("En savoir plus"),
    "left": MessageLookupByLibrary.simpleMessage("Gauche"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Collez un lien vidéo et touchez « Envoyer ». Il s’ouvre dans un nouvel onglet de votre navigateur.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("DIRECT"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Impossible de revenir en arrière dans ce direct",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Vitesse en appui long",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Fin de la boucle"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Boucle désactivée"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Boucle activée"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Début de la boucle"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Gérer l’abonnement",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Cette playlist enchaîne sans fin de nouvelles vidéos, elle ne peut donc pas être répétée",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Cette playlist enchaîne sans fin de nouvelles vidéos, elle ne peut donc pas être lue en aléatoire",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("Mensuel"),
    "mute": MessageLookupByLibrary.simpleMessage("Couper le son"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Chapitre suivant"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Épisode suivant"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Image suivante"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Onglet suivant"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Vidéo suivante"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Aucun navigateur n’est connecté. Ouvrez votre navigateur avec l’extension Zappit et réessayez.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Ouvrez sur votre ordinateur le navigateur connecté.\n2. S’il ne se connecte pas, cliquez sur l’icône Zappit dans la barre d’outils de votre navigateur.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Aucune catégorie trouvée",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "Aucun lien trouvé dans ce que vous avez partagé",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Aucun autre onglet"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage(
      "Pas d’épisode suivant",
    ),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Aucun onglet ouvert"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Il n’y a pas de page précédente",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Aucun réglage pour ce site pour l’instant.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "Cette vidéo n’a pas de sous-titres",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Non merci"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "La page ouverte dans le navigateur ne contient aucune vidéo.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Indisponible pendant une publicité",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Indisponible pour les publications photo",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Non connecté"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage(
      "Aucune vidéo trouvée",
    ),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "Cet onglet ne contient aucune vidéo. Choisissez un autre onglet ou collez un lien vidéo.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Rien à restaurer",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Aucun abonnement Zappit Pro actif n’a été trouvé pour ce compte.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Ajouter l’extension",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Ajoutée"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Connectez-vous à votre ordinateur",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Connectez votre téléphone",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Télécommande connectée",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Scannez ce code avec l’app Zappit sur votre téléphone.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Adieu la souris."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Vos téléphones"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Vérifiez votre connexion internet. Zappit se reconnecte tout seul.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Toucher lecture/pause dans l’app Zappit met en pause puis relance la vidéo sur l’ordinateur portable",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Saisie de zappit.tv/get dans le navigateur et ajout de l’extension Zappit",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Commencez par ajouter l’extension Zappit à votre navigateur",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Clic sur l’icône Zappit dans le navigateur, puis scan du code QR avec le téléphone",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Cliquez sur l’icône Zappit dans la barre d’outils du navigateur, puis scannez le code QR. Une fois connecté, lancez une vidéo YouTube et laissez-vous surprendre !",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage(
      "Scannez le code QR",
    ),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Clic sur l’icône Zappit dans la barre d’outils du navigateur",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage(
      "Boucle A-B",
    ),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Image par image",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Passer les pubs",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage(
      "Vitesse de lecture",
    ),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Commencer"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Vous ne voyez pas l’icône Zappit ?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Vous ne voyez pas l’icône Zappit ? Ouvre la réponse dans la FAQ",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Suivant"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "Ouvrir le scanner QR",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Envoyer le lien d’installation",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Mettez en pause, naviguez et passez les pubs depuis votre lit.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Ouvrir un lien"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Ouvrir un lien dans le navigateur",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Ce code a expiré. Scannez le nouveau code sur votre ordinateur.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Ce code n’est plus valide. Scannez le nouveau code sur votre ordinateur.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Ce code a déjà été utilisé. Scannez le nouveau code sur votre ordinateur.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Connexion impossible. Vérifiez votre connexion internet et réessayez.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Comment installer l’extension",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "Cet ordinateur a déjà 5 téléphones connectés. Ouvrez Zappit sur l’un de vos autres téléphones connectés et touchez « Déconnecter ce téléphone » dans « Plus ». Si vous n’avez plus accès à vos autres téléphones, ouvrez « Réglages » dans l’extension Zappit sur votre ordinateur et cliquez sur « Réinitialiser ».",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Connectez-vous à l’extension du navigateur",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Coller"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Coller un lien"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Collez un lien vidéo",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Pause"),
    "paymentPending": MessageLookupByLibrary.simpleMessage(
      "Paiement en attente",
    ),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "Pro s’activera dès que votre paiement sera confirmé.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Nom du téléphone"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Saisissez un nom."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Affiché dans l’extension Zappit sur votre ordinateur.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Choisir un onglet"),
    "play": MessageLookupByLibrary.simpleMessage("Lecture"),
    "playInApp": MessageLookupByLibrary.simpleMessage(
      "Continuer sur le téléphone",
    ),
    "playNow": MessageLookupByLibrary.simpleMessage("Lire maintenant"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Lancez d’abord une vidéo dans le navigateur",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("En lecture"),
    "playlist": MessageLookupByLibrary.simpleMessage("Playlist"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Cette playlist ne peut pas être répétée",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Cette playlist ne peut pas être lue en aléatoire",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage(
      "Chapitre précédent",
    ),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Image précédente"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Onglet précédent"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Vidéo précédente"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Politique de confidentialité",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Appuyer sur les boutons de début et de fin du téléphone place A et B, et le passage entre les deux se répète sur l’ordinateur, plus de trois fois",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "Appuyer sur 2× puis sur 0,5× sur le téléphone accélère puis ralentit la vidéo sur l’ordinateur",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "Sur le téléphone, Passer la pub passe la pub sur l’ordinateur, puis un appui sur un chapitre y fait aller la vidéo",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Vidéo en pause, tourner la molette du téléphone déplace la balle sur l’ordinateur image par image",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Avec la boucle activée sur le téléphone, la vidéo sur l’ordinateur recommence à chaque fin, plus de trois fois",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "Activer Voice Boost sur le téléphone rend la voix plus forte et la musique de fond plus douce sur l’ordinateur, et il reste activé",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Exploitez toute la puissance de votre télécommande",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Montre comment ça marche",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "Boucle A-B illimitée",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Marquez un début et une fin : ce passage se répète autant que vous voulez. La version gratuite est limitée à 3 boucles.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Toutes les vitesses de lecture au choix",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "Toutes les vitesses, de 0,5× à 3×. La version gratuite propose 1× et 1,25×.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Débloquez les télécommandes dédiées aux sites compatibles",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Des boutons adaptés à chaque site : Passer la pub et chapitres sur YouTube, Passer l’intro et épisodes sur Netflix, et plus encore.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Molette image par image",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Mettez en pause, puis tournez la molette pour avancer image par image. Lancez-la pour aller plus vite.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Lecture en boucle illimitée",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Lisez la vidéo entière encore et encore. La version gratuite est limitée à 3 boucles.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Voice Boost illimité",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "Les voix ressortent de la musique et des bruits de fond. Gratuit : 10 secondes à la fois ; avec Pro, il reste activé.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Merci d’avoir essayé Zappit Pro ! Abonnez-vous pour continuer à profiter de toutes les fonctions Pro sans interruption.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Votre essai Pro gratuit est terminé",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Votre essai Pro gratuit se termine demain",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Votre abonnement Pro est terminé",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Exploitez toute la puissance de votre télécommande.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage("Achat annulé"),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Rien n’a été débité. Vous pouvez réessayer à tout moment.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage("Échec de l’achat"),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Achat non activé",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "Votre paiement a abouti, mais Pro n’est pas encore actif. Essayez « Restaurer les achats ».",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Les achats ne sont pas autorisés sur cet appareil ou ce compte.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "La qualité n’a pas changé",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Noter Zappit"),
    "reload": MessageLookupByLibrary.simpleMessage("Recharger"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Me le rappeler"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage(
      "Réglages de la télécommande",
    ),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Maintenez un élément, puis faites-le glisser pour le déplacer",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Répétition désactivée"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage(
      "Répétition désactivée",
    ),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Répétition activée"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Répétition de cette playlist",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Revoir depuis le début"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "Échec de la restauration",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Restaurer les achats",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Droite"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "Zappit ne parvient pas à accéder à cette page. Quittez Safari, puis rouvrez-le.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Enregistrer"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage(
      "Rechercher une catégorie",
    ),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Intervalle de saut"),
    "select": MessageLookupByLibrary.simpleMessage("Sélectionner"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Aucune lecture en cours",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Cliquez sur une vidéo sur votre ordinateur pour la lancer. La télécommande apparaîtra alors ici.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Envoyer"),
    "settings": MessageLookupByLibrary.simpleMessage("Réglages"),
    "showChat": MessageLookupByLibrary.simpleMessage("Afficher le chat"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage(
      "Lecture aléatoire désactivée",
    ),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Lecture aléatoire désactivée",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage(
      "Lecture aléatoire activée",
    ),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Lecture aléatoire de cette playlist",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Web"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Passer la pub"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Passer l’intro"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Passer le récap"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage(
      "Sous-titres plus petits",
    ),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Touchez pour savoir comment activer le son.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Pourquoi je n’entends rien ?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Son"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Commencer l’essai gratuit",
    ),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Un problème est survenu lors de l’achat. Réessayez dans un instant.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "L’achat est impossible pour le moment. Veuillez réessayer plus tard.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("S’abonner"),
    "success": MessageLookupByLibrary.simpleMessage("Terminé"),
    "support": MessageLookupByLibrary.simpleMessage("Aide"),
    "supportedSites": MessageLookupByLibrary.simpleMessage("Sites compatibles"),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Ces sites ont une télécommande conçue spécialement pour eux. Sur tous les autres sites, Zappit fonctionne comme une télécommande standard.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Connecter"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Si vous vous connectez à un nouveau navigateur, ce téléphone sera déconnecté du navigateur actuel.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Plus"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Télécommande"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Onglets"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Touchez pour garder toutes les fonctions Pro.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("En parler à un ami"),
    "termsOfService": MessageLookupByLibrary.simpleMessage(
      "Conditions d’utilisation",
    ),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Mode cinéma"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Rappel d’essai gratuit",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Un rappel avant la fin de votre essai gratuit",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Voulez-vous un rappel la veille de la fin de votre essai gratuit, pour ne jamais être débité par surprise ?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "L’essai gratuit de votre abonnement Zappit Pro se termine bientôt",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Rappel de fin d’essai",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Réessayer"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Désactivez d’abord la boucle A-B",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Guide"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Indisponible"),
    "undo": MessageLookupByLibrary.simpleMessage("Annuler"),
    "unmute": MessageLookupByLibrary.simpleMessage("Réactiver le son"),
    "untitled": MessageLookupByLibrary.simpleMessage("Sans titre"),
    "up": MessageLookupByLibrary.simpleMessage("Haut"),
    "upNext": MessageLookupByLibrary.simpleMessage("À suivre"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Passer à Pro"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Qualité vidéo"),
    "view": MessageLookupByLibrary.simpleMessage("Voir"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "Voice Boost est indisponible pendant une publicité",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage(
      "Voice Boost désactivé",
    ),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost activé"),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost activé : les voix sont plus nettes",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Cette vidéo n’est pas compatible avec Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Baisser le volume"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Monter le volume"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "En attente de votre navigateur…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Revoir"),
    "watching": MessageLookupByLibrary.simpleMessage("En cours"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("Annuel"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("votre navigateur"),
    "youreConnected": MessageLookupByLibrary.simpleMessage(
      "Vous êtes connecté !",
    ),
    "youreOffline": MessageLookupByLibrary.simpleMessage(
      "Vous êtes hors ligne",
    ),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("Accueil YouTube"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Cours"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Téléchargements"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Explorer"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Jeux vidéo"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Historique"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("Vidéos J’aime"),
    "ytLive": MessageLookupByLibrary.simpleMessage("En direct"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage(
      "Abonnements payants",
    ),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Musique"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Playlists"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Podcasts"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Abonnements"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Vidéos"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage(
      "À regarder plus tard",
    ),
    "ytYou": MessageLookupByLibrary.simpleMessage("Vous"),
  };
}
