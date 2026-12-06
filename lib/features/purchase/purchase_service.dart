import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:zappit/core/analytics/analytics.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/constants/config.dart';
import 'package:zappit/core/constants/strings.dart';
import 'package:zappit/core/barrel_files/localization.dart';

part 'purchase_service.g.dart';

/// RevenueCat entitlement that unlocks Pro features.
const proEntitlementId = 'zappit_pro';

/// Store products of the subscriptions (App Store Connect / Play Console).
const yearlyProductId = 'yearly';
const monthlyProductId = 'monthly';

bool hasPro(CustomerInfo info) => info.entitlements.active.containsKey(proEntitlementId);

enum PurchaseOutcome { purchased, cancelled, pending, failed }

@Riverpod(keepAlive: true)
PurchaseService purchaseService(Ref ref) => PurchaseService();

/// RevenueCat calls.
///
/// No `logIn`: every install has a RevenueCat anonymous App User ID, so the
/// subscription belongs to the store account (Apple ID / Google account), not
/// to the Zappit account. Installs on the same store account are aliased into
/// one RevenueCat customer when one syncs the receipt (anonymous owners are
/// aliased, not transferred: dashboard "Handling multiple app user IDs"), so
/// each phone is Pro exactly when its own store account subscribes. Joining
/// another account (QR) or a Reset doesn't change it. The Firebase uid and the
/// phone id are only customer attributes, to find a customer in the dashboard.
class PurchaseService {
  /// Called once from the app initializer, before any other RevenueCat call.
  /// Never throws: the app must start without the store.
  Future<void> configure() async {
    try {
      if (await Purchases.isConfigured) return;
      await Purchases.setLogLevel(kDebugMode ? LogLevel.debug : LogLevel.warn);
      await Purchases.configure(PurchasesConfiguration(defaultTargetPlatform == TargetPlatform.iOS ? revenueCatAppleApiKey : revenueCatGoogleApiKey));
      // Before: the Firebase uid was the App User ID, and the SDK keeps the
      // last one. Leave it once; the sync below brings the subscription over.
      if (!await Purchases.isAnonymous) await Purchases.logOut();
      // Not awaited: the loading screen must not wait for the store or the network.
      unawaited(_syncIfNotPro());
    } catch (e) {
      debugPrint('RevenueCat configure failed: $e');
    }
  }

  /// A subscription bought on another install of this store account (another
  /// phone, or before a reinstall) shows up here only once this install sends
  /// the receipt. Only when not Pro yet, as RevenueCat suggests.
  Future<void> _syncIfNotPro() async {
    try {
      final info = await Purchases.getCustomerInfo();
      if (hasPro(info)) return;
      await Purchases.syncPurchases();
    } on PlatformException catch (e) {
      debugPrint('RevenueCat sync failed: ${PurchasesErrorHelper.getErrorCode(e)}');
    }
  }

  /// Dashboard search only: which Zappit account and phone this customer is.
  /// Never throws.
  Future<void> tagUser({String? uid, String? phoneId}) async {
    try {
      if (!await Purchases.isConfigured) return;
      await Purchases.setAttributes({'firebase_uid': ?uid, 'phone_id': ?phoneId});
    } on PlatformException catch (e) {
      debugPrint('RevenueCat attributes failed: ${PurchasesErrorHelper.getErrorCode(e)}');
    }
  }

  Future<CustomerInfo?> customerInfo() async {
    try {
      if (!await Purchases.isConfigured) return null;
      return await Purchases.getCustomerInfo();
    } on PlatformException catch (e) {
      debugPrint('RevenueCat customer info failed: ${PurchasesErrorHelper.getErrorCode(e)}');
      return null;
    }
  }

  /// The plans of the current offering. [yearly] is null when the store has
  /// nothing to sell (the reason goes to PostHog: it is the only trace left
  /// when this happens on a reviewer's device); [monthly] is optional.
  Future<({Package? monthly, Package? yearly})> proPackages() async {
    try {
      final offering = (await Purchases.getOfferings()).current;
      final packages = offering?.availablePackages ?? const <Package>[];
      Package? find(PackageType type, String productId) => packages.where((p) => p.packageType == type || p.storeProduct.identifier.split(':').first == productId).firstOrNull;
      final yearly = find(PackageType.annual, yearlyProductId);
      if (yearly == null) _reportUnavailable('no_yearly_package', 'offering: ${offering?.identifier}, packages: ${packages.length}');
      return (monthly: find(PackageType.monthly, monthlyProductId), yearly: yearly);
    } on PlatformException catch (e) {
      _reportUnavailable(PurchasesErrorHelper.getErrorCode(e).name, e.message);
      return (monthly: null, yearly: null);
    }
  }

  /// Whether this user can still get [package]'s free trial. On iOS the
  /// product always carries its introductory offer, and App Store decides only
  /// at purchase, so a user who already had the trial would be promised one and
  /// charged in full; ask RevenueCat instead. "Unknown" counts as no: better to
  /// not promise a trial than to charge for a promised one. Play already leaves
  /// the offer out for ineligible accounts.
  Future<bool> trialEligible(Package package) async {
    if (defaultTargetPlatform != TargetPlatform.iOS) return true;
    final id = package.storeProduct.identifier;
    try {
      final result = await Purchases.checkTrialOrIntroductoryPriceEligibility([id]);
      return result[id]?.status == IntroEligibilityStatus.introEligibilityStatusEligible;
    } on PlatformException catch (e) {
      debugPrint('RevenueCat trial eligibility failed: ${PurchasesErrorHelper.getErrorCode(e)}');
      return false;
    }
  }

