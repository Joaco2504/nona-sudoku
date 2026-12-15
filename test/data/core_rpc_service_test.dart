import 'dart:async';

import 'package:nona_sudoku/data/models/core_models.dart';
import 'package:nona_sudoku/data/services/core_rpc_service.dart';
import 'package:test/test.dart';

class _FakeCoreGateway implements CoreRpcGateway {
  int recordCalls = 0;
  int bannerCalls = 0;
  int trackCalls = 0;

  Map<String, dynamic>? nextRecordResponse;
  Object? errorToThrow;
  Map<String, dynamic>? membershipRow;

  @override
  Future<Map<String, dynamic>?> callRecordActivity({
    required String appId,
    String? localityId,
    required String appVersion,
  }) async {
    recordCalls++;
    if (errorToThrow != null) throw errorToThrow!;
    return nextRecordResponse;
  }

  @override
  Future<List<Map<String, dynamic>>> callGetActiveBanner({
    required String appId,
    String? localityId,
    required String placement,
  }) async {
    bannerCalls++;
    return const <Map<String, dynamic>>[];
  }

  @override
  Future<void> callTrackAdEvent({
    required String campaignId,
    required String appId,
    required String eventType,
  }) async {
    trackCalls++;
  }

  @override
  Future<Map<String, dynamic>?> fetchMembershipRow({
    required String userId,
    required String appId,
  }) async {
    return membershipRow;
  }
}

void main() {
  group('CoreRpcService', () {
    late _FakeCoreGateway gateway;
    late DateTime currentNow;
    late CoreRpcService service;

    setUp(() {
      gateway = _FakeCoreGateway();
      currentNow = DateTime(2026, 12, 15, 10, 0);
      service = CoreRpcService(
        gateway: gateway,
        clock: () => currentNow,
      );
    });

    test('aplica throttle estricto de 15 minutos en memoria', () async {
      gateway.nextRecordResponse = <String, dynamic>{
        'ok': true,
        'app_status': 'active',
        'min_version': '1.0.0',
        'global_status': 'active',
        'membership_status': 'active',
        'subscription_tier': 'free',
      };

      final first = await service.recordActivity(appVersion: '1.0.0');
      expect(first.gateStatus, equals(AppGateStatus.allowed));
      expect(first.wasThrottled, isFalse);
      expect(gateway.recordCalls, equals(1));

      // A los 5 minutos debe throttlear sin llamar al servidor
      currentNow = currentNow.add(const Duration(minutes: 5));
      final at5m = await service.recordActivity(appVersion: '1.0.0');
      expect(at5m.wasThrottled, isTrue);
      expect(gateway.recordCalls, equals(1));

      // A los 14m 59s sigue throttled
      currentNow = currentNow.add(const Duration(minutes: 9, seconds: 59));
      final at14m59 = await service.recordActivity(appVersion: '1.0.0');
      expect(at14m59.wasThrottled, isTrue);
      expect(gateway.recordCalls, equals(1));

      // A los 15 minutos exactos vuelve a consultar
      currentNow = currentNow.add(const Duration(seconds: 1));
      final at15m = await service.recordActivity(appVersion: '1.0.0');
      expect(at15m.wasThrottled, isFalse);
      expect(gateway.recordCalls, equals(2));

      // force: true ignora throttle
      final forced = await service.recordActivity(
        appVersion: '1.0.0',
        force: true,
      );
      expect(forced.wasThrottled, isFalse);
      expect(gateway.recordCalls, equals(3));
    });

    test('evalúa en orden app_status, min_version, global_status y membership_status', () {
      expect(
        service
            .evaluateResponse(
              response: {
                'app_status': 'maintenance',
                'min_version': '2.0.0',
                'global_status': 'banned',
              },
              installedVersion: '1.0.0',
            )
            .gateStatus,
        equals(AppGateStatus.maintenance),
      );

      expect(
        service
            .evaluateResponse(
              response: {
                'app_status': 'disabled',
                'min_version': '2.0.0',
              },
              installedVersion: '1.0.0',
            )
            .gateStatus,
        equals(AppGateStatus.disabled),
      );

      expect(
        service
            .evaluateResponse(
              response: {
                'app_status': 'active',
                'min_version': '1.2.0',
                'global_status': 'banned',
              },
              installedVersion: '1.1.9',
            )
            .gateStatus,
        equals(AppGateStatus.updateRequired),
      );

      expect(
        service
            .evaluateResponse(
              response: {
                'app_status': 'active',
                'min_version': '1.0.0',
                'global_status': 'banned',
                'membership_status': 'active',
              },
              installedVersion: '1.0.0+5',
            )
            .gateStatus,
        equals(AppGateStatus.banned),
      );

      expect(
        service
            .evaluateResponse(
              response: {
                'app_status': 'active',
                'min_version': '1.0.0',
                'global_status': 'active',
                'membership_status': 'suspended',
              },
              installedVersion: '1.0.0',
            )
            .gateStatus,
        equals(AppGateStatus.suspended),
      );
    });

    test('tolera fallos de red/timeout devolviendo offlineAllowed sin bloquear', () async {
      gateway.errorToThrow = TimeoutException('offline');

      final res = await service.recordActivity(appVersion: '1.0.0');
      expect(res.gateStatus, equals(AppGateStatus.offlineAllowed));
      expect(res.wasOfflineFallback, isTrue);
      expect(res.isBlocked, isFalse);

      // Como falló, no debe consumir la ventana de throttle cuando vuelva la red
      gateway.errorToThrow = null;
      gateway.nextRecordResponse = {
        'ok': true,
        'app_status': 'active',
        'min_version': '1.0.0',
        'global_status': 'active',
        'membership_status': 'active',
      };
      final recovered = await service.recordActivity(appVersion: '1.0.0');
      expect(recovered.gateStatus, equals(AppGateStatus.allowed));
      expect(gateway.recordCalls, equals(2));
    });

    test('consulta subscription_tier y expiración de core.app_memberships', () async {
      gateway.membershipRow = {
        'subscription_tier': 'no_ads',
        'subscription_expires_at': '2026-12-20T00:00:00Z',
      };
      final active = await service.fetchSubscriptionEntitlement('u-1');
      expect(active, isNotNull);
      expect(active!.isAdFreeAt(DateTime.utc(2026, 12, 15)), isTrue);
      expect(active.isAdFreeAt(DateTime.utc(2026, 12, 25)), isFalse);

      gateway.membershipRow = {
        'subscription_tier': 'premium',
        'subscription_expires_at': null,
      };
      final lifetime = await service.fetchSubscriptionEntitlement('u-1');
      expect(lifetime!.isAdFreeAt(DateTime.utc(2026, 12, 25)), isTrue);
    });
  });
}
