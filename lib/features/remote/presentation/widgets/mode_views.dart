import 'package:extended_image/extended_image.dart';
import 'package:go_router/go_router.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/routes/app_routes.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/features/remote/presentation/sheets/categories_sheet.dart';
import 'package:zappit/features/remote/presentation/sheets/episodes_sheet.dart';
import 'package:zappit/features/remote/presentation/widgets/dpad_panel.dart';
import 'package:zappit/features/remote/presentation/widgets/youtube_menu.dart';
import 'package:zappit/features/remote/presentation/widgets/link_panel.dart';
import 'package:zappit/features/sites/supported_sites.dart';
import 'package:zappit/protocol/messages.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/protocol/remote_command.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/shared/l10n/site_label.dart';

/// Card thumbnail, title and channel · duration (home focus, end screen).
///
/// Without a card yet (still loading), the thumbnail shimmers. [reserveSpace]
/// gives the shimmering lines (two title lines, one subtitle line) their
/// space in that state only. With a card the texts take their own height, so
/// the subtitle follows the title right away, as on "Choose next video".
class VideoCardView extends StatelessWidget {
  const VideoCardView({super.key, required this.card, this.titleStyle, this.maxThumbnailHeight = double.infinity, this.reserveSpace = false, this.flexible = false, this.compact = false, this.titleMaxLines});

  final VideoCard? card;
  final TextStyle? titleStyle;
  final double maxThumbnailHeight;
  final bool reserveSpace;

  /// The thumbnail shrinks when the parent's height is short (the parent gives
  /// a bounded height), so the title and the controls below never get pushed out.
  final bool flexible;

  /// Small phones: smaller texts and gaps, a one-line title. The caller also
  /// lowers [maxThumbnailHeight], so the thumbnail narrows and gets side margins.
  final bool compact;

  /// Title lines (default: 1 when [compact], else 2).
  final int? titleMaxLines;

  /// Largest thumbnail height, the same on every screen that shows a card
  /// (YouTube / Netflix home, Up next, Choose next video). Phones: about the
  /// full width; tablets: 600 wide (adjust here).
  static double maxThumbnailHeightOf(BuildContext context) => context.isTablet ? 470 * 9 / 16 : 240;

  /// Whether a card in [height] needs the compact texts (its full size is the
  /// largest thumbnail plus the texts).
  static bool needsCompact(BuildContext context, double height) => context.isPhone && height < maxThumbnailHeightOf(context) + textBlockHeight(context, compact: false);

  // Compact sizes (adjust here).
  static const double compactTitleSize = 16;
  static const double compactSubtitleSize = 13;
  static const double compactTitleGap = AppTokens.space2;
  static const double compactSubtitleGap = 4;

  static TextStyle titleStyleFor(BuildContext context, {required bool compact}) {
    final base = AppText.heading.copyWith(color: context.tokens.ink);
    return compact ? base.copyWith(fontSize: compactTitleSize, height: 22 / compactTitleSize) : base;
  }

  static TextStyle subtitleStyleFor(BuildContext context, {required bool compact}) =>
      AppText.body.copyWith(fontSize: compact ? compactSubtitleSize : 16, color: context.tokens.inkMuted);

