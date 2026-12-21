import 'dart:async';

import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:intl/intl.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/constants/config.dart';
import 'package:zappit/core/constants/strings.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/core/providers/remote_config_instance_provider.dart';
import 'package:zappit/core/routes/app_routes.dart';
import 'package:zappit/core/utils/device_utils.dart';
import 'package:zappit/features/pairing/pairing_service.dart';
import 'package:zappit/features/pairing/phone_identity.dart';
import 'package:zappit/features/purchase/pro_controller.dart';
import 'package:zappit/features/purchase/pro_preview.dart';
import 'package:zappit/shared/providers/activity_indicator_provider.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/features/sites/presentation/supported_sites_page.dart';
import 'package:zappit/shared/widgets/web_view_page.dart';

/// What the fold layout shows beside More's list.
enum _MoreDetail { sites, guide, faq }

/// More tab: Pro banner, supported sites, support, account, legal links, version.
///
/// Fold layout: the list on the left; Supported sites, Guide and FAQ open on
/// the right (the selected row is outlined) instead of on a page of their own.
class MorePage extends ConsumerStatefulWidget {
  const MorePage({super.key});

  @override
  ConsumerState<MorePage> createState() => _MorePageState();
}

class _MorePageState extends ConsumerState<MorePage> {
  /// Fold layout: the page open on the right. None until the user picks one.
  _MoreDetail? _detail;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;

    if (context.isFold) {
      return Scaffold(
        backgroundColor: t.bgBase,
        body: SafeArea(
          left: false,
          right: false,
          bottom: false,
          child: FoldSplit(
            left: _list(context, fold: true),
            right: Padding(
              padding: const EdgeInsets.only(top: AppTokens.space2, bottom: AppTokens.space4),
              child: switch (_detail) {
                _MoreDetail.sites => const SupportedSitesPage(embedded: true),
                _MoreDetail.guide => WebViewPage(key: const ValueKey('guide'), title: S.of(context).tutorial, url: tutorialUrl, embedded: true),
                _MoreDetail.faq => WebViewPage(key: const ValueKey('faq'), title: S.of(context).faq, url: faqUrl, embedded: true),
                null => const SizedBox.shrink(),
              },
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: t.bgBase,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppTokens.contentMaxWidth + 32),
            child: _list(context, fold: false),
          ),
        ),
      ),
    );
  }

  /// Fold: the row whose page is on the right is outlined (`.zf-sel`).
  Widget _selectable(Widget row, bool selected) {
    if (!selected) return row;
    final t = context.tokens;
    return DecoratedBox(
      decoration: BoxDecoration(color: t.surface300, borderRadius: BorderRadius.circular(AppTokens.radiusMd)),
      position: DecorationPosition.background,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          border: Border.all(color: t.accent),
        ),
        child: row,
      ),
    );
  }

  Widget _list(BuildContext context, {required bool fold}) {
    final ref = this.ref;
    final isPro = ref.watch(proControllerProvider);
    final preview = ref.watch(proPreviewProvider);
    final previewEnds = !isPro && preview.active ? preview.endsAt : null;
    void show(_MoreDetail detail) => setState(() => _detail = detail);

    return ListView(
      padding: fold
          ? const EdgeInsets.fromLTRB(0, AppTokens.space2, 0, AppTokens.space6)
          : const EdgeInsets.fromLTRB(AppTokens.space4, AppTokens.space2, AppTokens.space4, AppTokens.space8),
      children: [
        fold ? const SizedBox(height: AppTokens.space6) : const SizedBox(height: AppTokens.space8),
        // Pro users keep the entry: the Pro page lists the benefits and manages the subscription.
        ZpUpgradeBanner(
          title: Strings.appTitlePro,
          subtitle: isPro
              ? S.of(context).fullPowerUnlocked
              : (previewEnds != null ? S.of(context).proPreviewUntil(DateFormat.MMMd().format(previewEnds)) : S.of(context).proBannerSubtitle),
          cta: isPro ? S.of(context).view : S.of(context).upgrade,
          onTap: () => context.push(AppRoutes.pro),
        ),
        const SizedBox(height: AppTokens.space6),
        const ZpSectionTitle('Zappit'),
        ZpGroup(
          children: [
            _selectable(
              ZpListRow(
                title: S.of(context).supportedSites,
                detail: '${Site.supported.length}',
                showChevron: true,
                onTap: fold ? () => show(_MoreDetail.sites) : () => context.push(AppRoutes.supportedSites),
              ),
              fold && _detail == _MoreDetail.sites,
            ),
          ],
        ),
        const SizedBox(height: AppTokens.space6),
        ZpSectionTitle(S.of(context).support),
        ZpGroup(
          children: [
            _selectable(
              ZpListRow(
                title: S.of(context).tutorial,
                showChevron: true,
                onTap: fold ? () => show(_MoreDetail.guide) : () => _openWeb(context, S.of(context).tutorial, tutorialUrl),
              ),
              fold && _detail == _MoreDetail.guide,
            ),
            _selectable(
              ZpListRow(
                title: S.of(context).faq,
                showChevron: true,
                onTap: fold ? () => show(_MoreDetail.faq) : () => _openWeb(context, S.of(context).faq, faqUrl),
              ),
              fold && _detail == _MoreDetail.faq,
            ),
            ZpListRow(title: S.of(context).contactUs, onTap: () => _contactUs(this.ref)),
            ZpListRow(title: S.of(context).tellAFriend, onTap: () => _tellAFriend(context)),
            ZpListRow(title: S.of(context).rateZappit, onTap: _rate),
          ],
        ),
        const SizedBox(height: AppTokens.space6),
        ZpSectionTitle(S.of(context).account),
        ZpGroup(
          children: [
            // Another browser (or one that left): the in-app scanner.
            ZpListRow(title: S.of(context).connectBrowser, onTap: () => context.push(AppRoutes.scan)),
            const _PhoneNameRow(),
            ZpListRow(title: S.of(context).disconnectPhone, danger: true, onTap: () => _disconnect(context, this.ref)),
          ],
        ),
        const SizedBox(height: AppTokens.space6 - ZpTextLink.slop),
        const _LegalLinks(),
        const SizedBox(height: AppTokens.space4 - ZpTextLink.slop),
        const _VersionFooter(),
      ],
    );
  }

  /// Tutorial and FAQ: pushed from the right, back button in the app bar.
  void _openWeb(BuildContext context, String title, String url) {
    context.push(
      AppRoutes.webPage,
      extra: WebViewArgs(title: title, url: url),
    );
  }

  /// Same as sssurf: mail client with app name, version and device in the body.
  Future<void> _contactUs(WidgetRef ref) async {
    final info = await PackageInfo.fromPlatform();
    final config = await ref.read(remoteConfigInstanceProvider.future);
    final email = config.getString(Strings.supportEmailKey);
    final device = await DeviceUtils.deviceInfo();
    // "Zappit" for a subscriber, "zappit" otherwise (a Pro preview is not
    // paid), so support can tell them apart at a glance.
    final appName = ref.read(proControllerProvider) ? Strings.appTitle : Strings.appTitle.toLowerCase();
    final body =
        '\n\n\n\n\n\n\n\n\n\n${getIt<S>().contactUsKeepInfo}\n'
        '($appName v${info.version}  |  $device)';
    final uri = Uri.parse('mailto:$email?body=${Uri.encodeComponent(body)}');
    try {
      await launchUrl(uri);
    } catch (e) {
      debugPrint('EMAIL LAUNCH FAILED : $e');
    }
  }

  /// Same as onboarding's "Send install link": the zappit.tv/get link alone
  /// (its page preview introduces Zappit; on a phone it offers the app, on a
  /// computer the extension).
  Future<void> _tellAFriend(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(
      ShareParams(uri: Uri.parse(getExtensionUrl), sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size),
    );
  }

  void _rate() => InAppReview.instance.openStoreListing(appStoreId: appStoreId);

  /// This phone leaves the account (design doc, task 5): it gets a new, empty
  /// one and shows the QR screen. The computer and other phones keep going.
  Future<void> _disconnect(BuildContext context, WidgetRef ref) async {
    final s = getIt<S>();
    final result = await showOkCancelAlertDialog(
      context: context,
      title: s.disconnectPhone,
      message: s.disconnectPhoneMessage,
      okLabel: s.disconnect,
      cancelLabel: s.cancel,
      isDestructiveAction: true,
    );
    if (result != OkCancelResult.ok) return;
    final indicator = ref.read(activityIndicatorProvider.notifier);
    indicator.show(null);
    try {
      await ref.read(pairingServiceProvider).disconnect();
    } finally {
      indicator.hide();
    }
  }
}

