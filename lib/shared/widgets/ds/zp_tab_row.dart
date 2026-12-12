import 'package:flutter/material.dart';
import 'package:zappit/core/extensions/context_extensions.dart';
import 'package:zappit/core/theme/app_tokens.dart';
import 'package:zappit/shared/widgets/ds/zp_badges.dart';
import 'package:zappit/shared/widgets/ds/zp_pressable.dart';

/// Open-tab row (`.zp-tab`). The controlled tab is told by colour only.
class ZpTabRow extends StatelessWidget {
  const ZpTabRow({
    super.key,
    required this.title,
    required this.host,
    required this.monogram,
    this.favIconUrl,
    this.isTarget = false,
    this.onTap,
  });

  final String title;
  final String host;
  final String monogram;
  final String? favIconUrl;
  final bool isTarget;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final titleColor = isTarget ? t.accentText : t.ink;
    final hostColor = isTarget ? t.accentText.withValues(alpha: 0.8) : t.inkMuted;

    return ZpPressable(
      onTap: onTap,
      scale: 1,
      builder: (context, pressed) => Container(
        constraints: const BoxConstraints(minHeight: 64),
        color: pressed ? t.surface200 : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: AppTokens.space4, vertical: AppTokens.space2),
        child: Row(
          children: [
            _Favicon(url: favIconUrl, monogram: monogram),
            const SizedBox(width: AppTokens.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body.copyWith(fontSize: 16, color: titleColor),
                  ),
                  Text(
                    host,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body.copyWith(color: hostColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Favicon size in the tab list (adjust here).
const double _faviconSize = 25;

class _Favicon extends StatelessWidget {
  const _Favicon({required this.url, required this.monogram});

  final String? url;
  final String monogram;

  @override
  Widget build(BuildContext context) {
    final url = this.url;
    final fallback = ZpMonogram(text: monogram, size: 34);
    if (url == null || !url.startsWith('http')) return fallback;
    // The tab's favicon as is, no circle around it. The 34px box keeps the
    // text column aligned with monogram rows; the icon size is [_faviconSize].
    return SizedBox(
      width: 34,
      height: 34,
      child: Center(
        child: Image.network(
          url,
          key: ValueKey(url),
          width: _faviconSize,
          height: _faviconSize,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.medium,
          // Fails to load: the same "Web" mark as a tab without a favicon.
          errorBuilder: (_, _, _) => fallback,
        ),
      ),
    );
  }
}