  /// Height of the title, subtitle and the gaps above them (with [reserveSpace]).
  static double textBlockHeight(BuildContext context, {required bool compact}) {
    double lines(TextStyle style, int count) => MediaQuery.textScalerOf(context).scale(style.fontSize ?? 14) * (style.height ?? 1.2) * count;
    return (compact ? compactTitleGap : AppTokens.space4) +
        lines(titleStyleFor(context, compact: compact), compact ? 1 : 2) +
        (compact ? compactSubtitleGap : AppTokens.space2) +
        lines(subtitleStyleFor(context, compact: compact), 1);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final card = this.card;
    final thumbnail = card?.thumbnail;
    final title = titleStyle ?? titleStyleFor(context, compact: compact);
    final subtitle = subtitleStyleFor(context, compact: compact);
    final titleLines = titleMaxLines ?? (compact ? 1 : 2);
    double lines(TextStyle style, int count) => MediaQuery.textScalerOf(context).scale(style.fontSize ?? 14) * (style.height ?? 1.2) * count;

    final Widget? image = thumbnail != null && thumbnail.startsWith('http')
        ? ExtendedImage.network(
            thumbnail,
            fit: BoxFit.cover,
            loadStateChanged: (state) => switch (state.extendedImageLoadState) {
              LoadState.loading => const ZpShimmer(radius: 0),
              LoadState.failed => Center(child: Icon(Icons.image_not_supported_outlined, color: t.inkMuted)),
              LoadState.completed => null,
            },
          )
        : (card == null ? const ZpShimmer(radius: 0) : null);

    // heightFactor: the box is as tall as the thumbnail, so the title follows it
    // right away (not at the bottom of the space the card is given).
    final thumbnailBox = Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxThumbnailHeight),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: t.surface300,
              // Square corners, like the thumbnails on the site.
              border: Border.all(color: t.hairlineStrong),
            ),
            child: image,
          ),
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (flexible) Flexible(child: thumbnailBox) else thumbnailBox,
        SizedBox(height: compact ? compactTitleGap : AppTokens.space4),
        SizedBox(
          height: reserveSpace && card == null ? lines(title, titleLines) : null,
          child: card == null && reserveSpace
              ? Align(
                  alignment: Alignment.topCenter,
                  child: FractionallySizedBox(widthFactor: 0.75, child: ZpShimmer(height: lines(title, 1) * 0.7)),
                )
              : Text(card?.title ?? '', maxLines: titleLines, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: title),
        ),
        if ((reserveSpace && card == null) || (card != null && card.subtitle.isNotEmpty)) ...[
          SizedBox(height: compact ? compactSubtitleGap : AppTokens.space2),
          SizedBox(
            height: reserveSpace && card == null ? lines(subtitle, 1) : null,
            child: card == null && reserveSpace
                ? Align(
                    alignment: Alignment.center,
                    child: FractionallySizedBox(widthFactor: 0.4, child: ZpShimmer(height: lines(subtitle, 1) * 0.7)),
                  )
                : Text(card?.subtitle ?? '', maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: subtitle),
          ),
        ],
      ],
    );
  }
}

/// YouTube / Netflix home, top: the focused card. [HomePadControls] sits
/// at the bottom, at the same distance from the tab bar as the other remotes.
class HomePadCard extends ConsumerWidget {
  const HomePadCard({super.key, this.availableHeight});

  /// Height left for the card above the d-pad (null: unknown, full card).
  /// Not a LayoutBuilder: this sits under an IntrinsicHeight.
  final double? availableHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final card = ref.watch(siteStateControllerProvider.select((s) => s.focusCard));
    final noCards = ref.watch(siteStateControllerProvider.select((s) => s.noCards));
    final muted = AppText.body.copyWith(color: context.tokens.inkMuted);

    // Same height with or without a card: the d-pad never jumps. No card
    // yet: the page is still loading, so the card shimmers.
    // Small phones: the space above the d-pad is shorter than the full card,
    // so use the compact card and let the thumbnail take what is left.
    final fullThumbnailHeight = VideoCardView.maxThumbnailHeightOf(context);
    final available = availableHeight;
    final fullHeight = fullThumbnailHeight + VideoCardView.textBlockHeight(context, compact: false);
    final short = available != null && available < fullHeight;
    // The smaller texts are for phones only: on a tablet the title keeps its
    // size (the same on Netflix, which has the Categories button, and YouTube)
    // and only the thumbnail gives way.
    final compact = short && context.isPhone;
    final thumbnailHeight = short
        ? (available - VideoCardView.textBlockHeight(context, compact: compact)).clamp(minCompactThumbnailHeight, fullThumbnailHeight)
        : fullThumbnailHeight;
    final cardView = VideoCardView(card: card, maxThumbnailHeight: thumbnailHeight, reserveSpace: true, compact: compact);
    return _homeCard(context, cardView, card == null && noCards, muted);
  }

  /// Lowest thumbnail height on small phones.
  static const double minCompactThumbnailHeight = 90;

  Widget _homeCard(BuildContext context, Widget cardView, bool empty, TextStyle muted) {

    // An empty page (no downloads, empty playlist): no card box, just
    // the message, in the card's space.
    if (empty) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Visibility(visible: false, maintainSize: true, maintainAnimation: true, maintainState: true, child: cardView),
          Text(S.of(context).noVideosOnPage, textAlign: TextAlign.center, style: muted),
        ],
      );
    }
    return cardView;
  }
}

