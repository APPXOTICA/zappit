// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh_Hans locale. All the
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
  String get localeName => 'zh_Hans';

  static String m0(site) => "将 ${site} 添加到收藏";

  static String m1(count) => "后退 ${count} 秒";

  static String m2(browser) => "${browser} 没有响应。请确认浏览器已打开。";

  static String m3(name) => "频道：${name}";

  static String m4(current, total) => "章节 ${current}/${total}";

  static String m5(browser) => "已连接到 ${browser}";

  static String m6(count) => "前进 ${count} 秒";

  static String m7(count) => "${count} 天免费试用";

  static String m8(count) => "${count} 个月免费试用";

  static String m9(count) => "${count} 周免费试用";

  static String m10(count) => "${count} 年免费试用";

  static String m11(price) => "每月仅 ${price}";

  static String m12(count) => "${count} 分钟";

  static String m13(time) => "${time} 后刷新二维码";

  static String m14(url) => "在电脑浏览器中打开 ${url}，安装 Zappit 扩展程序。";

  static String m15(current, total) => "${current} / ${total}";

  static String m16(current, total) => "第 ${current} 步，共 ${total} 步";

  static String m17(platforms) => "用手机控制 ${platforms}";

  static String m18(site) => "打开 ${site}";

  static String m19(browser) => "已在 ${browser} 中打开";

  static String m20(browser) => "正在 ${browser} 中打开…";

  static String m21(price) => "${price} / 月";

  static String m22(price) => "${price} / 年";

  static String m23(date) => "Pro 免费体验有效期至 ${date}。到期前订阅，即可继续使用所有 Pro 功能，不会中断。";

  static String m24(proName) => "Pro 免费体验已结束。订阅 ${proName}，即可继续使用所有 Pro 功能。";

  static String m25(days) => "${days} 天内免费畅享 Zappit Pro 全部功能。完全免费，到期不会自动扣费。";

  static String m26(date) => "Pro 免费体验至 ${date}";

  static String m27(proName) => "已恢复 ${proName}";

  static String m28(site) => "将 ${site} 从收藏中移除";

  static String m29(site) => "已将 ${site} 从收藏中移除";

  static String m30(site) => "调整 ${site} 的顺序";

  static String m31(percent) => "省 ${percent}%";

  static String m32(number) => "第 ${number} 季";

  static String m33(count) => "${count} 秒";

  static String m34(site) => "${site} 设置";

  static String m35(count) => "已恢复 1 倍速。免费用户可使用此速度 ${count} 秒。";

  static String m36(browser) => "已连接到 ${browser}";

  static String m37(browser) => "未连接到 ${browser}";

  static String m38(price, date) =>
      "你的免费试用明天结束。${date} 将扣费 ${price}。如果不想继续，请在此之前取消订阅。";

  static String m39(price) => "先免费试用，之后每年 ${price}。";

  static String m40(count, price) => "先免费试用 ${count} 天，之后每年 ${price}。";

  static String m41(count, price) => "先免费试用 ${count} 个月，之后每年 ${price}。";

  static String m42(count, price) => "先免费试用 ${count} 年，之后每年 ${price}。";

  static String m43(count) => "接下来播放 · ${count} 秒后开始";

  static String m44(count) => "Voice Boost 试用，剩余 ${count} 秒";

  static String m45(count) => "Voice Boost 已关闭。免费用户可使用 Voice Boost ${count} 秒。";

  static String m46(proName) => "🎉 已成功开通 ${proName} 🤗";

  static String m47(number) => "窗口 ${number}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "abLoopCount": MessageLookupByLibrary.simpleMessage("区间循环次数"),
    "abOffForLive": MessageLookupByLibrary.simpleMessage("直播无法使用区间循环"),
    "account": MessageLookupByLibrary.simpleMessage("连接"),
    "adBadge": MessageLookupByLibrary.simpleMessage("广告"),
    "addToFavorites": m0,
    "allCategories": MessageLookupByLibrary.simpleMessage("所有类别"),
    "allSites": MessageLookupByLibrary.simpleMessage("所有网站"),
    "alreadySubscribed": MessageLookupByLibrary.simpleMessage(
      "你已拥有此订阅。请尝试“恢复购买”。",
    ),
    "back": MessageLookupByLibrary.simpleMessage("返回"),
    "backSeconds": m1,
    "browserDidNotAnswer": m2,
    "browserNotResponding": MessageLookupByLibrary.simpleMessage("浏览器没有响应"),
    "cameraDenied": MessageLookupByLibrary.simpleMessage(
      "请在“设置”中允许访问相机，以扫描二维码。",
    ),
    "cameraUnavailable": MessageLookupByLibrary.simpleMessage("相机暂时无法使用。"),
    "cancel": MessageLookupByLibrary.simpleMessage("取消"),
    "cancelAnytime": MessageLookupByLibrary.simpleMessage("可随时在订阅管理中取消。"),
    "cantLoadPage": MessageLookupByLibrary.simpleMessage("无法加载此页面"),
    "cantOpenOnPhone": MessageLookupByLibrary.simpleMessage("此视频无法在手机上打开"),
    "cantReachBrowser": MessageLookupByLibrary.simpleMessage("无法连接到浏览器"),
    "cantSeekVideo": MessageLookupByLibrary.simpleMessage("此视频无法拖动进度"),
    "captionLanguage": MessageLookupByLibrary.simpleMessage("字幕语言"),
    "captionPositionBottom": MessageLookupByLibrary.simpleMessage("字幕在下方"),
    "captionPositionMiddle": MessageLookupByLibrary.simpleMessage("字幕在中间"),
    "captionPositionTop": MessageLookupByLibrary.simpleMessage("字幕在上方"),
    "captions": MessageLookupByLibrary.simpleMessage("字幕"),
    "captionsOff": MessageLookupByLibrary.simpleMessage("字幕已关闭"),
    "captionsOn": MessageLookupByLibrary.simpleMessage("字幕已开启"),
    "categories": MessageLookupByLibrary.simpleMessage("类别"),
    "categoryFavoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "点按类别上的星标即可添加到这里。",
    ),
    "channelLabel": m3,
    "chapterPosition": m4,
    "chapters": MessageLookupByLibrary.simpleMessage("章节"),
    "chaptersDuringAd": MessageLookupByLibrary.simpleMessage("广告期间无法跳转章节"),
    "checkConnection": MessageLookupByLibrary.simpleMessage("请检查网络连接后重试。"),
    "checkConnectionShort": MessageLookupByLibrary.simpleMessage("请检查连接后重试。"),
    "chooseNextVideo": MessageLookupByLibrary.simpleMessage("选择下一个视频"),
    "clear": MessageLookupByLibrary.simpleMessage("清除"),
    "close": MessageLookupByLibrary.simpleMessage("关闭"),
    "connectBrowser": MessageLookupByLibrary.simpleMessage("连接新浏览器"),
    "connectBrowserFirst": MessageLookupByLibrary.simpleMessage("请先连接浏览器"),
    "connected": MessageLookupByLibrary.simpleMessage("已连接"),
    "connectedTo": m5,
    "contactUs": MessageLookupByLibrary.simpleMessage("联系我们"),
    "contactUsKeepInfo": MessageLookupByLibrary.simpleMessage("请勿删除以下信息。"),
    "couldNotGetVideoLink": MessageLookupByLibrary.simpleMessage("无法获取视频链接"),
    "couldNotLoadEpisodes": MessageLookupByLibrary.simpleMessage("无法加载剧集"),
    "couldNotLoadPlaylist": MessageLookupByLibrary.simpleMessage("无法加载播放列表"),
    "couldNotOpenLink": MessageLookupByLibrary.simpleMessage("无法打开链接"),
    "couldNotReadQuality": MessageLookupByLibrary.simpleMessage("无法从页面读取画质选项。"),
    "delete": MessageLookupByLibrary.simpleMessage("删除"),
    "disconnect": MessageLookupByLibrary.simpleMessage("断开"),
    "disconnectPhone": MessageLookupByLibrary.simpleMessage("断开此手机"),
    "disconnectPhoneMessage": MessageLookupByLibrary.simpleMessage(
      "这部手机将不再控制你的电脑。如需重新连接，请扫描电脑上的二维码。",
    ),
    "down": MessageLookupByLibrary.simpleMessage("下"),
    "enterValidLink": MessageLookupByLibrary.simpleMessage(
      "请输入以 http 或 https 开头的链接",
    ),
    "episodes": MessageLookupByLibrary.simpleMessage("剧集"),
    "error": MessageLookupByLibrary.simpleMessage("错误"),
    "errorButtonNotFound": MessageLookupByLibrary.simpleMessage("在页面上找不到该按钮"),
    "errorDuringAd": MessageLookupByLibrary.simpleMessage("广告期间无法执行此操作"),
    "errorEndBeforeStart": MessageLookupByLibrary.simpleMessage("结束点必须晚于开始点"),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("出了点问题"),
    "errorInvalidUrl": MessageLookupByLibrary.simpleMessage("无法打开此链接"),
    "errorNoBrowser": MessageLookupByLibrary.simpleMessage("未选择浏览器"),
    "errorNoMedia": MessageLookupByLibrary.simpleMessage("没有正在播放的视频"),
    "errorNotChanged": MessageLookupByLibrary.simpleMessage("网站没有做出更改"),
    "errorNotSupported": MessageLookupByLibrary.simpleMessage("此网站不支持该操作"),
    "errorStartAfterEnd": MessageLookupByLibrary.simpleMessage("开始点必须早于结束点"),
    "errorTabClosed": MessageLookupByLibrary.simpleMessage("该标签页已关闭"),
    "exitFullScreen": MessageLookupByLibrary.simpleMessage("退出全屏"),
    "extensionUpdatedReload": MessageLookupByLibrary.simpleMessage(
      "Zappit 扩展程序已更新。请在电脑上重新加载浏览器页面，以继续使用所有控制功能。",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("常见问题"),
    "favorites": MessageLookupByLibrary.simpleMessage("收藏"),
    "favoritesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "点按网站上的星标即可添加到这里。",
    ),
    "forwardSeconds": m6,
    "frameByFrame": MessageLookupByLibrary.simpleMessage("逐帧"),
    "freeTrial": MessageLookupByLibrary.simpleMessage("免费试用"),
    "freeTrialDays": m7,
    "freeTrialMonths": m8,
    "freeTrialWeeks": m9,
    "freeTrialYears": m10,
    "fullPowerUnlocked": MessageLookupByLibrary.simpleMessage("已解锁全部功能"),
    "fullScreen": MessageLookupByLibrary.simpleMessage("全屏"),
    "generalSettings": MessageLookupByLibrary.simpleMessage("通用设置"),
    "gotIt": MessageLookupByLibrary.simpleMessage("知道了"),
    "hideChat": MessageLookupByLibrary.simpleMessage("隐藏聊天"),
    "home": MessageLookupByLibrary.simpleMessage("首页"),
    "justPerMonth": m11,
    "largerCaptions": MessageLookupByLibrary.simpleMessage("放大字幕"),
    "lastVideoInPlaylist": MessageLookupByLibrary.simpleMessage(
      "这是播放列表中的最后一个视频",
    ),
    "learnMore": MessageLookupByLibrary.simpleMessage("了解更多"),
    "left": MessageLookupByLibrary.simpleMessage("左"),
    "linkPanelHint": MessageLookupByLibrary.simpleMessage(
      "粘贴视频链接并点按“发送”，它会在浏览器的新标签页中打开。",
    ),
    "liveBadge": MessageLookupByLibrary.simpleMessage("直播"),
    "liveCantRewind": MessageLookupByLibrary.simpleMessage("此直播无法后退"),
    "longPressSpeed": MessageLookupByLibrary.simpleMessage("长按倍速"),
    "loopEnd": MessageLookupByLibrary.simpleMessage("循环终点"),
    "loopOff": MessageLookupByLibrary.simpleMessage("循环已关闭"),
    "loopOn": MessageLookupByLibrary.simpleMessage("循环已开启"),
    "loopStart": MessageLookupByLibrary.simpleMessage("循环起点"),
    "manageSubscription": MessageLookupByLibrary.simpleMessage("管理订阅"),
    "minutesShort": m12,
    "mixCantRepeat": MessageLookupByLibrary.simpleMessage(
      "此播放列表会不断播放新视频，因此无法循环播放",
    ),
    "mixCantShuffle": MessageLookupByLibrary.simpleMessage(
      "此播放列表会不断播放新视频，因此无法随机播放",
    ),
    "monthly": MessageLookupByLibrary.simpleMessage("月度订阅"),
    "mute": MessageLookupByLibrary.simpleMessage("静音"),
    "nextChapter": MessageLookupByLibrary.simpleMessage("下一章节"),
    "nextEpisode": MessageLookupByLibrary.simpleMessage("下一集"),
    "nextFrame": MessageLookupByLibrary.simpleMessage("下一帧"),
    "nextTab": MessageLookupByLibrary.simpleMessage("下一个标签页"),
    "nextVideo": MessageLookupByLibrary.simpleMessage("下一个视频"),
    "noBrowserConnectedShare": MessageLookupByLibrary.simpleMessage(
      "没有已连接的浏览器。请打开安装了 Zappit 扩展程序的浏览器后重试。",
    ),
    "noBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "1. 在电脑上打开已连接的浏览器。\n2. 如果仍未连接，请点击浏览器顶部工具栏中的 Zappit 图标。",
    ),
    "noCategoriesFound": MessageLookupByLibrary.simpleMessage("未找到类别"),
    "noLinkInShare": MessageLookupByLibrary.simpleMessage("分享的内容中没有找到链接"),
    "noMoreTabs": MessageLookupByLibrary.simpleMessage("没有更多标签页"),
    "noNextEpisode": MessageLookupByLibrary.simpleMessage("没有下一集"),
    "noOpenTabs": MessageLookupByLibrary.simpleMessage("没有打开的标签页"),
    "noPreviousPage": MessageLookupByLibrary.simpleMessage("没有可返回的上一页"),
    "noSiteSettings": MessageLookupByLibrary.simpleMessage("此网站暂无设置。"),
    "noSubtitles": MessageLookupByLibrary.simpleMessage("此视频没有字幕"),
    "noThanks": MessageLookupByLibrary.simpleMessage("不用了"),
    "noVideosOnPage": MessageLookupByLibrary.simpleMessage("此页面上没有视频。"),
    "notAvailableDuringAd": MessageLookupByLibrary.simpleMessage("广告期间不可用"),
    "notAvailableForPhotos": MessageLookupByLibrary.simpleMessage("图片帖子不支持此功能"),
    "notConnected": MessageLookupByLibrary.simpleMessage("未连接"),
    "nothingPlaying": MessageLookupByLibrary.simpleMessage("未找到视频"),
    "nothingPlayingMessage": MessageLookupByLibrary.simpleMessage(
      "此画面中没有视频。请选择其他标签页，或粘贴视频链接。",
    ),
    "nothingToRestore": MessageLookupByLibrary.simpleMessage("没有可恢复的购买"),
    "nothingToRestoreMessage": MessageLookupByLibrary.simpleMessage(
      "此账户下未找到有效的 Zappit Pro 订阅。",
    ),
    "obAnimAddExtension": MessageLookupByLibrary.simpleMessage("添加扩展程序"),
    "obAnimAdded": MessageLookupByLibrary.simpleMessage("已添加"),
    "obAnimConnectComputer": MessageLookupByLibrary.simpleMessage("连接到你的电脑"),
    "obAnimConnectPhone": MessageLookupByLibrary.simpleMessage("连接手机"),
    "obAnimNewCode": m13,
    "obAnimRemoteConnected": MessageLookupByLibrary.simpleMessage("遥控器已连接"),
    "obAnimScanCode": MessageLookupByLibrary.simpleMessage(
      "用手机上的 Zappit 应用扫描此二维码。",
    ),
    "obAnimTagline": MessageLookupByLibrary.simpleMessage("告别鼠标。"),
    "obAnimYourPhones": MessageLookupByLibrary.simpleMessage("你的手机"),
    "offlineMessage": MessageLookupByLibrary.simpleMessage(
      "请检查网络连接。Zappit 会自动重新连接。",
    ),
    "onboarding0AnimLabel": MessageLookupByLibrary.simpleMessage(
      "在 Zappit 应用中点按播放/暂停按钮，笔记本电脑上的视频随之暂停和继续播放",
    ),
    "onboarding1AnimLabel": MessageLookupByLibrary.simpleMessage(
      "在浏览器中输入 zappit.tv/get 并添加 Zappit 扩展程序",
    ),
    "onboarding1Body": m14,
    "onboarding1Title": MessageLookupByLibrary.simpleMessage(
      "首先，将 Zappit 扩展程序添加到浏览器",
    ),
    "onboarding2AnimLabel": MessageLookupByLibrary.simpleMessage(
      "在浏览器中点击 Zappit 图标，然后用手机扫描二维码",
    ),
    "onboarding2Body": MessageLookupByLibrary.simpleMessage(
      "点击浏览器工具栏中的 Zappit 图标，然后扫描二维码。连接成功后，播放一个 YouTube 视频，见证神奇的时刻！",
    ),
    "onboarding2Title": MessageLookupByLibrary.simpleMessage("扫描二维码"),
    "onboarding3AnimLabel": MessageLookupByLibrary.simpleMessage(
      "点击浏览器工具栏中的 Zappit 图标",
    ),
    "onboardingBenefitAbLoop": MessageLookupByLibrary.simpleMessage("A-B 循环"),
    "onboardingBenefitFrameSeek": MessageLookupByLibrary.simpleMessage("逐帧定位"),
    "onboardingBenefitSkipAds": MessageLookupByLibrary.simpleMessage("跳过广告"),
    "onboardingBenefitSpeed": MessageLookupByLibrary.simpleMessage("倍速控制"),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("开始"),
    "onboardingIconHelp": MessageLookupByLibrary.simpleMessage(
      "看不到 Zappit 图标？",
    ),
    "onboardingIconHelpLabel": MessageLookupByLibrary.simpleMessage(
      "看不到 Zappit 图标？在常见问题中打开答案",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("下一步"),
    "onboardingOpenQrScanner": MessageLookupByLibrary.simpleMessage("开始扫码"),
    "onboardingShareLink": MessageLookupByLibrary.simpleMessage("发送安装链接"),
    "onboardingStepCount": m15,
    "onboardingStepLabel": m16,
    "onboardingWelcomeBody": MessageLookupByLibrary.simpleMessage(
      "躺在床上就能暂停、快进快退、跳过广告。",
    ),
    "onboardingWelcomeTitle": m17,
    "openALink": MessageLookupByLibrary.simpleMessage("打开链接"),
    "openLinkInBrowser": MessageLookupByLibrary.simpleMessage("在浏览器中打开链接"),
    "openSite": m18,
    "openedIn": m19,
    "openingIn": m20,
    "pairCodeExpired": MessageLookupByLibrary.simpleMessage(
      "此二维码已过期。请扫描电脑上的新二维码。",
    ),
    "pairCodeInvalid": MessageLookupByLibrary.simpleMessage(
      "此二维码已失效。请扫描电脑上的新二维码。",
    ),
    "pairCodeUsed": MessageLookupByLibrary.simpleMessage(
      "此二维码已被使用。请扫描电脑上的新二维码。",
    ),
    "pairFailed": MessageLookupByLibrary.simpleMessage("无法连接。请检查网络连接后重试。"),
    "pairHowToInstall": MessageLookupByLibrary.simpleMessage("如何安装扩展程序"),
    "pairPhoneLimit": MessageLookupByLibrary.simpleMessage(
      "这台电脑已经连接了 5 部手机。请在已连接的其他手机上打开 Zappit，在“更多”中点按“断开此手机”。如果无法使用其他已连接的手机，请在电脑上打开 Zappit 扩展程序，点击“设置”>“重置”。",
    ),
    "pairTitle": MessageLookupByLibrary.simpleMessage("连接到浏览器扩展程序"),
    "paste": MessageLookupByLibrary.simpleMessage("粘贴"),
    "pasteALink": MessageLookupByLibrary.simpleMessage("粘贴链接"),
    "pasteVideoLink": MessageLookupByLibrary.simpleMessage("粘贴视频链接"),
    "pause": MessageLookupByLibrary.simpleMessage("暂停"),
    "paymentPending": MessageLookupByLibrary.simpleMessage("付款待确认"),
    "paymentPendingMessage": MessageLookupByLibrary.simpleMessage(
      "付款确认后，Pro 将立即开启。",
    ),
    "phoneName": MessageLookupByLibrary.simpleMessage("手机名称"),
    "phoneNameEmpty": MessageLookupByLibrary.simpleMessage("请输入名称。"),
    "phoneNameMessage": MessageLookupByLibrary.simpleMessage(
      "会显示在电脑上的 Zappit 扩展程序中。",
    ),
    "pickATab": MessageLookupByLibrary.simpleMessage("选择标签页"),
    "play": MessageLookupByLibrary.simpleMessage("播放"),
    "playInApp": MessageLookupByLibrary.simpleMessage("在手机上继续观看"),
    "playNow": MessageLookupByLibrary.simpleMessage("立即播放"),
    "playVideoFirst": MessageLookupByLibrary.simpleMessage("请先在浏览器中播放视频"),
    "playing": MessageLookupByLibrary.simpleMessage("正在播放"),
    "playlist": MessageLookupByLibrary.simpleMessage("播放列表"),
    "playlistCantRepeat": MessageLookupByLibrary.simpleMessage("此播放列表无法循环播放"),
    "playlistCantShuffle": MessageLookupByLibrary.simpleMessage("此播放列表无法随机播放"),
    "previousChapter": MessageLookupByLibrary.simpleMessage("上一章节"),
    "previousFrame": MessageLookupByLibrary.simpleMessage("上一帧"),
    "previousTab": MessageLookupByLibrary.simpleMessage("上一个标签页"),
    "previousVideo": MessageLookupByLibrary.simpleMessage("上一个视频"),
    "pricePerMonth": m21,
    "pricePerYear": m22,
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("隐私政策"),
    "proAnimAbLoopLabel": MessageLookupByLibrary.simpleMessage(
      "在手机上点起点和终点按钮标记 A 和 B，两者之间的部分在笔记本上重复播放，超过三次",
    ),
    "proAnimAllSpeedsLabel": MessageLookupByLibrary.simpleMessage(
      "在手机上先点 2× 再点 0.5×，笔记本上的视频先变快再变慢",
    ),
    "proAnimDedicatedControllersLabel": MessageLookupByLibrary.simpleMessage(
      "在手机上点跳过广告，笔记本上的广告就被跳过；再点一个章节，视频就跳到那里",
    ),
    "proAnimFrameDialLabel": MessageLookupByLibrary.simpleMessage(
      "视频暂停时转动手机上的拨盘，笔记本上的球一次移动一帧",
    ),
    "proAnimFullLoopLabel": MessageLookupByLibrary.simpleMessage(
      "在手机上打开循环后，笔记本上的视频每次结束都会从头播放，超过三次",
    ),
    "proAnimVoiceBoostLabel": MessageLookupByLibrary.simpleMessage(
      "在手机上打开 Voice Boost，笔记本上的人声变大、背景音乐变小，并一直保持开启",
    ),
    "proBannerSubtitle": MessageLookupByLibrary.simpleMessage("释放遥控器的全部能力"),
    "proBenefitHint": MessageLookupByLibrary.simpleMessage("显示说明"),
    "proFeatureAbLoop": MessageLookupByLibrary.simpleMessage("无限使用区间循环"),
    "proFeatureAbLoopBody": MessageLookupByLibrary.simpleMessage(
      "标记起点和终点，这一段就能想循环多久就循环多久。免费版最多循环 3 次。",
    ),
    "proFeatureAllSpeeds": MessageLookupByLibrary.simpleMessage("全部播放速度任选"),
    "proFeatureAllSpeedsBody": MessageLookupByLibrary.simpleMessage(
      "从 0.5× 到 3× 的所有速度。免费版可用 1× 和 1.25×。",
    ),
    "proFeatureDedicatedControllers": MessageLookupByLibrary.simpleMessage(
      "解锁特定网站专属遥控器",
    ),
    "proFeatureDedicatedControllersBody": MessageLookupByLibrary.simpleMessage(
      "为每个网站定制的按钮：YouTube 的跳过广告和章节、Netflix 的跳过片头和剧集等。",
    ),
    "proFeatureFrameDial": MessageLookupByLibrary.simpleMessage("逐帧拨盘"),
    "proFeatureFrameDialBody": MessageLookupByLibrary.simpleMessage(
      "暂停后转动拨盘，一次前进一帧。快速拨动可以移动得更快。",
    ),
    "proFeatureFullLoop": MessageLookupByLibrary.simpleMessage("无限使用整片循环"),
    "proFeatureFullLoopBody": MessageLookupByLibrary.simpleMessage(
      "整个视频反复播放。免费版最多循环 3 次。",
    ),
    "proFeatureVoiceBoost": MessageLookupByLibrary.simpleMessage(
      "无限使用 Voice Boost",
    ),
    "proFeatureVoiceBoostBody": MessageLookupByLibrary.simpleMessage(
      "让人声从音乐和背景噪音中凸显出来。免费版每次 10 秒，Pro 可以一直开着。",
    ),
    "proPreviewActiveBanner": m23,
    "proPreviewEndedMessage": MessageLookupByLibrary.simpleMessage(
      "觉得 Zappit Pro 怎么样？订阅后即可继续使用所有 Pro 功能，不会中断。",
    ),
    "proPreviewEndedSubtitle": m24,
    "proPreviewEndedTitle": MessageLookupByLibrary.simpleMessage("Pro 免费体验已结束"),
    "proPreviewEndsTomorrow": MessageLookupByLibrary.simpleMessage(
      "Pro 免费体验明天结束",
    ),
    "proPreviewStarted": m25,
    "proPreviewUntil": m26,
    "proRestored": m27,
    "proSubscriptionEnded": MessageLookupByLibrary.simpleMessage(
      "你的 Pro 订阅已结束",
    ),
    "proSubtitle": MessageLookupByLibrary.simpleMessage("释放遥控器的全部能力。"),
    "purchaseCancelled": MessageLookupByLibrary.simpleMessage("购买已取消"),
    "purchaseCancelledMessage": MessageLookupByLibrary.simpleMessage(
      "未产生任何费用。你可以随时重试。",
    ),
    "purchaseFailed": MessageLookupByLibrary.simpleMessage("购买失败"),
    "purchaseNotActivated": MessageLookupByLibrary.simpleMessage("购买未激活"),
    "purchaseNotActivatedMessage": MessageLookupByLibrary.simpleMessage(
      "付款已完成，但 Pro 尚未激活。请尝试“恢复购买”。",
    ),
    "purchasesNotAllowed": MessageLookupByLibrary.simpleMessage("此设备或账户不允许购买。"),
    "qualityNotChanged": MessageLookupByLibrary.simpleMessage("画质没有改变"),
    "rateZappit": MessageLookupByLibrary.simpleMessage("给 Zappit 评分"),
    "reload": MessageLookupByLibrary.simpleMessage("重新加载"),
    "remindMe": MessageLookupByLibrary.simpleMessage("提醒我"),
    "remoteSettings": MessageLookupByLibrary.simpleMessage("遥控器设置"),
    "removeFromFavorites": m28,
    "removedFromFavorites": m29,
    "reorderHint": MessageLookupByLibrary.simpleMessage("按住项目并拖动即可调整顺序"),
    "reorderSite": m30,
    "repeatOff": MessageLookupByLibrary.simpleMessage("循环播放已关闭"),
    "repeatOffNotice": MessageLookupByLibrary.simpleMessage("循环播放已关闭"),
    "repeatOn": MessageLookupByLibrary.simpleMessage("循环播放已开启"),
    "repeatingPlaylist": MessageLookupByLibrary.simpleMessage("正在循环播放此播放列表"),
    "replay": MessageLookupByLibrary.simpleMessage("从头播放"),
    "restoreFailed": MessageLookupByLibrary.simpleMessage("恢复失败"),
    "restorePurchases": MessageLookupByLibrary.simpleMessage("恢复购买"),
    "right": MessageLookupByLibrary.simpleMessage("右"),
    "safariReopen": MessageLookupByLibrary.simpleMessage(
      "Zappit 无法连接到此页面。请退出 Safari，然后重新打开。",
    ),
    "save": MessageLookupByLibrary.simpleMessage("保存"),
    "savePercent": m31,
    "searchCategories": MessageLookupByLibrary.simpleMessage("搜索类别"),
    "seasonNumber": m32,
    "secondsShort": m33,
    "seekInterval": MessageLookupByLibrary.simpleMessage("快进/快退间隔"),
    "select": MessageLookupByLibrary.simpleMessage("选择"),
    "selectVideoInBrowser": MessageLookupByLibrary.simpleMessage("没有正在播放的内容"),
    "selectVideoInBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "在电脑上点击视频开始播放，遥控器就会显示在这里。",
    ),
    "send": MessageLookupByLibrary.simpleMessage("发送"),
    "settings": MessageLookupByLibrary.simpleMessage("设置"),
    "showChat": MessageLookupByLibrary.simpleMessage("显示聊天"),
    "shuffleOff": MessageLookupByLibrary.simpleMessage("随机播放已关闭"),
    "shuffleOffNotice": MessageLookupByLibrary.simpleMessage("随机播放已关闭"),
    "shuffleOn": MessageLookupByLibrary.simpleMessage("随机播放已开启"),
    "shufflingPlaylist": MessageLookupByLibrary.simpleMessage("正在随机播放此播放列表"),
    "siteSettings": m34,
    "siteWeb": MessageLookupByLibrary.simpleMessage("网页"),
    "skipAd": MessageLookupByLibrary.simpleMessage("跳过广告"),
    "skipIntro": MessageLookupByLibrary.simpleMessage("跳过片头"),
    "skipRecap": MessageLookupByLibrary.simpleMessage("跳过前情提要"),
    "smallerCaptions": MessageLookupByLibrary.simpleMessage("缩小字幕"),
    "soundBlockedMessage": MessageLookupByLibrary.simpleMessage("点按查看如何打开声音。"),
    "soundBlockedTitle": MessageLookupByLibrary.simpleMessage("为什么听不到声音？"),
    "soundHelpTitle": MessageLookupByLibrary.simpleMessage("声音"),
    "speedTrialOver": m35,
    "startFreeTrial": MessageLookupByLibrary.simpleMessage("开始免费试用"),
    "statusConnectedTo": m36,
    "statusNotConnectedTo": m37,
    "storeProblem": MessageLookupByLibrary.simpleMessage("购买时出现问题。请稍后再试。"),
    "storeUnavailable": MessageLookupByLibrary.simpleMessage("暂时无法购买。请稍后再试。"),
    "subscribe": MessageLookupByLibrary.simpleMessage("订阅"),
    "success": MessageLookupByLibrary.simpleMessage("成功"),
    "support": MessageLookupByLibrary.simpleMessage("支持"),
    "supportedSites": MessageLookupByLibrary.simpleMessage("支持的网站"),
    "supportedSitesIntro": MessageLookupByLibrary.simpleMessage(
      "这些网站有专门打造的遥控器。在其他网站上，Zappit 作为标准遥控器使用。",
    ),
    "switchBrowserConnect": MessageLookupByLibrary.simpleMessage("连接"),
    "switchBrowserMessage": MessageLookupByLibrary.simpleMessage(
      "连接新的浏览器后，将断开与当前浏览器的连接。",
    ),
    "tabMore": MessageLookupByLibrary.simpleMessage("更多"),
    "tabRemote": MessageLookupByLibrary.simpleMessage("遥控器"),
    "tabTabs": MessageLookupByLibrary.simpleMessage("标签页"),
    "tapToKeepPro": MessageLookupByLibrary.simpleMessage("点按以继续使用所有 Pro 功能。"),
    "tellAFriend": MessageLookupByLibrary.simpleMessage("推荐给朋友"),
    "termsOfService": MessageLookupByLibrary.simpleMessage("服务条款"),
    "theaterMode": MessageLookupByLibrary.simpleMessage("影院模式"),
    "trialReminderBody": m38,
    "trialReminderChannel": MessageLookupByLibrary.simpleMessage("免费试用提醒"),
    "trialReminderChannelDescription": MessageLookupByLibrary.simpleMessage(
      "免费试用结束前的提醒",
    ),
    "trialReminderMessage": MessageLookupByLibrary.simpleMessage(
      "要在免费试用结束前一天提醒你吗？这样就不会被意外扣费。",
    ),
    "trialReminderNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Zappit Pro 免费试用即将结束",
    ),
    "trialReminderTitle": MessageLookupByLibrary.simpleMessage("试用提醒"),
    "trialTerms": m39,
    "trialTermsDays": m40,
    "trialTermsMonths": m41,
    "trialTermsYears": m42,
    "tryAgain": MessageLookupByLibrary.simpleMessage("重试"),
    "turnOffAbFirst": MessageLookupByLibrary.simpleMessage("请先关闭区间循环"),
    "tutorial": MessageLookupByLibrary.simpleMessage("使用指南"),
    "unavailable": MessageLookupByLibrary.simpleMessage("不可用"),
    "undo": MessageLookupByLibrary.simpleMessage("撤销"),
    "unmute": MessageLookupByLibrary.simpleMessage("取消静音"),
    "untitled": MessageLookupByLibrary.simpleMessage("无标题"),
    "up": MessageLookupByLibrary.simpleMessage("上"),
    "upNext": MessageLookupByLibrary.simpleMessage("接下来播放"),
    "upNextCountdown": m43,
    "upgrade": MessageLookupByLibrary.simpleMessage("升级"),
    "videoQuality": MessageLookupByLibrary.simpleMessage("画质"),
    "view": MessageLookupByLibrary.simpleMessage("查看"),
    "voiceBoostDuringAd": MessageLookupByLibrary.simpleMessage(
      "广告期间无法使用 Voice Boost",
    ),
    "voiceBoostOff": MessageLookupByLibrary.simpleMessage("Voice Boost 已关闭"),
    "voiceBoostOn": MessageLookupByLibrary.simpleMessage("Voice Boost 已开启"),
    "voiceBoostTrialLeft": m44,
    "voiceBoostTrialOver": m45,
    "voiceBoostTurnedOn": MessageLookupByLibrary.simpleMessage(
      "Voice Boost 已开启：人声更清晰",
    ),
    "voiceBoostUnsupported": MessageLookupByLibrary.simpleMessage(
      "此视频不支持 Voice Boost",
    ),
    "volumeDown": MessageLookupByLibrary.simpleMessage("降低音量"),
    "volumeUp": MessageLookupByLibrary.simpleMessage("提高音量"),
    "waitingForBrowser": MessageLookupByLibrary.simpleMessage("正在等待浏览器…"),
    "watchAgain": MessageLookupByLibrary.simpleMessage("重新观看"),
    "watching": MessageLookupByLibrary.simpleMessage("正在观看"),
    "welcomeToPro": m46,
    "windowNumber": m47,
    "yearly": MessageLookupByLibrary.simpleMessage("年度订阅"),
    "yourBrowser": MessageLookupByLibrary.simpleMessage("你的浏览器"),
    "youreConnected": MessageLookupByLibrary.simpleMessage("已连接！"),
    "youreOffline": MessageLookupByLibrary.simpleMessage("你已离线"),
    "youtubeHome": MessageLookupByLibrary.simpleMessage("YouTube 首页"),
    "ytCourses": MessageLookupByLibrary.simpleMessage("课程"),
    "ytDownloads": MessageLookupByLibrary.simpleMessage("下载内容"),
    "ytExplore": MessageLookupByLibrary.simpleMessage("探索"),
    "ytGaming": MessageLookupByLibrary.simpleMessage("游戏"),
    "ytHistory": MessageLookupByLibrary.simpleMessage("历史记录"),
    "ytHype": MessageLookupByLibrary.simpleMessage("Hype"),
    "ytLikedVideos": MessageLookupByLibrary.simpleMessage("赞过的视频"),
    "ytLive": MessageLookupByLibrary.simpleMessage("直播"),
    "ytMemberships": MessageLookupByLibrary.simpleMessage("会员"),
    "ytMusic": MessageLookupByLibrary.simpleMessage("音乐"),
    "ytPlaylists": MessageLookupByLibrary.simpleMessage("播放列表"),
    "ytPodcasts": MessageLookupByLibrary.simpleMessage("播客"),
    "ytShorts": MessageLookupByLibrary.simpleMessage("Shorts"),
    "ytSubscriptions": MessageLookupByLibrary.simpleMessage("订阅内容"),
    "ytVideos": MessageLookupByLibrary.simpleMessage("视频"),
    "ytWatchLater": MessageLookupByLibrary.simpleMessage("稍后观看"),
    "ytYou": MessageLookupByLibrary.simpleMessage("我"),
  };
}
