import 'package:zappit/protocol/json_utils.dart';
import 'package:zappit/protocol/protocol.dart';

/// `target` event: the selected browser's current target tab.
final class TargetInfo {
  const TargetInfo({
    required this.instanceId,
    this.tabId,
    this.site = Site.none,
    this.page = PageKind.other,
    this.isShortForm = false,
    this.title,
    this.host,
    this.favIconUrl,
    this.hasMedia = false,
    this.capabilities = const {},
    this.hasLeftTab = false,
    this.hasRightTab = false,
    this.timestamp = 0,
  });

  final String instanceId;
  final int? tabId;
  final Site site;
  final PageKind page;
  final bool isShortForm;
  final String? title;

  /// Domain without `www.` (`tving.com`) and the tab's favicon: the header
  /// shows them for a [Site.generic] page. Missing from older extensions.
  final String? host;
  final String? favIconUrl;
  final bool hasMedia;
  final Set<Capability> capabilities;

  /// Another tab left / right of the target in its window (header arrows).
  final bool hasLeftTab;
  final bool hasRightTab;
  final int timestamp;

  bool has(Capability capability) => capabilities.contains(capability);

  TargetInfo withCapabilities(Set<Capability> capabilities) => TargetInfo(
    instanceId: instanceId,
    tabId: tabId,
    site: site,
    page: page,
    isShortForm: isShortForm,
    title: title,
    host: host,
    favIconUrl: favIconUrl,
    hasMedia: hasMedia,
    capabilities: capabilities,
    hasLeftTab: hasLeftTab,
    hasRightTab: hasRightTab,
    timestamp: timestamp,
  );

  /// YouTube or Netflix home where the d-pad replaces "nothing playing".
  bool get isSpatialHome => page == PageKind.home && has(Capability.spatialNav);

  factory TargetInfo.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    return TargetInfo(
      instanceId: asString(json['instanceId']) ?? '',
      tabId: asInt(json['tabId']),
      site: Site.fromName(asString(json['site'])),
      page: PageKind.fromName(asString(json['page'])),
      isShortForm: asBool(json['isShortForm']),
      title: asString(json['title']),
      host: asString(json['host']),
      favIconUrl: asString(json['favIconUrl']),
      hasMedia: asBool(json['hasMedia']),
      capabilities: asJsonList(json['capabilities'])
          .map((c) => Capability.fromWire(asString(c)))
          .whereType<Capability>()
          .toSet(),
      hasLeftTab: asBool(json['hasLeftTab']),
      hasRightTab: asBool(json['hasRightTab']),
      timestamp: asInt(json['timestamp']) ?? 0,
    );
  }
}

/// `ack` event: result of one command.
final class Ack {
  const Ack({
    required this.requestId,
    required this.ok,
    this.instanceId,
    this.error,
    this.message,
    this.data,
  });

  final String requestId;
  final String? instanceId;
  final bool ok;
  final String? error;
  final String? message;
  final Object? data;

  Map<String, dynamic> get dataMap => asJsonMap(data);

  factory Ack.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    return Ack(
      requestId: asString(json['requestId']) ?? '',
      instanceId: asString(json['instanceId']),
      ok: asBool(json['ok']),
      error: asString(json['error']),
      message: asString(json['message']),
      data: json['data'],
    );
  }

  factory Ack.local(String requestId, String error) =>
      Ack(requestId: requestId, ok: false, error: error);
}

/// A video card read from the page (end screen, home focus).
final class VideoCard {
  const VideoCard({this.title, this.channel, this.duration, this.thumbnail});

  final String? title;
  final String? channel;
  final String? duration;
  final String? thumbnail;

  static VideoCard? fromJson(Object? raw) {
    if (raw == null) return null;
    final json = asJsonMap(raw);
    return VideoCard(
      title: asString(json['title']),
      channel: asString(json['channel']),
      duration: asString(json['duration']),
      thumbnail: asString(json['thumbnail']),
    );
  }

