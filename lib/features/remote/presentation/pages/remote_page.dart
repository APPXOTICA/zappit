import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/features/connection/presentation/connection_status_line.dart';
import 'package:zappit/features/remote/controllers/chapters_controller.dart';
import 'package:zappit/features/remote/controllers/playback_controller.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/features/remote/controllers/remote_mode.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/features/remote/presentation/sheets/categories_sheet.dart';
import 'package:zappit/features/remote/presentation/sheets/chapters_sheet.dart';
import 'package:zappit/features/remote/presentation/sheets/episodes_sheet.dart';
import 'package:zappit/features/remote/presentation/widgets/blocks/chapter_block.dart';
import 'package:zappit/features/remote/presentation/widgets/blocks/playback_block.dart';
import 'package:zappit/features/remote/presentation/widgets/blocks/playlist_block.dart';
import 'package:zappit/features/remote/presentation/widgets/blocks/site_blocks.dart';
import 'package:zappit/features/remote/presentation/widgets/blocks/speed_block.dart';
import 'package:zappit/features/remote/presentation/widgets/blocks/volume_block.dart';
import 'package:zappit/features/remote/presentation/widgets/glass_overlays.dart';
import 'package:zappit/features/remote/presentation/widgets/mode_views.dart';
import 'package:zappit/features/remote/presentation/widgets/remote_header.dart';
import 'package:zappit/features/remote/presentation/widgets/channel_button.dart';
import 'package:zappit/features/remote/presentation/widgets/title_marquee.dart';
import 'package:zappit/features/remote/presentation/widgets/youtube_menu.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/shared/widgets/match_height_row.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// Remote tab. Universal blocks are fixed; the site zone changes with the
/// target's capabilities. Fixed header, bottom-anchored scroll stack.
class RemotePage extends ConsumerWidget {
  const RemotePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final tablet = context.isTablet;
    final side = tablet ? AppTokens.space8 : AppTokens.space4;
    final nothing = ref.watch(remoteModeProvider.select((m) => m == RemoteMode.nothing));
    final bottomGap = tablet ? AppTokens.tabBarGapTablet : AppTokens.space2;

    if (context.isFold) return const _FoldRemotePage();

