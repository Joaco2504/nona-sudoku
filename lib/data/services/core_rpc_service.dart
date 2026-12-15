import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_env.dart';
import '../models/core_models.dart';
import 'semver_comparator.dart';

/// Abstracción del acceso a RPCs y lecturas autorizadas del esquema `core`.
abstract interface class CoreRpcGateway {
  Future<Map<String, dynamic>?> callRecordActivity({
    required String appId,
    String? localityId,
    required String appVersion,
  });

  Future<List<Map<String, dynamic>>> callGetActiveBanner({
    required String appId,
    String? localityId,
    required String placement,
  });

  Future<void> callTrackAdEvent({
    required String campaignId,
    required String appId,
    required String eventType,
  });

  Future<Map<String, dynamic>?> fetchMembershipRow({
    required String userId,
    required String appId,
  });
}

/// Implementación real sobre `SupabaseClient`.
/// Nunca escribe directamente sobre tablas administrativas de `core`.
class SupabaseCoreRpcGateway implements CoreRpcGateway {
  const SupabaseCoreRpcGateway(this._client);

  final SupabaseClient _client;

  @override
  Future<Map<String, dynamic>?> callRecordActivity({
    required String appId,
    String? localityId,
    required String appVersion,
  }) async {
    final dynamic raw = await _client.schema(SupabaseEnv.coreSchema).rpc<dynamic>(
      'record_activity',
      params: <String, dynamic>{
        'p_app_id': appId,
        'p_locality_id': localityId,
        'p_app_version': appVersion,
      },
    );
    return _asStringMap(raw);
  }

  @override
  Future<List<Map<String, dynamic>>> callGetActiveBanner({
    required String appId,
    String? localityId,
    required String placement,
  }) async {
    final dynamic raw = await _client.schema(SupabaseEnv.coreSchema).rpc<dynamic>(
      'get_active_banner',
      params: <String, dynamic>{
        'p_app_id': appId,
        'p_locality_id': localityId,
        'p_placement': placement,
      },
    );
    if (raw is List) {
      return [
        for (final item in raw)
          if (_asStringMap(item) != null) _asStringMap(item)!,
      ];
    }
    final single = _asStringMap(raw);
    return single != null ? [single] : const <Map<String, dynamic>>[];
  }

  @override
  Future<void> callTrackAdEvent({
    required String campaignId,
    required String appId,
    required String eventType,
  }) async {
    await _client.schema(SupabaseEnv.coreSchema).rpc<dynamic>(
      'track_ad_event',
      params: <String, dynamic>{
        'p_campaign_id': campaignId,
        'p_app_id': appId,
        'p_event_type': eventType,
      },
    );
  }

  @override
  Future<Map<String, dynamic>?> fetchMembershipRow({
    required String userId,
    required String appId,
  }) async {
    final dynamic raw = await _client
        .schema(SupabaseEnv.coreSchema)
        .from('app_memberships')
        .select('subscription_tier, subscription_expires_at')
        .eq('user_id', userId)
        .eq('app_id', appId)
        .maybeSingle();
    return _asStringMap(raw);
  }

  static Map<String, dynamic>? _asStringMap(Object? raw) {
    if (raw is Map<String, dynamic>) return raw;
    if (raw is Map) {
      return raw.map((k, v) => MapEntry('$k', v));
    }
    return null;
  }
}

/// Servicio cliente para los RPCs obligatorios de `core` con throttle de 15 min
/// y tolerancia total a modo offline.
class CoreRpcService {
  CoreRpcService({
    required this._gateway,
    DateTime Function()? clock,
    this._throttleDuration = const Duration(minutes: 15),
    this._rpcTimeout = const Duration(seconds: 6),
  })  : _clock = clock ?? DateTime.now;

  final CoreRpcGateway _gateway;
  final DateTime Function() _clock;
  final Duration _throttleDuration;
  final Duration _rpcTimeout;

  DateTime? _lastSuccessfulCallAt;
  CoreActivityDecision? _lastDecision;

  void resetThrottle() {
    _lastSuccessfulCallAt = null;
    _lastDecision = null;
  }

