import 'package:extended_image/extended_image.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/features/purchase/pro_sheet.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/protocol/messages.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// The video's channel / creator above the title (capability `channel`,
/// Pro): avatar, name and subscribers (TikTok: nickname and @id).
/// YouTube and Shorts: a tap lists the channel's pages (only those it has,
/// once the extension knows them). TikTok and Reels: a tap opens the
/// creator's page right away (videos picked with the d-pad there). Picking
/// one opens it in the tab, and the remote becomes the d-pad (channel pages
/// are browse pages) until a video plays.
class ChannelButton extends ConsumerWidget {
  const ChannelButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final has = ref.watch(targetProvider.select((t) => t?.has(Capability.channel) ?? false));
    final direct = ref.watch(targetProvider.select((t) => t?.site.isSocialShortForm ?? false));
    final channel = ref.watch(siteStateControllerProvider.select((s) => s.channel));
    final collab = ref.watch(siteStateControllerProvider.select((s) => s.channels));
    if (!has || channel == null) return const SizedBox.shrink();

    // A collaboration video: one pill as YouTube shows it, overlapping
    // avatars and "A and B" ([channel] carries that title). A tap picks the
    // channel first, then its pages.
    if (collab.length > 1 && !direct) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppTokens.space2),
        child: Center(
          child: _ChannelPill(channel: channel, collab: collab, direct: false),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.space2),
      child: Center(
        child: _ChannelPill(channel: channel, direct: direct),
      ),
    );
  }
}

/// One channel's pill: avatar, name and subscribers (⌄ when it opens a sheet).
class _ChannelPill extends ConsumerWidget {
  const _ChannelPill({required this.channel, required this.direct, this.collab = const []});

  final ChannelInfo channel;
  final bool direct;

  /// A collaboration's channels (2 or more), else empty.
  final List<ChannelInfo> collab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    return ZpPressable(
      onTap: direct
          ? () => ref.read(remoteControllerProvider).goChannel(ChannelTab.home)
          : () => (collab.length > 1 ? _pickCollabChannel(context, ref, channel.name, collab) : _showChannelSheet(context, ref, channel, null)),
      semanticLabel: S.of(context).channelLabel(channel.name),
      builder: (context, pressed) => Container(
        // Min, not fixed: larger system text (iPad) needs a little more.
        constraints: const BoxConstraints(minHeight: 52, maxWidth: 320),
        padding: EdgeInsets.fromLTRB(6, 6, direct ? 18 : 14, 6),
        decoration: BoxDecoration(
          color: pressed ? t.surface200 : t.surface100,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: t.hairlineStrong),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            collab.length > 1 ? _AvatarStack(urls: [for (final c in collab.take(2)) c.avatar]) : _Avatar(url: channel.avatar, size: 40),
            const SizedBox(width: 10),
            Flexible(child: _ChannelText(channel: channel)),
            if (!direct) ...[const SizedBox(width: 8), Icon(Icons.keyboard_arrow_down_rounded, size: 22, color: t.inkMuted)],
          ],
        ),
      ),
    );
  }
}

class _ChannelText extends StatelessWidget {
  const _ChannelText({required this.channel});

  final ChannelInfo channel;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final subscribers = channel.subscribers ?? channel.handle;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          channel.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.bodyStrong.copyWith(color: t.ink, height: 1.2),
        ),
        if (subscribers != null && subscribers.isNotEmpty)
          Text(
            subscribers,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.caption.copyWith(color: t.inkMuted),
          ),
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.url, required this.size});

  final String? url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final url = this.url;
    final placeholder = Icon(Icons.person_rounded, size: size * 0.6, color: t.inkMuted);
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: t.surface300, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: url != null && url.startsWith('https://')
          ? ExtendedImage.network(
              url,
              width: size,
              height: size,
              fit: BoxFit.cover,
              loadStateChanged: (state) => switch (state.extendedImageLoadState) {
                LoadState.loading => const SizedBox.shrink(),
                LoadState.failed => placeholder,
                LoadState.completed => null,
              },
            )
          : placeholder,
    );
  }
}

/// Two channels' avatars overlapping, as YouTube shows a collaboration:
/// the first up left, the second down right with a ring of the pill's colour.
class _AvatarStack extends StatelessWidget {
  const _AvatarStack({required this.urls});

  final List<String?> urls;

  @override
  Widget build(BuildContext context) {
    const size = 30.0;
    const ring = 2.0;
    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: _Avatar(url: urls[0], size: size),
          ),
          Positioned(
            right: -ring,
            bottom: -ring,
            child: Container(
              padding: const EdgeInsets.all(ring),
              decoration: BoxDecoration(color: context.tokens.surface100, shape: BoxShape.circle),
              child: _Avatar(url: urls[1], size: size),
            ),
          ),
        ],
      ),
    );
  }
}

/// A collaboration: which channel, then that channel's pages.
Future<void> _pickCollabChannel(BuildContext context, WidgetRef ref, String title, List<ChannelInfo> channels) async {
  final picked = await showProSheet<int>(
    context,
    title: title,
    // Fold: under the pill, in the left pane.
    leftPane: true,
    builder: (sheetContext) => ZpGroup(
      children: [
        for (var i = 0; i < channels.length; i++)
          ZpListRow(
            title: channels[i].name,
            subtitle: [channels[i].handle, channels[i].subscribers].whereType<String>().where((v) => v.isNotEmpty).join(' • '),
            leading: _Avatar(url: channels[i].avatar, size: 40),
            onTap: () => Navigator.of(sheetContext).pop(i),
          ),
      ],
    ),
  );
  if (picked == null || !context.mounted) return;
  await _showChannelSheet(context, ref, channels[picked], picked);
}

Future<void> _showChannelSheet(BuildContext context, WidgetRef ref, ChannelInfo channel, int? index) {
  final controller = ref.read(remoteControllerProvider);
  return showProSheet<void>(
    context,
    title: channel.name,
    leftPane: true,
    builder: (sheetContext) => Consumer(
      builder: (context, ref, _) {
        // The tabs may arrive while the sheet is open.
        final tabs =
            ref.watch(siteStateControllerProvider.select((s) => index == null ? s.channel?.tabs : s.channels.elementAtOrNull(index)?.tabs)) ??
            channel.tabs ??
            ChannelTab.values;
        return ZpGroup(
          children: [
            for (final tab in ChannelTab.values)
              if (tab == ChannelTab.home || tabs.contains(tab))
                ZpListRow(
                  title: _tabLabel(S.of(sheetContext), tab),
                  leading: _tabIcon(tab),
                  onTap: () {
                    Navigator.of(sheetContext).maybePop();
                    controller.goChannel(tab, index: index);
                  },
                ),
          ],
        );
      },
    ),
  );
}

String _tabLabel(S s, ChannelTab tab) => switch (tab) {
  ChannelTab.home => s.home,
  ChannelTab.videos => s.ytVideos,
  ChannelTab.shorts => s.ytShorts,
  ChannelTab.live => s.ytLive,
  ChannelTab.playlists => s.ytPlaylists,
};

Widget _tabIcon(ChannelTab tab) => switch (tab) {
  ChannelTab.home => const Icon(Icons.home_rounded, size: 24),
  ChannelTab.videos => const Icon(Icons.video_library_rounded, size: 24),
  ChannelTab.shorts => const ZpImageIcon('assets/images/shorts_gray.png', size: 24),
  ChannelTab.live => const ZpImageIcon('assets/images/live.png', size: 24),
  ChannelTab.playlists => const ZpImageIcon('assets/images/playlists.png', size: 24),
};
