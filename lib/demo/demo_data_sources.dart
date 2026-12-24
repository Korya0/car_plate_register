// Demo-only boundary fakes. Invented data only; no Firebase, secure storage or real client data.
import 'dart:async';
import 'dart:io';

import 'package:car_register/core/services/device_auth/local_auth_result.dart';
import 'package:car_register/core/services/device_auth/local_auth_service.dart';
import 'package:car_register/demo/preview_bridge.dart';
import 'package:car_register/features/access_control/data/data_sources/access_control_remote_data_source.dart';
import 'package:car_register/features/access_control/data/models/access_code_model.dart';
import 'package:car_register/features/home/data/data_sources/brochure_remote_data_source.dart';
import 'package:car_register/features/home/data/models/brochure_model.dart';

Future<void> _demoWait() =>
    Future<void>.delayed(const Duration(milliseconds: 450));

final class DemoAccessControlRemoteDataSource
    implements AccessControlRemoteDataSource {
  const DemoAccessControlRemoteDataSource();

  @override
  Future<AccessCodeModel?> getAccessCode(String code) async {
    final forced = PreviewBridge.instance.screenState.value;
    if (forced == 'loading') {
      return Future<void>.delayed(const Duration(days: 1)).then((_) => null);
    }
    if (forced == 'error' || forced == 'offline') {
      await _demoWait();
      throw TimeoutException('Demo network timeout');
    }
    await _demoWait();
    if (forced == 'empty') return null;

    final trimmed = code.trim().toUpperCase();
    if (trimmed == 'INVALID') return null;
    return AccessCodeModel(
      code: trimmed,
      isActive: trimmed != 'BLOCKED',
      label: 'كود تجريبي',
      createdAt: DateTime(2026, 1, 15),
    );
  }
}

final class DemoBrochureRemoteDataSource implements BrochureRemoteDataSource {
  DemoBrochureRemoteDataSource() {
    seed();
  }

  static const List<String> _sampleNumbers = [
    '007',
    '12',
    '0345',
    '1024',
    '88',
    '0067',
    '450',
    '9',
    '2310',
    '55',
  ];

  final List<BrochureModel> _items = [];

  void seed() {
    final now = DateTime.now();
    _items
      ..clear()
      ..addAll(
        List.generate(_sampleNumbers.length, (index) {
          final number = _sampleNumbers[index];
          return BrochureModel(
            id: number,
            number: number,
            createdAt: now.subtract(Duration(minutes: (index + 1) * 37)),
          );
        }),
      );
  }

  @override
  Future<List<BrochureModel>> getBrochures({required String accessCode}) async {
    final forced = PreviewBridge.instance.screenState.value;
    if (forced == 'loading') {
      return Future<void>.delayed(const Duration(days: 1)).then((_) => <BrochureModel>[]);
    }
    if (forced == 'error') {
      await _wait();
      throw TimeoutException('Demo network timeout');
    }
    if (forced == 'offline') {
      await _wait();
      throw const SocketException('Demo offline');
    }
    await _wait();
    if (forced == 'empty') return <BrochureModel>[];
    final sorted = List<BrochureModel>.from(_items)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  @override
  Future<BrochureModel> addBrochure({
    required String accessCode,
    required String number,
  }) async {
    await _wait();
    final model = BrochureModel(
      id: number,
      number: number,
      createdAt: DateTime.now(),
    );
    _items.removeWhere((item) => item.id == number);
    _items.add(model);
    return model;
  }

  @override
  Future<void> deleteBrochure({
    required String accessCode,
    required String id,
  }) async {
    await _wait();
    _items.removeWhere((item) => item.id == id);
  }

  @override
  Future<void> deleteManyBrochures({
    required String accessCode,
    required List<String> ids,
  }) async {
    await _wait();
    final set = ids.toSet();
    _items.removeWhere((item) => set.contains(item.id));
  }

  Future<void> _wait() => _demoWait();
}

final class DemoLocalAuthService implements LocalAuthService {
  const DemoLocalAuthService();

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<LocalAuthResult> authenticate({required String reason}) async {
    final ok = await PreviewBridge.instance.ask('biometric');
    return ok ? LocalAuthResult.success : LocalAuthResult.cancelled;
  }
}