  String get subtitle => [channel, duration].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
}

final class SubtitleTrack {
  const SubtitleTrack({required this.id, required this.label});

  final String id;
  final String label;
}

final class SubtitleState {
  const SubtitleState({
    this.available = false,
    this.enabled = false,
    this.currentTrackId,
    this.currentLanguage,
    this.tracks = const [],
    this.sizePercent = 100,
    this.position = CaptionPosition.bottom,
  });

  final bool available;
  final bool enabled;
  final String? currentTrackId;
  final String? currentLanguage;
  final List<SubtitleTrack> tracks;
  final int sizePercent;

  /// Where the captions sit in the player (older extensions: bottom).
  final CaptionPosition position;

  factory SubtitleState.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    return SubtitleState(
      available: asBool(json['available']),
      enabled: asBool(json['enabled']),
      currentTrackId: asString(json['currentTrackId']),
      currentLanguage: asString(json['currentLanguage']),
      tracks: asJsonList(json['tracks']).map((t) {
        final m = asJsonMap(t);
        return SubtitleTrack(id: asString(m['id']) ?? '', label: asString(m['label']) ?? '');
      }).where((t) => t.id.isNotEmpty).toList(),
      sizePercent: asInt(json['sizePercent']) ?? 100,
      position: CaptionPosition.fromWire(asString(json['position'])),
    );
  }
}

enum EndScreenMode {
  none,
  upNext('up_next'),
  pick;

  const EndScreenMode([this._wire]);

  final String? _wire;

  static EndScreenMode fromWire(String? value) =>
      EndScreenMode.values.firstWhere((m) => (m._wire ?? m.name) == value, orElse: () => none);
}

/// The YouTube video's channel (`state.channel`).
final class ChannelInfo {
  const ChannelInfo({required this.name, this.subscribers, this.avatar, this.handle, this.tabs});

  final String name;

  /// YouTube's own text ("131K subscribers"), in the page's language.
  final String? subscribers;
  final String? avatar;

  /// TikTok "@id": the second line when there is no subscriber count.
  final String? handle;

  /// The channel's pages; null until the extension has read them (offer all).
  final List<ChannelTab>? tabs;

  static ChannelInfo? fromJson(Object? raw) {
    final json = asJsonMap(raw);
    final name = asString(json['name']);
    if (name == null || name.isEmpty) return null;
    final tabs = json['tabs'];
    return ChannelInfo(
      name: name,
      subscribers: asString(json['subscribers']),
      avatar: asString(json['avatar']),
      handle: asString(json['handle']),
      tabs: tabs is List ? [for (final tab in ChannelTab.values) if (tabs.contains(tab.wire)) tab] : null,
    );
  }
}

/// `state` event: site UI state snapshot.
final class SiteState {
  const SiteState({
    this.instanceId = '',
    this.skipAd = false,
    this.skipIntro = false,
    this.skipRecap = false,
    this.nextEpisodeAvailable = false,
    this.nextEpisodeShowing = false,
    this.chatAvailable = false,
    this.chatVisible = false,
    this.theaterOn = false,
    this.voiceBoostAvailable = false,
    this.voiceBoostOn = false,
    this.voiceBoostTrialEndsAt,
    this.subtitle = const SubtitleState(),
    this.chapterCount = 0,
    this.isSeries = false,
    this.endScreenMode = EndScreenMode.none,
    this.endScreenCountdown,
    this.endScreenCard,
    this.focusCard,
    this.noCards = false,
    this.canGoBack = false,
    this.profilePicker = false,
    this.detailsOpen = false,
    this.channel,
    this.channels = const [],
    this.fullscreen = false,
    this.playlist = const PlaylistState(),
    this.needsReload = false,
    this.unreachable = false,
  });

  final String instanceId;
  final bool skipAd;
  final bool skipIntro;