  /// Every failure ends in a dialog the user dismisses, including a
  /// cancellation: StoreKit sandbox reports its first-attempt failure as
  /// `purchaseCancelledError`, and a vanishing snackbar made App Review think
  /// the purchase was missing (sssurf).
  /// [onStoreDone] runs once the store answers, before any alert, so a
  /// blocking spinner can be removed first (it would sit above the dialog).
  Future<PurchaseOutcome> purchase(BuildContext context, Package package, {VoidCallback? onStoreDone}) async {
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      onStoreDone?.call();
      if (!hasPro(result.customerInfo)) {
        // Paid, but the entitlement is not attached to the product yet.
        if (context.mounted) {
          await _alert(context, S.of(context).purchaseNotActivated, S.of(context).purchaseNotActivatedMessage);
        }
        return PurchaseOutcome.failed;
      }
      unawaited(Analytics.event('pro_purchased', {'product': package.storeProduct.identifier}));
      unawaited(_publishSalesPush(package.storeProduct.identifier));
      return PurchaseOutcome.purchased;
    } on PlatformException catch (e) {
      onStoreDone?.call();
      final code = PurchasesErrorHelper.getErrorCode(e);
      final outcome = switch (code) {
        PurchasesErrorCode.purchaseCancelledError => PurchaseOutcome.cancelled,
        PurchasesErrorCode.paymentPendingError => PurchaseOutcome.pending,
        _ => PurchaseOutcome.failed,
      };
      unawaited(Analytics.event('pro_purchase_failed', {'code': code.name}));
      if (context.mounted) {
        await switch (outcome) {
          PurchaseOutcome.cancelled => _alert(context, S.of(context).purchaseCancelled, S.of(context).purchaseCancelledMessage),
          PurchaseOutcome.pending => _alert(context, S.of(context).paymentPending, S.of(context).paymentPendingMessage),
          _ => _alert(context, S.of(context).purchaseFailed, _messageFor(code, e)),
        };
      }
      return outcome;
    }
  }

  /// Returns true when Pro is active after restoring.
  Future<bool> restore(BuildContext context, {VoidCallback? onStoreDone}) async {
    try {
      final info = await Purchases.restorePurchases();
      onStoreDone?.call();
      final pro = hasPro(info);
      if (!pro && context.mounted) {
        await _alert(context, S.of(context).nothingToRestore, S.of(context).nothingToRestoreMessage);
      }
      return pro;
    } on PlatformException catch (e) {
      onStoreDone?.call();
      if (context.mounted) {
        await _alert(context, S.of(context).restoreFailed, _messageFor(PurchasesErrorHelper.getErrorCode(e), e));
      }
      return false;
    }
  }

  /// RevenueCat Customer Center: manage or cancel, refund requests (iOS),
  /// restore. Configured in the RevenueCat dashboard.
  Future<void> openCustomerCenter() async {
    try {
      await RevenueCatUI.presentCustomerCenter();
    } on PlatformException catch (e) {
      debugPrint('Customer Center failed: ${e.message}');
    }
  }

  String _messageFor(PurchasesErrorCode code, PlatformException e) => switch (code) {
        PurchasesErrorCode.networkError || PurchasesErrorCode.offlineConnectionError =>
          getIt<S>().checkConnection,
        PurchasesErrorCode.purchaseNotAllowedError => getIt<S>().purchasesNotAllowed,
        PurchasesErrorCode.productAlreadyPurchasedError => getIt<S>().alreadySubscribed,
        PurchasesErrorCode.storeProblemError => getIt<S>().storeProblem,
        _ => e.message ?? code.name,
      };

  Future<void> _alert(BuildContext context, String title, String message) =>
      showOkAlertDialog(context: context, title: title, message: message, barrierDismissible: false);

  void _reportUnavailable(String code, String? message) {
    debugPrint('Paywall unavailable: $code $message');
    unawaited(Analytics.event('paywall_unavailable', {'code': code, 'message': ?message}));
  }

  /// Developer's own sales push (same endpoint as sssurf): a new purchase
  /// only, not a restore. "KR | iOS 26.1 | iPhone17,1 | yearly". Never fails
  /// the purchase.
  static const _salesPushEndpoint = 'https://publishsalespush-j45bwg4s5q-uc.a.run.app';

  Future<void> _publishSalesPush(String product) async {
    try {
      final country = Platform.localeName.split(RegExp('[_-]')).skip(1).firstOrNull;
      final client = HttpClient()..connectionTimeout = const Duration(seconds: 10);
      final request = await client.postUrl(Uri.parse(_salesPushEndpoint));
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode({
        'title': Strings.appTitle,
        'content': '$country | ${await _deviceInfo()} | ${product.split(':').first}',
      }));
      await (await request.close()).drain<void>();
      client.close();
    } catch (e) {
      debugPrint('sales push failed: $e');
    }
  }

  static Future<String> _deviceInfo() async {
    final info = DeviceInfoPlugin();
    if (Platform.isIOS) {
      final ios = await info.iosInfo;
      return 'iOS ${ios.systemVersion} | ${ios.utsname.machine}';
    }
    if (Platform.isAndroid) {
      final android = await info.androidInfo;
      return 'AOS ${android.version.sdkInt} | ${android.model}';
    }
    return 'unknown';
  }
}
