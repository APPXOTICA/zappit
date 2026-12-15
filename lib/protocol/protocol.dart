/// App ↔ extension protocol constants.
///
/// The reference is `zappit_assets/protocol/README.md`.
abstract final class Protocol {
  static const schemaVersion = '1.0';

  // Ably event names
  static const command = 'command';
  static const ack = 'ack';
  static const target = 'target';
  static const state = 'state';
  /// Media timeline from the selected browser (null data: no media).
  static const playback = 'playback';

  // Presence
  // Ably clientId is the account's uid on every device (MAU pricing): tell
  // devices apart by these presence `device` values and `instanceId`.
  static const deviceApp = 'flutter';
  static const deviceBrowser = 'browser';
}

/// Where the site's captions sit in the player (YouTube, Netflix).
enum CaptionPosition {
  top('top'),
  middle('middle'),
  bottom('bottom');

  const CaptionPosition(this.wire);
  final String wire;

  static CaptionPosition fromWire(String? value) => values.firstWhere((p) => p.wire == value, orElse: () => bottom);

  /// Top → middle → bottom → top.
  CaptionPosition get next => values[(index + 1) % values.length];

  String get asset => 'assets/images/caption-position-$wire.svg';
}

/// Site kinds reported by the extension.
enum Site {
  youtube,
  shorts,
  netflix,
  tiktok,
  reels,
  generic,
  none;

  static Site fromName(String? name) =>
      Site.values.firstWhere((s) => s.name == name, orElse: () => Site.none);

  /// Sites with a dedicated remote in this app version: Supported sites, and
  /// the presence data `sites` (the extension handles any other as generic).
  /// A new site: ask whether it is a default favorite (CLAUDE.md).
  static const supported = [youtube, shorts, netflix, tiktok, reels];

  bool get isShortForm => this == shorts || this == tiktok || this == reels;

  /// Sites whose non-video pages are browsed with the d-pad (Pro): YouTube
  /// home and channels, Netflix browse, a TikTok profile, an Instagram
  /// account's reels. Free users get "Select a video in your browser" there.
  bool get hasBrowsePages => this == youtube || this == netflix || this == tiktok || this == reels;

  /// TikTok and Reels: the creator button goes straight to their page, and
  /// the top bar has only Home and Back.
  bool get isSocialShortForm => this == tiktok || this == reels;

  String get displayName => switch (this) {
        youtube => 'YouTube',
        shorts => 'Shorts',
        netflix => 'Netflix',
        tiktok => 'TikTok',
        reels => 'Reels',
        generic => 'Web',
        none => 'Zappit',
      };

  /// Brand image in `assets/images/`, null for generic sites.
  String? get brandAsset => switch (this) {
        youtube => 'assets/images/youtube.png',
        shorts => 'assets/images/shorts_red.png',
        netflix => 'assets/images/netflix.png',
        tiktok => 'assets/images/tiktok.png',
        reels => 'assets/images/reels.png',
        generic || none => null,
      };
}

enum PageKind {
  watch,
  home,
  other;

  static PageKind fromName(String? name) =>
      PageKind.values.firstWhere((p) => p.name == name, orElse: () => PageKind.other);
}

/// Controls a site can have. A capability says the control exists for the
/// site; `SiteState` says whether it is available right now.
enum Capability {
  play,
  seek,
  speed,
  volume,
  replay,
  loop,
  abLoop('ab_loop'),
  fullscreen,
  theater,
  voiceBoost('voice_boost'),
  chat,
  captions,
  chapters,
  episodes,
  nextEpisode('next_episode'),
  skipAd('skip_ad'),
  skipIntro('skip_intro'),
  endScreen('end_screen'),
  prevNext('prev_next'),
  home,
  openInApp('open_in_app'),
  quality,
  spatialNav('spatial_nav'),
  browseMenu('browse_menu'),
  playlist,
  /// Netflix genre list (`go_genre`).
  categories,

  /// YouTube channel button: the video's channel pages (`go_channel`).
  channel,

  /// Frame-by-frame dial (`frame_step`).
  frameStep('frame_step');

  const Capability([this._wireName]);

  final String? _wireName;

  String get wireName => _wireName ?? name;

  static Capability? fromWire(String? value) {
    for (final c in Capability.values) {
      if (c.wireName == value) return c;
    }
    return null;
  }
}

/// Ack error codes.
abstract final class AckError {
  static const notFound = 'not_found';
  static const notSupported = 'not_supported';
  static const noMedia = 'no_media';
  static const isAd = 'is_ad';
  static const startAfterEnd = 'start_after_end';
  static const endBeforeStart = 'end_before_start';
  static const notChanged = 'not_changed';
  static const tabNotFound = 'tab_not_found';
  static const invalidUrl = 'invalid_url';
  static const soundBlocked = 'sound_blocked';
  static const failed = 'failed';
  // App-side only
  static const timeout = 'timeout';
  static const noBrowser = 'no_browser';
}

/// Tabs of a YouTube channel page (`go_channel`).
enum ChannelTab {
  home,
  videos,
  shorts,
  live,
  playlists;

  String get wire => name;
}

/// YouTube side menu pages (`go_page`), flattened into the app's menu bar
/// and the You / Explore sheets.
enum YtPage {
  home,
  shorts,
  subscriptions,
  history,
  playlists,
  watchLater('watch_later'),
  liked,
  downloads,
  music,
  hype,
  live,
  gaming,
  courses,
  podcasts,
  memberships;

  const YtPage([this._wire]);

  final String? _wire;

  String get wire => _wire ?? name;
}