  /// With [skipIntro]: it skips the recap ("Skip Recap"), not the intro.
  final bool skipRecap;
  final bool nextEpisodeAvailable;

  /// The site's own "Next episode" button is on screen (Netflix end credits).
  final bool nextEpisodeShowing;
  final bool chatAvailable;
  final bool chatVisible;
  final bool theaterOn;
  final bool voiceBoostAvailable;
  final bool voiceBoostOn;

  /// Free trial running until then (browser clock, epoch ms).
  final int? voiceBoostTrialEndsAt;
  final SubtitleState subtitle;
  final int chapterCount;
  final bool isSeries;
  final EndScreenMode endScreenMode;
  final int? endScreenCountdown;
  final VideoCard? endScreenCard;
  final VideoCard? focusCard;

  /// A browse page that has loaded with no videos (e.g. no downloads).
  final bool noCards;

  /// The tab can go back to an earlier page of the same site (`go_back`).
  final bool canGoBack;

  /// Netflix "Who's watching?": the d-pad picks a profile, not a title.
  final bool profilePicker;

  /// Netflix home: a title's details pop-up is open and the d-pad moves in it
  /// ([isSeries]: it lists episodes).
  final bool detailsOpen;

  /// The YouTube video's channel (watch page).
  final ChannelInfo? channel;

  /// A collaboration video's channels ("A and B"), 2 or more; empty for one
  /// channel. [channel] is then the first.
  final List<ChannelInfo> channels;

  /// The video is full screen (the page's own, or the browser window).
  final bool fullscreen;
  final PlaylistState playlist;

  /// The tab was open before the extension was updated: some controls work
  /// only after it is reloaded (`reload_tab`).
  final bool needsReload;

  /// With [needsReload]: reloading didn't help, Safari has to be quit and
  /// reopened.
  final bool unreachable;

  static const empty = SiteState();

  factory SiteState.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    final chat = asJsonMap(json['chat']);
    final voiceBoost = asJsonMap(json['voiceBoost']);
    final endScreen = asJsonMap(json['endScreen']);
    return SiteState(
      instanceId: asString(json['instanceId']) ?? '',
      skipAd: asBool(json['skipAd']),
      skipIntro: asBool(json['skipIntro']),
      skipRecap: asBool(json['skipRecap']),
      nextEpisodeAvailable: asBool(asJsonMap(json['nextEpisode'])['available']),
      nextEpisodeShowing: asBool(asJsonMap(json['nextEpisode'])['showing']),
      chatAvailable: asBool(chat['available']),
      chatVisible: asBool(chat['visible']),
      theaterOn: asBool(asJsonMap(json['theater'])['on']),
      voiceBoostAvailable: asBool(voiceBoost['available']),
      voiceBoostOn: asBool(voiceBoost['on']),
      voiceBoostTrialEndsAt: asInt(voiceBoost['trialEndsAt']),
      subtitle: SubtitleState.fromJson(json['subtitle']),
      chapterCount: asInt(asJsonMap(json['chapters'])['count']) ?? 0,
      isSeries: asBool(json['isSeries']),
      endScreenMode: EndScreenMode.fromWire(asString(endScreen['mode'])),
      endScreenCountdown: asInt(endScreen['countdownSec']),
      endScreenCard: VideoCard.fromJson(endScreen['card']),
      focusCard: VideoCard.fromJson(json['focusCard']),
      noCards: asBool(json['noCards']),
      canGoBack: asBool(json['canGoBack']),
      profilePicker: asBool(json['profilePicker']),
      detailsOpen: asBool(json['detailsOpen']),
      channel: ChannelInfo.fromJson(json['channel']),
      channels: [for (final c in asJsonList(json['channels'])) ?ChannelInfo.fromJson(c)],
      fullscreen: asBool(json['fullscreen']),
      playlist: PlaylistState.fromJson(json['playlist']),
      needsReload: asBool(json['needsReload']),
      unreachable: asBool(json['unreachable']),
    );
  }
}

