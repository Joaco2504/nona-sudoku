import '../config/supabase_env.dart';

/// Estado de acceso resuelto tras consultar `core.record_activity`.
enum AppGateStatus {
  allowed,
  maintenance,
  disabled,
  updateRequired,
  banned,
  suspended,
  pendingVerification,
  offlineAllowed,
}

/// Resultado de evaluar `core.record_activity` (con soporte de throttle y modo offline).
class CoreActivityDecision {
  const CoreActivityDecision({
    required this.gateStatus,
    this.appStatus,
    this.minVersion,
    this.maintenanceMessage,
    this.globalStatus,
    this.membershipStatus,
    this.subscriptionTier = 'free',
    this.wasThrottled = false,
    this.wasOfflineFallback = false,
  });

  const CoreActivityDecision.offlineFallback()
      : gateStatus = AppGateStatus.offlineAllowed,
        appStatus = null,
        minVersion = null,
        maintenanceMessage = null,
        globalStatus = null,
        membershipStatus = null,
        subscriptionTier = 'free',
        wasThrottled = false,
        wasOfflineFallback = true;

  final AppGateStatus gateStatus;
  final String? appStatus;
  final String? minVersion;
  final String? maintenanceMessage;
  final String? globalStatus;
  final String? membershipStatus;
  final String subscriptionTier;
  final bool wasThrottled;
  final bool wasOfflineFallback;

  bool get isBlocked =>
      gateStatus == AppGateStatus.maintenance ||
      gateStatus == AppGateStatus.disabled ||
      gateStatus == AppGateStatus.updateRequired ||
      gateStatus == AppGateStatus.banned ||
      gateStatus == AppGateStatus.suspended;

  CoreActivityDecision copyWith({bool? wasThrottled}) {
    return CoreActivityDecision(
      gateStatus: gateStatus,
      appStatus: appStatus,
      minVersion: minVersion,
      maintenanceMessage: maintenanceMessage,
      globalStatus: globalStatus,
      membershipStatus: membershipStatus,
      subscriptionTier: subscriptionTier,
      wasThrottled: wasThrottled ?? this.wasThrottled,
      wasOfflineFallback: wasOfflineFallback,
    );
  }
}

/// Banner propio activo retornado por `core.get_active_banner`.
class ActiveBanner {
  const ActiveBanner({
    required this.campaignId,
    required this.title,
    required this.imageUrl,
    required this.actionType,
    this.actionValue,
    this.isHouseAd = false,
  });

  final String campaignId;
  final String title;
  final String imageUrl;
  final String actionType;
  final String? actionValue;
  final bool isHouseAd;

  factory ActiveBanner.fromJson(Map<String, dynamic> json) {
    return ActiveBanner(
      campaignId: '${json['campaign_id'] ?? ''}',
      title: '${json['title'] ?? ''}',
      imageUrl: '${json['image_url'] ?? ''}',
      actionType: '${json['action_type'] ?? 'none'}',
      actionValue: json['action_value'] as String?,
      isHouseAd: json['is_house_ad'] == true,
    );
  }
}

/// Derecho de suscripción leído desde `core.app_memberships`.
class SubscriptionEntitlement {
  const SubscriptionEntitlement({
    required this.tier,
    this.expiresAt,
  });

  final String tier;
  final DateTime? expiresAt;

  bool isAdFreeAt(DateTime now) {
    if (tier != 'no_ads' && tier != 'premium') return false;
    final exp = expiresAt;
    if (exp == null) return true;
    return exp.isAfter(now);
  }

  factory SubscriptionEntitlement.fromMap(Map<String, dynamic> map) {
    final rawTier = map['subscription_tier'];
    final rawExp = map['subscription_expires_at'];
    return SubscriptionEntitlement(
      tier: rawTier is String && rawTier.isNotEmpty ? rawTier : 'free',
      expiresAt: rawExp is String ? DateTime.tryParse(rawExp) : null,
    );
  }
}

enum AuthProviderType {
  guest,
  email,
  google,
}

/// Estado actual de identidad y `accountScope` para aislar la caché local en Drift.
class AuthAccountState {
  const AuthAccountState({
    required this.provider,
    this.userId,
    this.email,
  });

  const AuthAccountState.guest()
      : provider = AuthProviderType.guest,
        userId = null,
        email = null;

  final AuthProviderType provider;
  final String? userId;
  final String? email;

  bool get isAuthenticated => userId != null && userId!.isNotEmpty;

  String get accountScope =>
      isAuthenticated ? userId! : SupabaseEnv.guestAccountScope;
}