/// Whether Netflix's categories are offered now (the Categories button on
/// phones, the list in the fold layout's left pane): not before a profile is
/// picked (Netflix would ask for one again), nor while a title's details are
/// open (Episodes and Close instead).
bool categoriesShown(WidgetRef ref) {
  final profilePicker = ref.watch(siteStateControllerProvider.select((s) => s.profilePicker));
  final detailsOpen = ref.watch(siteStateControllerProvider.select((s) => s.detailsOpen));
  return !profilePicker && !detailsOpen && ref.watch(targetProvider.select((t) => t?.has(Capability.categories) ?? false));
}

/// YouTube / Netflix home, bottom: the d-pad. Left / right run full height,
/// up / down split the middle; Play below.
class HomePadControls extends ConsumerWidget {
  const HomePadControls({super.key});

  /// Height of [HomePadControls] as built now (for the card above it).
  static double heightOf(BuildContext context, WidgetRef ref) {
    final detailsOpen = ref.watch(siteStateControllerProvider.select((s) => s.detailsOpen));
    // Fold: the categories are a list in the left pane, no button.
    final hasCategories = !context.isFold && categoriesShown(ref);
    final scale = DpadPanel.scaleOf(context);
    return DpadPanel.heightOf(context, upDown: true) + (hasCategories ? 56 * scale + AppTokens.space3 : 0) + (detailsOpen ? 60 * scale + AppTokens.space3 : 0);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profilePicker = ref.watch(siteStateControllerProvider.select((s) => s.profilePicker));
    // Not before a profile is picked: Netflix would ask for one again.
    // Netflix title details pop-up: Episodes (series) and Close instead of Categories.
    final detailsOpen = ref.watch(siteStateControllerProvider.select((s) => s.detailsOpen));
    final detailsSeries = detailsOpen && ref.watch(siteStateControllerProvider.select((s) => s.isSeries));
    final hasCategories = !context.isFold && categoriesShown(ref);
    final controller = ref.read(remoteControllerProvider);
    // Tablets: the d-pad as large as the content width allows.
    final scale = DpadPanel.scaleOf(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: DpadPanel.maxWidthOf(context)),
            child: Column(
              children: [
                // Netflix: its genre pages (the site has no list of them).
                if (hasCategories) ...[
                  ZpButton(
                    label: S.of(context).categories,
                    style: ZpButtonStyle.accent,
                    height: 56 * scale,
                    radius: AppTokens.radiusMd,
                    onPressed: () => showCategoriesSheet(context),
                  ),
                  const SizedBox(height: AppTokens.space3),
                ],
                // Close sits over the right d-pad column; Episodes takes the rest.
                if (detailsOpen) ...[
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: detailsSeries
                            ? ZpButton(
                                label: S.of(context).episodes,
                                icon: const Icon(Icons.video_library_rounded),
                                textStyle: AppText.bodyStrong.copyWith(fontSize: 16),
                                height: 60 * scale,
                                onPressed: () => showEpisodesSheet(context, ref),
                              )
                            : SizedBox(height: 60 * scale),
                      ),
                      const SizedBox(width: AppTokens.space2),
                      TopMenuItem(
                        label: S.of(context).close,
                        icon: const Icon(Icons.close_rounded, size: 28),
                        onTap: controller.closeDetails,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTokens.space3),
                ],
                DpadPanel(
                  leftLabel: S.of(context).left,
                  rightLabel: S.of(context).right,
                  upLabel: S.of(context).up,
                  downLabel: S.of(context).down,
                  onLeft: () => controller.nav(NavDirection.left),
                  onRight: () => controller.nav(NavDirection.right),
                  onUp: () => controller.nav(NavDirection.up),
                  onDown: () => controller.nav(NavDirection.down),
                  playLabel: S.of(context).play,
                  // Netflix profile picker: "Select" (it picks a profile).
                  playText: profilePicker ? S.of(context).select : null,
                  onPlay: controller.navSelect,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Connected, but the target tab has no video: the empty state in the middle,
/// the supported sites along the bottom. Needs a bounded height.
class NothingPlayingView extends ConsumerWidget {
  const NothingPlayingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final target = ref.watch(targetProvider);
    // A free user at the end of a YouTube video: the next one is picked in
    // the browser (the d-pad picker is Pro).
    final endPick = target?.site == Site.youtube && ref.watch(siteStateControllerProvider.select((s) => s.endScreenMode)) == EndScreenMode.pick;
    // YouTube / Netflix outside a video page: the user is choosing a video
    // there, so "nothing playing" would read as broken.
    final browsing = endPick || (target != null && target.site.hasBrowsePages && target.page != PageKind.watch);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Center(
            child: ZpEmptyState(
              icon: Icons.graphic_eq_rounded,
              title: browsing ? S.of(context).selectVideoInBrowser : S.of(context).nothingPlaying,
              message: browsing ? S.of(context).selectVideoInBrowserMessage : S.of(context).nothingPlayingMessage,
              actions: [
                if (!browsing) ...[
                  ZpButton(label: S.of(context).pickATab, expand: false, height: AppTokens.controlMd, icon: const ZpImageIcon('assets/images/ic_tabs.svg'), onPressed: () => context.go(AppRoutes.tabs)),
                  ZpButton(label: S.of(context).pasteALink, expand: false, height: AppTokens.controlMd, icon: const ZpImageIcon('assets/images/open-in-browser.svg'), onPressed: () => showLinkPanel(context, ref)),
                ],
              ],
            ),
          ),
        ),
        // Fold: the favorites are a list in the left pane.
        if (!context.isFold) const SiteStrip(),
      ],
    );
  }
}

