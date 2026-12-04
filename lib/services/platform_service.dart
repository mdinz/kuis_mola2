import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Service untuk integrasi platform menggunakan MethodChannel dengan fallback aman.
class PlatformService {
  static const MethodChannel _channel = MethodChannel('kuis_mola2/platform');

  /// Mengambil informasi platform perangkat melalui MethodChannel jika tersedia.
  Future<String> getPlatformInfo() async {
    try {
      final result = await _channel.invokeMethod<String>('getPlatformVersion');
      if (result != null && result.isNotEmpty) {
        return result;
      }
    } on MissingPluginException {
      developer.log(
        'MethodChannel tidak tersedia pada platform ini, menggunakan fallback.',
        name: 'PlatformService',
      );
    } catch (e) {
      developer.log(
        'Gagal membaca platform channel: $e',
        name: 'PlatformService',
        error: e,
      );
    }

    return kIsWeb ? 'Web' : defaultTargetPlatform.name;
  }
}
