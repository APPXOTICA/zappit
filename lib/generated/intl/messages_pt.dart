// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a pt locale. All the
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
  String get localeName => 'pt';

  static String m0(site) => "Adicionar ${site} aos Favoritos";

  static String m1(count) => "Voltar ${count} segundos";

  static String m2(browser) =>
      "${browser} não respondeu. Confira se ele está aberto.";

  static String m3(name) => "Canal: ${name}";

  static String m4(current, total) => "Capítulo ${current}/${total}";

  static String m5(browser) => "Conectado a ${browser}";

  static String m6(count) => "Avançar ${count} segundos";

  static String m7(count) =>
      "${Intl.plural(count, one: '${count} dia de teste grátis', other: '${count} dias de teste grátis')}";

  static String m8(count) =>
      "${Intl.plural(count, one: '${count} mês de teste grátis', other: '${count} meses de teste grátis')}";

  static String m9(count) =>
      "${Intl.plural(count, one: '${count} semana de teste grátis', other: '${count} semanas de teste grátis')}";

  static String m10(count) =>
      "${Intl.plural(count, one: '${count} ano de teste grátis', other: '${count} anos de teste grátis')}";

  static String m11(price) => "Só ${price}/mês";

  static String m12(count) => "${count} min";

  static String m13(time) => "Novo código em ${time}";

  static String m14(url) =>
      "Abra ${url} no navegador do computador para instalar a extensão do Zappit.";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "Etapa ${current} de ${total}";

  static String m17(platforms) => "Controle ${platforms} pelo celular";

  static String m18(site) => "Abrir ${site}";

  static String m19(browser) => "Aberto em ${browser}";

  static String m20(browser) => "Abrindo em ${browser}…";

  static String m21(price) => "${price} / mês";

  static String m22(price) => "${price} / ano";

  static String m23(date) =>
      "Seu período grátis do Pro vai até ${date}. Assine antes do fim para continuar com todos os recursos Pro sem interrupção.";

  static String m24(proName) =>
      "Seu período grátis do Pro terminou. Assine o ${proName} para continuar com todos os recursos Pro.";

  static String m25(days) =>
      "Aproveite todos os recursos do Zappit Pro por ${days} dias. É totalmente grátis, sem cobrança automática.";

  static String m26(date) => "Período grátis do Pro até ${date}";

  static String m27(proName) => "${proName} restaurado";

  static String m28(site) => "Remover ${site} dos Favoritos";

  static String m29(site) => "${site} removido dos Favoritos";

  static String m30(site) => "Reordenar ${site}";

  static String m31(percent) => "Economize ${percent}%";

  static String m32(number) => "Temporada ${number}";

  static String m33(count) => "${count} s";

  static String m34(site) => "Configurações do ${site}";

  static String m35(count) =>
      "De volta a 1x. Sem o Pro, você pode usar esta velocidade por ${count} segundos.";

  static String m36(browser) => "Conectado a ${browser}";

  static String m37(browser) => "Não conectado a ${browser}";

  static String m38(price, date) =>
      "Seu teste grátis termina amanhã. A cobrança de ${price} será feita em ${date}. Se não quiser continuar, cancele a assinatura antes disso.";

  static String m39(price) =>
      "Começa com um teste grátis, depois ${price}/ano.";

  static String m40(count, price) =>
      "Começa com ${Intl.plural(count, one: '${count} dia', other: '${count} dias')} de teste grátis, depois ${price}/ano.";

  static String m41(count, price) =>
      "Começa com ${Intl.plural(count, one: '${count} mês', other: '${count} meses')} de teste grátis, depois ${price}/ano.";

  static String m42(count, price) =>
      "Começa com ${Intl.plural(count, one: '${count} ano', other: '${count} anos')} de teste grátis, depois ${price}/ano.";

  static String m43(count) => "A seguir · começa em ${count} s";

  static String m44(count) => "Teste do Voice Boost, faltam ${count} segundos";

  static String m45(count) =>
      "Voice Boost desativado. Sem o Pro, você pode usar o Voice Boost por ${count} segundos.";

  static String m46(proName) => "🎉 ${proName} ativado! 🤗";

  static String m47(number) => "Janela ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage(
      "Repetições do A-B Loop",
    ),
    "abOffForLive": MessageLookupByLibrary.simpleMessage(
      "O A-B Loop fica desativado em transmissões ao vivo",
    ),
    "account": MessageLookupByLibrary.simpleMessage("Conexão"),
    "adBadge": MessageLookupByLibrary.simpleMessage("ANÚNCIO"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage(
      "Todas as categorias",
    ),
    "allSites": MessageLookupByLibrary.simpleMessage("Todos os sites"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "Você já tem esta assinatura. Toque em “Restaurar compras”.",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Voltar"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage(
      "O navegador não está respondendo",
    ),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "Permita o acesso à câmera nas configurações do celular para ler o código.",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage(
      "A câmera não está disponível agora.",
    ),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage(
      "Cancele quando quiser nas configurações de assinatura do celular.",
    ),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage(
      "Não foi possível carregar esta página",
    ),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage(
      "Este vídeo não pode ser aberto no celular",
    ),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage(
      "Nenhum navegador encontrado",
    ),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage(
      "Não é possível avançar ou voltar neste vídeo",
    ),
    "captionLanguage": MessageLookupByLibrary.simpleMessage(
      "Idioma da legenda",
    ),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage(
      "Legendas embaixo",
    ),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage(
      "Legendas no meio",
    ),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage(
      "Legendas no topo",
    ),
    "captions": MessageLookupByLibrary.simpleMessage("Legendas"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("Legendas desativadas"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("Legendas ativadas"),
    "categories": MessageLookupByLibrary.simpleMessage("Categorias"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Toque na estrela de uma categoria para adicioná-la aqui.",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("Capítulos"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage(
      "Não dá para pular capítulos durante um anúncio",
    ),
    "checkConnection": MessageLookupByLibrary.simpleMessage(
      "Verifique sua conexão com a internet e tente de novo.",
    ),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage(
      "Verifique sua conexão e tente de novo.",
    ),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage(
      "Escolha o próximo vídeo",
    ),
    "clear": MessageLookupByLibrary.simpleMessage("Limpar"),
    "close": MessageLookupByLibrary.simpleMessage("Fechar"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage(
      "Conectar um novo navegador",
    ),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage(
      "Conecte-se a um navegador primeiro",
    ),
    "connected": MessageLookupByLibrary.simpleMessage("Conectado"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("Fale conosco"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage(
      "Não apague as informações abaixo.",
    ),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage(
      "Não foi possível obter o link do vídeo",
    ),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage(
      "Não foi possível carregar os episódios",
    ),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage(
      "Não foi possível carregar a playlist",
    ),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage(
      "Não foi possível abrir o link",
    ),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage(
      "Não foi possível ler as opções de qualidade na página.",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Excluir"),
    "disconnect": MessageLookupByLibrary.simpleMessage("Desconectar"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage(
      "Desconectar este celular",
    ),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "Este celular vai deixar de controlar o computador. Para conectar de novo, leia o código QR no computador.",
    ),
    "down": MessageLookupByLibrary.simpleMessage("Baixo"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "Digite um link que comece com http ou https",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("Episódios"),
    "error": MessageLookupByLibrary.simpleMessage("Erro"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage(
      "Não foi possível encontrar esse botão na página",
    ),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage(
      "Não é possível fazer isso durante um anúncio",
    ),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage(
      "O ponto final precisa vir depois do ponto inicial",
    ),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Algo deu errado"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage(
      "Não é possível abrir esse link",
    ),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage(
      "Nenhum navegador selecionado",
    ),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage(
      "Nenhum vídeo está tocando",
    ),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage(
      "O site não fez a alteração",
    ),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage(
      "Este site não oferece esse recurso",
    ),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage(
      "O ponto inicial precisa vir antes do ponto final",
    ),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage(
      "Essa aba já foi fechada",
    ),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage(
      "Sair da tela cheia",
    ),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "A extensão do Zappit foi atualizada. Recarregue a página no navegador do computador para continuar usando todos os controles.",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("Perguntas frequentes"),
    "favorites": MessageLookupByLibrary.simpleMessage("Favoritos"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Toque na estrela de um site para adicioná-lo aqui.",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("Quadro a quadro"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("Teste grátis"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage(
      "Todos os recursos liberados",
    ),
    "fullScreen": MessageLookupByLibrary.simpleMessage("Tela cheia"),
    "generalSettings": MessageLookupByLibrary.simpleMessage(
      "Configurações gerais",
    ),
    "gotIt": MessageLookupByLibrary.simpleMessage("Entendi"),
    "hideChat": MessageLookupByLibrary.simpleMessage("Ocultar chat"),
    "home": MessageLookupByLibrary.simpleMessage("Início"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("Legendas maiores"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "Este é o último vídeo da playlist",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("Saiba mais"),
    "left": MessageLookupByLibrary.simpleMessage("Esquerda"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "Cole o link de um vídeo e toque em Enviar. Ele abre em uma nova aba do seu navegador.",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("AO VIVO"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage(
      "Não é possível voltar nesta transmissão ao vivo",
    ),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage(
      "Velocidade ao segurar",
    ),
    "loopEnd": MessageLookupByLibrary.simpleMessage("Fim do loop"),
    "loopOff": MessageLookupByLibrary.simpleMessage("Repetição desativada"),
    "loopOn": MessageLookupByLibrary.simpleMessage("Repetição ativada"),
    "loopStart": MessageLookupByLibrary.simpleMessage("Início do loop"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage(
      "Gerenciar assinatura",
    ),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Esta playlist toca vídeos novos sem parar, então não dá para repeti-la",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Esta playlist toca vídeos novos sem parar, então não dá para usar o aleatório",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("Mensal"),
    "mute": MessageLookupByLibrary.simpleMessage("Silenciar"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("Próximo capítulo"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("Próximo episódio"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("Próximo quadro"),
    "nextTab": MessageLookupByLibrary.simpleMessage("Próxima aba"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("Próximo vídeo"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "Nenhum navegador está conectado. Abra seu navegador com a extensão do Zappit e tente de novo.",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. Abra no computador o navegador conectado.\n2. Se ele não conectar, clique no ícone do Zappit na barra de ferramentas do navegador.",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage(
      "Nenhuma categoria encontrada",
    ),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage(
      "Nenhum link encontrado no que você compartilhou",
    ),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("Não há mais abas"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage(
      "Não há próximo episódio",
    ),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("Nenhuma aba aberta"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage(
      "Não há página anterior para voltar",
    ),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage(
      "Ainda não há configurações para este site.",
    ),
    "noSubtitles": MessageLookupByLibrary.simpleMessage(
      "Este vídeo não tem legendas",
    ),
    "noThanks": MessageLookupByLibrary.simpleMessage("Não, obrigado"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage(
      "Não há vídeos nesta página.",
    ),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage(
      "Indisponível durante um anúncio",
    ),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage(
      "Indisponível em posts de foto",
    ),
    "notConnected": MessageLookupByLibrary.simpleMessage("Não conectado"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage(
      "Nenhum vídeo encontrado",
    ),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "Não há vídeo nesta tela. Escolha outra aba ou cole o link de um vídeo.",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage(
      "Nada para restaurar",
    ),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "Nenhuma assinatura ativa do Zappit Pro foi encontrada nesta conta.",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage(
      "Adicionar extensão",
    ),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("Adicionada"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage(
      "Conecte-se ao computador",
    ),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage(
      "Conecte seu celular",
    ),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage(
      "Controle conectado",
    ),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "Leia este código com o app Zappit no celular.",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("Esqueça o mouse."),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("Seus celulares"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "Verifique sua conexão com a internet. O Zappit se reconecta sozinho.",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Tocar em reproduzir/pausar no app Zappit pausa e retoma o vídeo no notebook",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Digitando zappit.tv/get no navegador e adicionando a extensão do Zappit",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "Primeiro, adicione a extensão do Zappit ao navegador",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Clicando no ícone do Zappit no navegador e lendo o código QR com o celular",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "Clique no ícone do Zappit na barra de ferramentas do navegador e escaneie o código QR. Depois de conectar, reproduza um vídeo do YouTube e veja a mágica acontecer!",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage(
      "Leia o código QR",
    ),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "Clicando no ícone do Zappit na barra de ferramentas do navegador",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage("Loop A-B"),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage(
      "Quadro a quadro",
    ),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage(
      "Pular anúncios",
    ),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage(
      "Velocidade",
    ),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Começar"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "Não está vendo o ícone do Zappit?",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "Não está vendo o ícone do Zappit? Abre a resposta nas perguntas frequentes",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Avançar"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage(
      "Abrir leitor de QR",
    ),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage(
      "Enviar link de instalação",
    ),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "Pause, navegue e pule anúncios direto da cama.",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("Abrir um link"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage(
      "Abrir um link no navegador",
    ),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "Este código expirou. Leia o novo código no computador.",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "Este código não é mais válido. Leia o novo código no computador.",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "Este código já foi usado. Leia o novo código no computador.",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível conectar. Verifique sua conexão com a internet e tente de novo.",
    ),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage(
      "Como instalar a extensão",
    ),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "Este computador já tem 5 celulares conectados. Abra o Zappit em um dos seus outros celulares conectados e toque em “Desconectar este celular” em “Mais”. Se não tiver acesso a nenhum deles, abra a extensão do Zappit no computador e clique em “Configurações” > “Redefinir”.",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage(
      "Conecte-se à extensão do navegador",
    ),
    "paste": MessageLookupByLibrary.simpleMessage("Colar"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("Colar link"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage(
      "Cole o link de um vídeo",
    ),
    "pause": MessageLookupByLibrary.simpleMessage("Pausar"),
    "paymentPending": MessageLookupByLibrary.simpleMessage(
      "Pagamento pendente",
    ),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "O Pro será ativado assim que o pagamento for confirmado.",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("Nome do celular"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("Digite um nome."),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "Aparece na extensão do Zappit no computador.",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("Escolher aba"),
    "play": MessageLookupByLibrary.simpleMessage("Reproduzir"),
    "playInApp": MessageLookupByLibrary.simpleMessage("Continuar no celular"),
    "playNow": MessageLookupByLibrary.simpleMessage("Tocar agora"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage(
      "Reproduza um vídeo no navegador primeiro",
    ),
    "playing": MessageLookupByLibrary.simpleMessage("Tocando"),
    "playlist": MessageLookupByLibrary.simpleMessage("Playlist"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage(
      "Não dá para repetir esta playlist",
    ),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage(
      "Não dá para tocar esta playlist em ordem aleatória",
    ),
    "previousChapter": MessageLookupByLibrary.simpleMessage(
      "Capítulo anterior",
    ),
    "previousFrame": MessageLookupByLibrary.simpleMessage("Quadro anterior"),
    "previousTab": MessageLookupByLibrary.simpleMessage("Aba anterior"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("Vídeo anterior"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Política de Privacidade",
    ),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Tocar nos botões de início e fim no celular marca A e B, e o trecho entre eles se repete no notebook, mais de três vezes",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "Tocar em 2× e depois em 0,5× no celular acelera e depois desacelera o vídeo no notebook",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "No celular, Pular anúncio pula o anúncio no notebook e, ao tocar em um capítulo, o vídeo vai até ele",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "Com o vídeo pausado, girar o dial do celular move a bola no notebook um quadro por vez",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "Com a repetição ligada no celular, o vídeo no notebook recomeça toda vez que termina, mais de três vezes",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "Ligar o Voice Boost no celular deixa a voz no notebook mais alta e a música de fundo mais baixa, e ele continua ligado",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage(
      "Libere todo o poder do seu controle",
    ),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage(
      "Mostra como funciona",
    ),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage(
      "A-B Loop ilimitado",
    ),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "Marque um início e um fim, e esse trecho se repete quanto você quiser. A versão gratuita é limitada a 3 repetições.",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage(
      "Todas as velocidades de reprodução liberadas",
    ),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "Todas as velocidades, de 0,5× a 3×. A versão gratuita inclui 1× e 1,25×.",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "Desbloqueie controles exclusivos para sites específicos",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "Botões feitos para cada site: Pular anúncio e capítulos no YouTube, Pular abertura e episódios na Netflix, e mais.",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage(
      "Dial quadro a quadro",
    ),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "Pause e gire o dial para avançar um quadro por vez. Gire com força para ir mais rápido.",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage(
      "Repetição ilimitada do vídeo inteiro",
    ),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "Repita o vídeo inteiro várias vezes. A versão gratuita é limitada a 3 repetições.",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "Voice Boost ilimitado",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "As vozes se destacam da música e do ruído de fundo. Grátis: 10 segundos por vez; com o Pro, fica ligado.",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "Gostou do Zappit Pro? Assine para continuar aproveitando todos os recursos Pro sem interrupção.",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage(
      "Seu período grátis do Pro terminou",
    ),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Seu período grátis do Pro termina amanhã",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "Sua assinatura Pro terminou",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage(
      "Libere todo o poder do seu controle.",
    ),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage(
      "Compra cancelada",
    ),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "Nada foi cobrado. Você pode tentar de novo quando quiser.",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage("A compra falhou"),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage(
      "Compra não ativada",
    ),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "O pagamento foi feito, mas o Pro ainda não está ativo. Toque em “Restaurar compras”.",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Compras não são permitidas neste dispositivo ou conta.",
    ),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage(
      "A qualidade não mudou",
    ),
    "rateZappit": MessageLookupByLibrary.simpleMessage("Avaliar o Zappit"),
    "reload": MessageLookupByLibrary.simpleMessage("Recarregar"),
    "remindMe": MessageLookupByLibrary.simpleMessage("Me avise"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage(
      "Configurações do controle",
    ),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage(
      "Toque e segure um item, depois arraste para reordenar",
    ),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("Repetição desativada"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage(
      "Repetição desativada",
    ),
    "repeatOn": MessageLookupByLibrary.simpleMessage("Repetição ativada"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Repetindo esta playlist",
    ),
    "replay": MessageLookupByLibrary.simpleMessage("Tocar do início"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage(
      "Não foi possível restaurar",
    ),
    "restorePurchases": MessageLookupByLibrary.simpleMessage(
      "Restaurar compras",
    ),
    "right": MessageLookupByLibrary.simpleMessage("Direita"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "O Zappit não consegue acessar esta página. Encerre o Safari e abra-o novamente.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Salvar"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage(
      "Buscar categorias",
    ),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("Intervalo de salto"),
    "select": MessageLookupByLibrary.simpleMessage("Selecionar"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage(
      "Nada tocando",
    ),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Clique em qualquer vídeo no computador para reproduzi-lo. Aí o controle vai aparecer aqui.",
    ),
    "send": MessageLookupByLibrary.simpleMessage("Enviar"),
    "settings": MessageLookupByLibrary.simpleMessage("Configurações"),
    "showChat": MessageLookupByLibrary.simpleMessage("Mostrar chat"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage("Aleatório desativado"),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage(
      "Aleatório desativado",
    ),
    "shuffleOn": MessageLookupByLibrary.simpleMessage("Aleatório ativado"),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage(
      "Tocando esta playlist em ordem aleatória",
    ),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("Web"),
    "skipAd": MessageLookupByLibrary.simpleMessage("Pular anúncio"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("Pular abertura"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("Pular resumo"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("Legendas menores"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Toque para ver como ativar o som.",
    ),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage(
      "Por que não estou ouvindo nada?",
    ),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("Som"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage(
      "Começar teste grátis",
    ),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage(
      "Ocorreu um problema na compra. Tente de novo daqui a pouco.",
    ),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage(
      "Não é possível fazer compras agora. Tente de novo mais tarde.",
    ),
    "subscribe": MessageLookupByLibrary.simpleMessage("Assinar"),
    "success": MessageLookupByLibrary.simpleMessage("Pronto"),
    "support": MessageLookupByLibrary.simpleMessage("Suporte"),
    "supportedSites": MessageLookupByLibrary.simpleMessage("Sites compatíveis"),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "Estes sites têm um controle feito especialmente para eles. Em qualquer outro site, o Zappit funciona como um controle padrão.",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("Conectar"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "Ao conectar a um novo navegador, este celular será desconectado do navegador atual.",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("Mais"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("Controle"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("Abas"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage(
      "Toque para manter todos os recursos Pro.",
    ),
    "tellAFriend": MessageLookupByLibrary.simpleMessage(
      "Indicar para um amigo",
    ),
    "termsOfService": MessageLookupByLibrary.simpleMessage("Termos de Serviço"),
    "theaterMode": MessageLookupByLibrary.simpleMessage("Modo teatro"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage(
      "Lembrete do teste grátis",
    ),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "Um lembrete antes do fim do seu teste grátis",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "Quer que a gente avise um dia antes do fim do seu teste grátis, para você não ter nenhuma cobrança surpresa?",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "O teste grátis do Zappit Pro termina em breve",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage(
      "Lembrete do teste grátis",
    ),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("Tentar de novo"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage(
      "Desative o A-B Loop primeiro",
    ),
    "tutorial": MessageLookupByLibrary.simpleMessage("Guia"),
    "unavailable": MessageLookupByLibrary.simpleMessage("Indisponível"),
    "undo": MessageLookupByLibrary.simpleMessage("Desfazer"),
    "unmute": MessageLookupByLibrary.simpleMessage("Ativar som"),
    "untitled": MessageLookupByLibrary.simpleMessage("Sem título"),
    "up": MessageLookupByLibrary.simpleMessage("Cima"),
    "upNext": MessageLookupByLibrary.simpleMessage("A seguir"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("Fazer upgrade"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("Qualidade do vídeo"),
    "view": MessageLookupByLibrary.simpleMessage("Ver"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "O Voice Boost não está disponível durante um anúncio",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage(
      "Voice Boost desativado",
    ),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost ativado"),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost ativado: vozes mais fáceis de ouvir",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "Este vídeo não é compatível com o Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("Diminuir volume"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("Aumentar volume"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage(
      "Aguardando seu navegador…",
    ),
    "watchAgain": MessageLookupByLibrary.simpleMessage("Assistir de novo"),
    "watching": MessageLookupByLibrary.simpleMessage("Assistindo"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("Anual"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("seu navegador"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("Conectado!"),
    "youreOffline": MessageLookupByLibrary.simpleMessage("Você está offline"),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("Início do YouTube"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("Cursos"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("Downloads"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("Explorar"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("Jogos"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("Histórico"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage(
      "Vídeos marcados com \"Gostei\"",
    ),
    "ytLive": MessageLookupByLibrary.simpleMessage("Ao vivo"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage(
      "Assinaturas de canais",
    ),
    "ytMusic": MessageLookupByLibrary.simpleMessage("Música"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("Playlists"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("Podcasts"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("Inscrições"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("Vídeos"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("Assistir mais tarde"),
    "ytYou": MessageLookupByLibrary.simpleMessage("Você"),
  };
}