/// Fold layout (Nothing playing, Tabs): "Favorites" as a list at the top of
/// the left pane instead of [SiteStrip]: rows split by hairlines (no card),
/// always scrollable (it bounces even with a few rows). A row is the site's
/// logo and name; a tap opens the site in the browser. Nothing when there are
/// no favorites. Needs a bounded height.
class FavoriteSitesList extends ConsumerWidget {
  const FavoriteSitesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final order = watchFavoriteSites(ref);
    if (order.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ZpSectionTitle(S.of(context).favorites),
        Expanded(
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: AppTokens.space4),
            itemCount: order.length,
            separatorBuilder: (_, _) => Divider(height: 1, thickness: 1, color: t.hairline),
            itemBuilder: (context, i) => _FavoriteRow(site: order[i], onTap: () => openSiteHome(ref, order[i])),
          ),
        ),
      ],
    );
  }
}

class _FavoriteRow extends StatelessWidget {
  const _FavoriteRow({required this.site, required this.onTap});

  final Site site;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final name = site.label(S.of(context));
    return Semantics(
      button: true,
      label: S.of(context).openSite(name),
      excludeSemantics: true,
      child: ZpPressable(
        onTap: onTap,
        scale: 1,
        builder: (context, pressed) => Container(
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(horizontal: AppTokens.space2),
          color: pressed ? t.surface200 : Colors.transparent,
          child: Row(
            children: [
              ZpSiteLogo(site: site, size: 40),
              const SizedBox(width: AppTokens.space4),
              Expanded(
                child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppText.button.copyWith(fontWeight: FontWeight.w500, color: t.ink)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Favorites" (`.za-sites`): the user's favorite sites in
/// their order, scrolling sideways; nothing when there are none. A tap opens the site in the browser.
/// Also at the top of the Tabs tab.
class SiteStrip extends ConsumerWidget {
  const SiteStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final order = watchFavoriteSites(ref);
    // No favorites: no strip at all (not a title over nothing).
    if (order.isEmpty) return const SizedBox.shrink();
    // Fold panes give their own side space; five sites fit a pane.
    final fold = context.isFold;
    final side = fold ? 0.0 : context.isTablet ? AppTokens.space8 : AppTokens.space4;
    final gap = fold ? AppTokens.space2 : AppTokens.space3;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.space3),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: side),
            child: Text(
              S.of(context).favorites,
              textAlign: TextAlign.center,
              style: AppText.label.copyWith(fontSize: 14, color: t.inkMuted),
            ),
          ),
          const SizedBox(height: AppTokens.space3),
          // A Row in a scroll view (not a ListView) so the page can measure it.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: side),
            child: Row(
              children: [
                for (final (i, site) in order.indexed) ...[if (i > 0) SizedBox(width: gap), _SiteItem(site: site, onTap: () => openSiteHome(ref, site))],
              ],
            ),
          ),
          const SizedBox(height: AppTokens.space4),
        ],
      ),
    );
  }
}

class _SiteItem extends StatelessWidget {
  const _SiteItem({required this.site, required this.onTap});

  final Site site;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: S.of(context).openSite(site.label(S.of(context))),
      excludeSemantics: true,
      child: ZpPressable(
        onTap: onTap,
        builder: (context, pressed) => SizedBox(
          width: 72,
          child: Column(
            children: [
              ZpSiteLogo(site: site),
              const SizedBox(height: AppTokens.space2),
              Text(
                site.label(S.of(context)),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.caption.copyWith(fontSize: 13, color: context.tokens.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