/// The watch page's playlist (YouTube). Entries come with `get_playlist`.
final class PlaylistState {
  const PlaylistState({
    this.available = false,
    this.title,
    this.index = 0,
    this.count = 0,
    this.canShuffle = false,
    this.shuffle = false,
    this.canLoop = false,
    this.loop = false,
    this.infinite = false,
  });

  final bool available;
  final String? title;

  /// 0-based position of the playing entry.
  final int index;
  final int count;
  final bool canShuffle;
  final bool shuffle;
  final bool canLoop;

  /// The whole list repeats.
  final bool loop;

  /// A mix YouTube keeps extending: no shuffle or loop.
  final bool infinite;

  bool get hasNext => available && (index < count - 1 || loop || shuffle);

  factory PlaylistState.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    return PlaylistState(
      available: asBool(json['available']),
      title: asString(json['title']),
      index: asInt(json['index']) ?? 0,
      count: asInt(json['count']) ?? 0,
      canShuffle: asBool(json['canShuffle']),
      shuffle: asBool(json['shuffle']),
      canLoop: asBool(json['canLoop']),
      loop: asBool(json['loop']),
      infinite: asBool(json['infinite']),
    );
  }
}

/// One playlist entry (`get_playlist`).
final class PlaylistItem {
  const PlaylistItem({required this.index, this.videoId, required this.title, this.channel, this.duration, this.thumbnail});

  final int index;
  final String? videoId;
  final String title;
  final String? channel;
  final String? duration;
  final String? thumbnail;

  String get subtitle => [channel, duration].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
}

/// `get_playlist` ack data.
final class PlaylistItems {
  const PlaylistItems({required this.index, required this.items});

  final int index;
  final List<PlaylistItem> items;

  factory PlaylistItems.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    final rawItems = json['items'];
    final items = <PlaylistItem>[];
    if (rawItems is List) {
      for (final (i, e) in rawItems.indexed) {
        final item = asJsonMap(e);
        final title = asString(item['title']) ?? '';
        // Deleted or private entries come without a title: nothing to show.
        if (title.isEmpty) continue;
        items.add(PlaylistItem(
          index: asInt(item['index']) ?? i,
          videoId: asString(item['videoId']),
          title: title,
          channel: asString(item['channel']),
          duration: asString(item['duration']),
          thumbnail: asString(item['thumbnail']),
        ));
      }
    }
    return PlaylistItems(index: asInt(json['index']) ?? 0, items: items);
  }
}

/// What `playback/{uid}` describes.
enum MediaKind {
  video,

  /// TikTok photo post (image carousel): previous / next only.
  photo;

  static MediaKind fromName(String? value) => value == 'photo' ? photo : video;
}

/// Ably `playback` message (null data: the target has no media).
final class PlaybackSnapshot {
  const PlaybackSnapshot({
    this.source,
    this.site = Site.none,
    this.title,
    this.kind = MediaKind.video,
    this.currentTime = 0,
    this.duration,
    this.live = false,
    this.dvr = false,
    this.paused = true,
    this.playbackRate = 1,
    this.volume = 1,
    this.muted = false,
    this.isAd = false,
    this.loop = false,
    this.loopRepeatLeft,
    this.loopStart,
    this.loopEnd,
    this.loopLeft,
    this.speedTrialEndsAt,
    this.updatedAt = 0,
  });

  final String? source;
  final Site site;
  final String? title;
  final MediaKind kind;
  final double currentTime;

  /// Null while unknown (not loaded yet) and for live streams.
  final double? duration;

  /// The media has no end. Unknown duration alone is not live.
  final bool live;

  /// Live stream the viewer can rewind: ±N s seeking works (A-B still doesn't).
  final bool dvr;
  final bool paused;
  final double playbackRate;