    return Scaffold(
      backgroundColor: t.bgBase,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: tablet ? AppTokens.contentMaxWidth + side * 2 : double.infinity),
                child: Column(
                  children: [
                    Padding(padding: EdgeInsets.fromLTRB(side, AppTokens.space2, side, 0), child: const RemoteHeader()),
                    const _ReloadBanner(),
                    // The YouTube menu stays fixed under the header (d-pad and
                    // playing screens) so browsing can start over at any time;
                    // the blocks below move without moving it.
                    const _YouTubeMenu(),
                    Expanded(
                      child: _TopFade(
                        child: LayoutBuilder(
                          builder: (context, constraints) => nothing
                              // Fills the height (sites along the bottom); scrolls
                              // only when the phone is too short for it.
                              ? SingleChildScrollView(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                                    child: const IntrinsicHeight(child: NothingPlayingView()),
                                  ),
                                )
                              : SingleChildScrollView(
                                  reverse: true,
                                  // Tablets: more room above the tab bar.
                                  padding: EdgeInsets.fromLTRB(side, AppTokens.space2, side, bottomGap),
                                  child: ConstrainedBox(
                                    // The scroll padding is not part of the minimum: subtract it.
                                    constraints: BoxConstraints(minHeight: constraints.maxHeight - AppTokens.space2 - bottomGap),
                                    child: const _RemoteStack(),
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Positioned.fill(child: GlassOverlay()),
          // The status line stays outside the glass: same place as the
          // header's (top row, 4 px, line), drawn above the cover.
          if (ref.watch(remoteModeProvider) != RemoteMode.disconnected && glassShown(ref.watch(remoteModeProvider), ref.watch(endScreenModeProvider)))
            SafeArea(
              bottom: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: tablet ? AppTokens.contentMaxWidth + side * 2 : double.infinity),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(side, AppTokens.space2, side, 0),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: AppTokens.targetMin + 4),
                        ConnectionStatusLine(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Fades the top edge of the scroll area into the background while content is
/// hidden above it, so blocks read as sliding under the fixed header.
class _TopFade extends StatefulWidget {
  const _TopFade({required this.child});

  final Widget child;

  @override
  State<_TopFade> createState() => _TopFadeState();
}

class _TopFadeState extends State<_TopFade> {
  static const _height = 28.0;
  final _hiddenAbove = ValueNotifier(false);

  bool _onMetrics(ScrollMetrics m) {
    if (m.axis != Axis.vertical) return false;
    final above = m.axisDirection == AxisDirection.up ? m.extentAfter : m.extentBefore;
    _hiddenAbove.value = above > 0.5;
    return false;
  }

  @override
  void dispose() {
    _hiddenAbove.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = context.tokens.bgBase;
    return Stack(
      children: [
        NotificationListener<ScrollMetricsNotification>(
          onNotification: (n) => n.depth == 0 && _onMetrics(n.metrics),
          child: NotificationListener<ScrollUpdateNotification>(onNotification: (n) => n.depth == 0 && _onMetrics(n.metrics), child: widget.child),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: _height,
          child: IgnorePointer(
            child: ValueListenableBuilder<bool>(
              valueListenable: _hiddenAbove,
              builder: (context, shown, child) => AnimatedOpacity(opacity: shown ? 1 : 0, duration: const Duration(milliseconds: 150), child: child),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [bg, bg.withValues(alpha: 0)]),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The tab was open before the extension was updated (`needsReload`) and the
/// extension's own reload didn't fix it: some controls only work after a
/// reload. Stays until the tab is reloaded. Safari can stay out of reach after
/// the reload (`unreachable`): then it says to reopen Safari, with no button.
class _ReloadBanner extends ConsumerWidget {
  const _ReloadBanner({this.fold = false});

  /// In a fold pane: the pane gives the side space.
  final bool fold;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(remoteModeProvider);
    final needsReload = ref.watch(siteStateControllerProvider.select((s) => s.needsReload));
    final unreachable = ref.watch(siteStateControllerProvider.select((s) => s.unreachable));
    final shown = mode == RemoteMode.home || mode == RemoteMode.playing || mode == RemoteMode.nothing;
    if (!needsReload || !shown) return const SizedBox.shrink();
    final t = context.tokens;
    final side = fold
        ? 0.0
        : context.isTablet
        ? AppTokens.space8
        : AppTokens.space4;
    return Padding(
      padding: EdgeInsets.fromLTRB(side, AppTokens.space3, side, 0),
      child: ZpCluster(
        padding: unreachable
            ? const EdgeInsets.symmetric(horizontal: AppTokens.space4, vertical: AppTokens.space3)
            : const EdgeInsets.fromLTRB(AppTokens.space4, AppTokens.space2, AppTokens.space2, AppTokens.space2),
        child: Row(
          children: [
            Expanded(
              child: Text(
                unreachable ? S.of(context).safariReopen : S.of(context).extensionUpdatedReload,
                style: AppText.body.copyWith(color: t.ink),
              ),
            ),
            if (!unreachable) ...[
              const SizedBox(width: AppTokens.space3),
              ZpButton(
                label: S.of(context).reload,
                icon: const Icon(Icons.refresh_rounded),
                style: ZpButtonStyle.accent,
                height: AppTokens.targetMin,
                expand: false,
                onPressed: ref.read(remoteControllerProvider).reloadTab,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _YouTubeMenu extends ConsumerWidget {
  const _YouTubeMenu({this.fold = false});

  /// In the fold layout's right pane: the pane gives the side space.
  final bool fold;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(remoteModeProvider);
    final hasMenu = ref.watch(targetProvider.select(hasTopMenu));
    if (!hasMenu || (mode != RemoteMode.home && mode != RemoteMode.playing)) return const SizedBox.shrink();
    final side = fold
        ? 0.0
        : context.isTablet
        ? AppTokens.space8
        : AppTokens.space4;
    return Padding(padding: EdgeInsets.fromLTRB(side, AppTokens.space2, side, 0), child: const YouTubeMenuBar());
  }
}

class _RemoteStack extends ConsumerWidget {
  const _RemoteStack({this.fold = false});

  /// Fold layout's right pane: the title and the lists are in the left pane.
  final bool fold;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(remoteModeProvider);
    final title = ref.watch(targetProvider.select((t) => t?.title));
    final playbackTitle = ref.watch(playbackControllerProvider.select((v) => v.snapshot?.title));

    final content = switch (mode) {
      RemoteMode.playing => _PlayingBlocks(fold: fold),
      RemoteMode.home => const HomePadControls(),
      // Laid out by RemotePage: it fills the height.
      RemoteMode.nothing => const SizedBox.shrink(),
      RemoteMode.waiting => const _Waiting(),
      // Behind the glass: keep the shape of the remote.
      RemoteMode.disconnected => const _PlaceholderBlocks(),
    };

    // Home: the card centered in the space above the d-pad, which stays at the
    // bottom. The height is bounded by the scroll view's minimum, so Expanded
    // needs IntrinsicHeight here.
    if (mode == RemoteMode.home) {
      // Small phones: the card gets what is left above the d-pad (the stack's
      // minimum height is the visible area), so the thumbnail is never cut.
      // Fold, Netflix home: Home at the top of the right pane.
      final target = ref.watch(targetProvider);
      final homeButton = fold && (target?.has(Capability.home) ?? false) && !hasTopMenu(target);
      return LayoutBuilder(
        builder: (context, constraints) {
          final available = constraints.minHeight - HomePadControls.heightOf(context, ref) - AppTokens.space6 - (homeButton ? AppTokens.targetMin + AppTokens.space3 : 0);
          return IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (homeButton) const SiteButtons(homeOnly: true),
                Expanded(
                  child: Center(child: HomePadCard(availableHeight: available)),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: AppTokens.space6),
                  child: content,
                ),
              ],
            ),
          );
        },
      );
    }

    // Fold: Netflix's Home · Back at the top of the right pane, the controls
    // at the bottom (the channel is at the top of the left pane).
    if (fold && mode == RemoteMode.playing) {
      final target = ref.watch(targetProvider);
      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if ((target?.has(Capability.home) ?? false) && !hasTopMenu(target)) const SiteButtons() else const SizedBox.shrink(),
          Padding(
            padding: const EdgeInsets.only(top: AppTokens.space3),
            child: content,
          ),
        ],
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (mode == RemoteMode.playing) const ChannelButton(),
        TitleMarquee(title: mode == RemoteMode.playing ? (playbackTitle ?? title) : null),
        Padding(
          padding: const EdgeInsets.only(top: AppTokens.space2),
          child: content,
        ),
      ],
    );
  }
}

class _PlayingBlocks extends ConsumerWidget {
  const _PlayingBlocks({this.fold = false});

  /// Fold layout: chapters and episodes are lists in the left pane, the
  /// site buttons at the top of the right pane.
  final bool fold;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final target = ref.watch(targetProvider);
    final chapterCount = ref.watch(chaptersProvider.select((c) => c.value?.length ?? 0));
    final isSeries = ref.watch(siteStateControllerProvider.select((s) => s.isSeries));
    final hasPlaylist = ref.watch(siteStateControllerProvider.select((s) => s.playlist.available));
    final gap = context.isTablet ? 16.0 : 10.0;

    final shortForm = target?.isShortForm ?? false;
    final blocks = <Widget>[
      // YouTube, Shorts, TikTok and Reels have the menu bar under the header instead.
      if (!fold && (target?.has(Capability.home) ?? false) && !hasTopMenu(target)) const SiteButtons(),
      if ((target?.has(Capability.playlist) ?? false) && hasPlaylist) const PlaylistBlock(),
      if (!fold && (target?.has(Capability.chapters) ?? false) && chapterCount >= 2) const ChapterBlock(),
      if (!fold && (target?.has(Capability.episodes) ?? false) && isSeries) const EpisodeButtons(),
      if (target?.has(Capability.captions) ?? false) const CaptionsBlock(),
      const SpeedBlock(),
      const VolumeBlock(),
      // The up / down rail is Pro (`prev_next`); free short-form gets the plain player.
      if (shortForm && (target?.has(Capability.prevNext) ?? false))
        const MatchHeightRow(main: PlaybackBlock(), side: ShortFormRail())
      else
        const PlaybackBlock(),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < blocks.length; i++) ...[if (i > 0) SizedBox(height: gap), blocks[i]],
        const ActionButton(),
      ],
    );
  }
}

class _Waiting extends StatelessWidget {
  const _Waiting();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 120),
      child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: context.tokens.inkMuted)),
    );
  }
}

/// Empty block shapes shown under the glass.
class _PlaceholderBlocks extends StatelessWidget {
  const _PlaceholderBlocks();

  @override
  Widget build(BuildContext context) {
    Widget block(double height) => ZpCluster(child: SizedBox(height: height - 32));
    return Column(children: [block(80), const SizedBox(height: 14), block(72), const SizedBox(height: 14), block(260)]);
  }
}

/// Fold layout (foldable inner screen, tablet landscape; `zappit-fold.css`):
/// left pane = remote settings, the title and the chapter / episode list;
/// right pane = the top bar's site and status, the site menu and the
/// controls at the bottom (thumb side). The glass covers keep to the right
/// pane except Not connected, which is centred on the screen.
class _FoldRemotePage extends ConsumerWidget {
  const _FoldRemotePage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final mode = ref.watch(remoteModeProvider);
    final nothing = mode == RemoteMode.nothing;
    final glass = mode != RemoteMode.disconnected && glassShown(mode, ref.watch(endScreenModeProvider));

    return Scaffold(
      backgroundColor: t.bgBase,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          SafeArea(
            left: false,
            right: false,
            child: FoldSplit(
              top: AppTokens.space2,
              bottom: AppTokens.space3,
              left: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(
                    height: AppTokens.targetMin,
                    child: Align(alignment: Alignment.centerLeft, child: RemoteSettingsButton()),
                  ),
                  const _ReloadBanner(fold: true),
                  // The pane's content starts a little under the settings
                  // button, level with the site menu on the right.
                  const SizedBox(height: AppTokens.space6),
                  if (mode == RemoteMode.playing) const Expanded(child: _FoldNowPlaying()),
                  // Netflix home: the categories open in the pane (no sheet).
                  if (mode == RemoteMode.home && categoriesShown(ref))
                    const Expanded(
                      child: CategoriesView(inSheet: false),
                    ),
                  // Nothing playing: the favorites as a list.
                  if (nothing) const Expanded(child: FavoriteSitesList()),
                ],
              ),
              right: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const RemoteHeader(showSettings: false),
                  const _YouTubeMenu(fold: true),
                  Expanded(
                    child: _TopFade(
                      child: LayoutBuilder(
                        builder: (context, constraints) => nothing
                            ? SingleChildScrollView(
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                                  child: const IntrinsicHeight(child: NothingPlayingView()),
                                ),
                              )
                            : SingleChildScrollView(
                                reverse: true,
                                padding: const EdgeInsets.only(top: AppTokens.space2),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(minHeight: constraints.maxHeight - AppTokens.space2),
                                  child: const _RemoteStack(fold: true),
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Positioned.fill(child: GlassOverlay()),
          // As on the phone: the status line stays sharp over the glass, at
          // the header's place.
          if (glass)
            const SafeArea(
              left: false,
              right: false,
              child: FoldSplit(
                top: AppTokens.space2,
                left: SizedBox.shrink(),
                right: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: AppTokens.targetMin + 4),
                    ConnectionStatusLine(),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Fold layout, left pane while playing: the channel at the top, the title,
/// and under it the chapters (2+) or the series' episodes filling the pane.
/// Without a list the title sits in the middle of the space under the channel.
class _FoldNowPlaying extends ConsumerWidget {
  const _FoldNowPlaying();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final target = ref.watch(targetProvider);
    final title = ref.watch(playbackControllerProvider.select((v) => v.snapshot?.title)) ?? target?.title;
    final chapterCount = ref.watch(chaptersProvider.select((c) => c.value?.length ?? 0));
    final isSeries = ref.watch(siteStateControllerProvider.select((s) => s.isSeries));
    final chapters = (target?.has(Capability.chapters) ?? false) && chapterCount >= 2;
    final episodes = (target?.has(Capability.episodes) ?? false) && isSeries;

    final text = title?.trim() ?? '';
    final titleView = text.isEmpty
        ? const SizedBox.shrink()
        : Text(
            text,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: AppText.heading.copyWith(
              // Netflix titles are longer (show · episode).
              fontSize: target?.site == Site.netflix ? 17 : 20,
              height: 1.3,
              fontWeight: FontWeight.w600,
              color: t.ink,
            ),
          );

    if (!chapters && !episodes) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ChannelButton(),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppTokens.space2),
                child: titleView,
              ),
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ChannelButton(),
        Padding(padding: const EdgeInsets.fromLTRB(AppTokens.space2, AppTokens.space2, AppTokens.space2, AppTokens.space4), child: titleView),
        Expanded(child: chapters ? const ChapterListView(inline: true, fill: true) : const EpisodeListView(inline: true, fill: true)),
      ],
    );
  }
}