  /// Ejecuta `core.record_activity` respetando un throttle estricto de 15 minutos en memoria.
  /// En fallos de red o timeout retorna `offlineAllowed` sin bloquear el juego offline.
  Future<CoreActivityDecision> recordActivity({
    required String appVersion,
    bool force = false,
  }) async {
    final now = _clock();
    final lastAt = _lastSuccessfulCallAt;
    final cached = _lastDecision;

    if (!force &&
        lastAt != null &&
        cached != null &&
        !cached.wasOfflineFallback &&
        now.difference(lastAt) < _throttleDuration) {
      return cached.copyWith(wasThrottled: true);
    }

    try {
      final response = await _gateway
          .callRecordActivity(
            appId: SupabaseEnv.appId,
            localityId: null,
            appVersion: appVersion,
          )
          .timeout(_rpcTimeout);

      if (response == null || response['ok'] != true) {
        return const CoreActivityDecision.offlineFallback();
      }

      final decision = evaluateResponse(
        response: response,
        installedVersion: appVersion,
      );
      _lastSuccessfulCallAt = now;
      _lastDecision = decision;
      return decision;
    } catch (_) {
      return const CoreActivityDecision.offlineFallback();
    }
  }

  /// Evalúa en orden: `app_status`, `min_version`, `global_status` y `membership_status`.
  CoreActivityDecision evaluateResponse({
    required Map<String, dynamic> response,
    required String installedVersion,
  }) {
    final appStatus = response['app_status'] as String?;
    final minVersion = response['min_version'] as String?;
    final maintenanceMsg = response['maintenance_message'] as String?;
    final globalStatus = response['global_status'] as String?;
    final membershipStatus = response['membership_status'] as String?;
    final subscriptionTier =
        (response['subscription_tier'] as String?) ?? 'free';

    final AppGateStatus gateStatus;
    if (appStatus == 'maintenance') {
      gateStatus = AppGateStatus.maintenance;
    } else if (appStatus == 'disabled') {
      gateStatus = AppGateStatus.disabled;
    } else if (minVersion != null &&
        minVersion.trim().isNotEmpty &&
        compareSemver(installedVersion, minVersion) < 0) {
      gateStatus = AppGateStatus.updateRequired;
    } else if (globalStatus == 'banned') {
      gateStatus = AppGateStatus.banned;
    } else if (membershipStatus == 'suspended') {
      gateStatus = AppGateStatus.suspended;
    } else if (membershipStatus == 'pending_verification') {
      gateStatus = AppGateStatus.pendingVerification;
    } else {
      gateStatus = AppGateStatus.allowed;
    }

    return CoreActivityDecision(
      gateStatus: gateStatus,
      appStatus: appStatus,
      minVersion: minVersion,
      maintenanceMessage: maintenanceMsg,
      globalStatus: globalStatus,
      membershipStatus: membershipStatus,
      subscriptionTier: subscriptionTier,
    );
  }

  /// Obtiene banner propio activo para pantalla Inicio (`home_banner`), tolerante a offline.
  Future<ActiveBanner?> getActiveBanner({
    String placement = 'home_banner',
  }) async {
    try {
      final rows = await _gateway
          .callGetActiveBanner(
            appId: SupabaseEnv.appId,
            localityId: null,
            placement: placement,
          )
          .timeout(_rpcTimeout);
      if (rows.isEmpty) return null;
      return ActiveBanner.fromJson(rows.first);
    } catch (_) {
      return null;
    }
  }

  /// Registra evento `'impression'` o `'click'` vía `core.track_ad_event`.
  Future<void> trackAdEvent({
    required String campaignId,
    required String eventType,
  }) async {
    if (eventType != 'impression' && eventType != 'click') return;
    if (campaignId.trim().isEmpty) return;
    try {
      await _gateway
          .callTrackAdEvent(
            campaignId: campaignId,
            appId: SupabaseEnv.appId,
            eventType: eventType,
          )
          .timeout(_rpcTimeout);
    } catch (_) {
      // Tolerante a offline
    }
  }

  /// Consulta `subscription_tier` y `subscription_expires_at` en `core.app_memberships` (solo SELECT propio).
  Future<SubscriptionEntitlement?> fetchSubscriptionEntitlement(
    String userId,
  ) async {
    try {
      final row = await _gateway
          .fetchMembershipRow(userId: userId, appId: SupabaseEnv.appId)
          .timeout(_rpcTimeout);
      if (row == null) return null;
      return SubscriptionEntitlement.fromMap(row);
    } catch (_) {
      return null;
    }
  }
}