  /// 0–1
  final double volume;
  final bool muted;
  final bool isAd;
  final bool loop;
  final int? loopRepeatLeft;
  final double? loopStart;
  final double? loopEnd;
  final int? loopLeft;
  final int? speedTrialEndsAt;
  final int updatedAt;

  bool get isLive => live;
  bool get isPhoto => kind == MediaKind.photo;
  bool get hasDuration => duration != null;
  bool get abActive => loopStart != null || loopEnd != null;

  factory PlaybackSnapshot.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    final duration = asDouble(json['duration']);
    return PlaybackSnapshot(
      source: asString(json['source']),
      site: Site.fromName(asString(json['site'])),
      title: asString(json['title']),
      kind: MediaKind.fromName(asString(json['kind'])),
      currentTime: asDouble(json['currentTime']) ?? 0,
      duration: (duration == null || duration.isInfinite || duration.isNaN) ? null : duration,
      // Extensions before `live` sent only a null duration for live streams.
      live: json['live'] == null ? duration == null : asBool(json['live']),
      dvr: asBool(json['dvr']),
      paused: asBool(json['paused'], fallback: true),
      playbackRate: asDouble(json['playbackRate']) ?? 1,
      volume: (asDouble(json['volume']) ?? 1).clamp(0, 1).toDouble(),
      muted: asBool(json['muted']),
      isAd: asBool(json['isAd']),
      loop: asBool(json['loop']),
      loopRepeatLeft: asInt(json['loopRepeatLeft']),
      loopStart: asDouble(json['loopStart']),
      loopEnd: asDouble(json['loopEnd']),
      loopLeft: asInt(json['loopLeft']),
      speedTrialEndsAt: asInt(json['speedTrialEndsAt']),
      updatedAt: asInt(json['updatedAt']) ?? 0,
    );
  }
}

/// A browser instance in Ably presence.
final class BrowserInstance {
  const BrowserInstance({
    required this.instanceId,
    this.browserName = 'Browser',
    this.os = '',
    this.deviceName,
    this.targetTitle,
  });

  final String instanceId;
  final String browserName;
  final String os;
  final String? deviceName;
  final String? targetTitle;

  /// `Chrome · Mac`
  String get label => [browserName, os].where((s) => s.isNotEmpty).join(' · ');

  /// The name the user gave it in the extension, else [label].
  String get displayName {
    final name = deviceName?.trim();
    return name == null || name.isEmpty ? label : name;
  }

  static BrowserInstance? fromPresence(Object? raw) {
    final json = asJsonMap(raw);
    if (asString(json['device']) != Protocol.deviceBrowser) return null;
    final id = asString(json['instanceId']);
    if (id == null || id.isEmpty) return null;
    return BrowserInstance(
      instanceId: id,
      browserName: asString(json['browserName']) ?? 'Browser',
      os: asString(json['os']) ?? '',
      deviceName: asString(json['deviceName']),
      targetTitle: asString(json['targetTitle']),
    );
  }
}

/// One tab in `users/{uid}/browserTabs/{instanceId}`.
final class BrowserTab {
  const BrowserTab({
    required this.tabId,
    required this.windowId,
    required this.title,
    this.favIconUrl,
    this.active = false,
    this.site = Site.generic,
    this.host,
  });

  final int tabId;
  final int windowId;
  final String title;
  final String? favIconUrl;
  final bool active;
  final Site site;
  final String? host;

  static List<BrowserTab> listFromJson(Object? raw) {
    final json = asJsonMap(raw);
    return asJsonList(json['tabs']).map((t) {
      final m = asJsonMap(t);
      return BrowserTab(
        tabId: asInt(m['tabId']) ?? -1,
        windowId: asInt(m['windowId']) ?? -1,
        title: asString(m['title']) ?? '',
        favIconUrl: asString(m['favIconUrl']),
        active: asBool(m['active']),
        site: Site.fromName(asString(m['site'])),
        host: asString(m['host']),
      );
    }).where((t) => t.tabId >= 0).toList();
  }
}
