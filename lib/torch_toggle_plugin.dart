import 'dart:io' show Platform;

import 'package:flutter/services.dart';

import 'package:torch_toggle_plugin/torch_toggle_plugin_platform_interface.dart';

class TorchTogglePlugin {
  static const MethodChannel _channel = MethodChannel('torch_toggle_plugin');

  Future<String?> getPlatformVersion() {
    return TorchTogglePluginPlatform.instance.getPlatformVersion();
  }

  /// Toggles the device torch (camera flash) on Android.
  ///
  /// Returns the new torch state: `true` if enabled, `false` otherwise.
  ///
  /// Native torch logic is implemented only for Android.
  static Future<bool> onLight() async {
    if (!Platform.isAndroid) {
      throw PlatformException(
        code: 'unsupported_platform',
        message: 'Torch is supported only on Android.',
      );
    }

    final result = await _channel.invokeMethod<bool>('toggleTorch');
    return result ?? false;
  }
}
