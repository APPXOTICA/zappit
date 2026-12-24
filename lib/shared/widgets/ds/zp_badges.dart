import 'package:flutter/material.dart';
import 'package:zappit/core/extensions/context_extensions.dart';
import 'package:zappit/core/theme/app_tokens.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/shared/l10n/site_label.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// Connection status line: dot · state | browser name. Not a button: no
/// box, no ink, no focus. The browser name stays when disconnected; only the
/// dot and the state turn red. Screen readers hear [semanticsLabel], again
/// whenever it changes.
class ZpConnectionStatus extends StatelessWidget {
  const ZpConnectionStatus({
    super.key,
    required this.connected,
    required this.stateLabel,
    required this.semanticsLabel,
    this.deviceLabel,
  });

  final bool connected;
  final String stateLabel;
  final String? deviceLabel;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final color = connected ? t.signalLive : t.signalOff;
    final device = deviceLabel;

    return Semantics(
      container: true,
      button: false,
      liveRegion: true,
      label: semanticsLabel,
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.18),
                    spreadRadius: 3,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppTokens.space2),
            Text(stateLabel, style: AppText.label.copyWith(color: color)),
            if (device != null) ...[
              const SizedBox(width: AppTokens.space2),
              Container(width: 1, height: 12, color: t.hairlineStrong),
              const SizedBox(width: AppTokens.space2),
              Flexible(
                child: Text(
                  device,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.label.copyWith(color: t.inkMuted),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Site badge (`.zp-site`): brand favicon or monogram + site name. No box
/// around it, so it doesn't read as a button. A [Site.generic] page shows its
/// domain ([host]) and the tab's favicon instead of "Web" when it has them.
class ZpSiteBadge extends StatelessWidget {
  const ZpSiteBadge({
    super.key,
    required this.site,
    this.host,
    this.favIconUrl,
  });

  final Site site;
  final String? host;
  final String? favIconUrl;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final asset = site.brandAsset;
    final domain = site == Site.generic && host != null && host!.isNotEmpty
        ? host
        : null;
    final name = domain ?? site.label(S.of(context));
    // No favicon (or it fails to load): the first letter of the domain, as in
    // the tab list; "W" only when the name shown is "Web".
    final monogram = ZpMonogram(text: name, size: 28);
    final favicon = favIconUrl;
    return SizedBox(
      height: 36,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (asset != null)
            ClipOval(
              child: Image.asset(
                asset,
                width: 28,
                height: 28,
                fit: BoxFit.cover,
              ),
            )
          else if (domain != null &&
              favicon != null &&
              favicon.startsWith('http'))
            // The tab's favicon as is, no circle around it.
            Image.network(
              favicon,
              key: ValueKey(favicon),
              width: 22,
              height: 22,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.medium,
              errorBuilder: (_, _, _) => monogram,
            )
          else
            monogram,
          const SizedBox(width: AppTokens.space2),
          Flexible(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.bodyStrong.copyWith(color: t.ink),
            ),
          ),
        ],
      ),
    );
  }
}

/// Round monogram (`.zp-site-mono`, `.zp-tab-fav`).
class ZpMonogram extends StatelessWidget {
  const ZpMonogram({super.key, required this.text, this.size = 32});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final trimmed = text.trim();
    // Short upper-case marks (YT, IG) are shown as is; otherwise the first letter.
    final letters = trimmed.isEmpty
        ? '?'
        : (trimmed.length <= 3 && trimmed == trimmed.toUpperCase())
        ? trimmed
        : trimmed.characters.first.toUpperCase();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: t.surface300,
        shape: BoxShape.circle,
        border: Border.all(color: t.hairline),
      ),
      child: Text(
        letters,
        style: TextStyle(
          fontSize: size * 0.38,
          fontWeight: FontWeight.w600,
          color: t.ink,
        ),
      ),
    );
  }
}

/// A site's brand mark in a black circle with a light ring (`.za-site-i img`,
/// `.za-ss-row img`). Nothing for sites without a mark. Shorts uses its red
/// mark here; the header and the YouTube menu use the white one.
class ZpSiteLogo extends StatelessWidget {
  const ZpSiteLogo({super.key, required this.site, this.size = 56});

  final Site site;
  final double size;

  @override
  Widget build(BuildContext context) {
    final asset = site == Site.shorts
        ? 'assets/images/shorts_red.png'
        : site.brandAsset;
    return Container(
      width: size,
      height: size,
      // 9 px inside a 56 px circle, 7 px inside 40.
      padding: EdgeInsets.all(size * 0.165),
      decoration: BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
        border: Border.all(color: context.tokens.hairlineStrong),
      ),
      child: asset == null ? null : Image.asset(asset, fit: BoxFit.contain),
    );
  }
}

/// Zappit's app icon, drawn as is on [background] (the image's own dark
/// background, so its edge does not show): loading, login, Pro.
class ZpAppIcon extends StatelessWidget {
  const ZpAppIcon({super.key, this.size = 132});

  /// Background pixels of the icon image; also the native splash colour.
  static const background = Color(0xFF01020A);

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/app_icon_low_glow_512.png',
      width: size,
      height: size,
      filterQuality: FilterQuality.medium,
    );
  }
}