/// This phone's name as the extension shows it; tap to change it.
class _PhoneNameRow extends ConsumerStatefulWidget {
  const _PhoneNameRow();

  @override
  ConsumerState<_PhoneNameRow> createState() => _PhoneNameRowState();
}

class _PhoneNameRowState extends ConsumerState<_PhoneNameRow> {
  String? _name;

  @override
  void initState() {
    super.initState();
    unawaited(
      PhoneIdentity.load().then((phone) {
        if (mounted) setState(() => _name = phone?.name);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ZpListRow(title: S.of(context).phoneName, detail: _name ?? '', onTap: _name == null ? null : _edit);
  }

  Future<void> _edit() async {
    final s = S.of(context);
    final result = await showTextInputDialog(
      context: context,
      title: s.phoneName,
      message: s.phoneNameMessage,
      okLabel: s.save,
      cancelLabel: s.cancel,
      textFields: [
        DialogTextField(
          initialText: _name,
          maxLength: PhoneIdentity.maxNameLength,
          validator: (value) => (value ?? '').trim().isEmpty ? s.phoneNameEmpty : null,
        ),
      ],
    );
    final name = result?.firstOrNull?.trim();
    if (name == null || name.isEmpty || name == _name) return;
    final saved = await ref.read(pairingServiceProvider).rename(name);
    if (mounted && saved != null) setState(() => _name = saved);
  }
}

/// Terms · Privacy (moved here from the QR screen), pushed like Guide and FAQ.
class _LegalLinks extends StatelessWidget {
  const _LegalLinks();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    void open(String title, String url) => context.push(
      AppRoutes.webPage,
      extra: WebViewArgs(title: title, url: url),
    );
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12 - ZpTextLink.slop,
      children: [
        ZpTextLink(label: s.termsOfService, onTap: () => open(s.termsOfService, termsOfServiceUrl)),
        ExcludeSemantics(
          child: Text(
            '·',
            style: TextStyle(fontSize: 13, height: 18 / 13, color: context.tokens.inkMuted),
          ),
        ),
        ZpTextLink(label: s.privacyPolicy, onTap: () => open(s.privacyPolicy, privacyPolicyUrl)),
      ],
    );
  }
}

class _VersionFooter extends StatelessWidget {
  const _VersionFooter();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final version = snapshot.data?.version;
        return Text(
          version == null ? ' ' : '${Strings.appTitle} $version',
          textAlign: TextAlign.center,
          style: AppText.caption.copyWith(color: context.tokens.inkMuted),
        );
      },
    );
  }
}
