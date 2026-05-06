import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'package:torch_toggle_plugin/torch_toggle_plugin_method_channel.dart';

abstract class TorchTogglePluginPlatform extends PlatformInterface {
  /// Constructs a TorchTogglePluginPlatform.
  TorchTogglePluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static TorchTogglePluginPlatform _instance = MethodChannelTorchTogglePlugin();

  /// The default instance of [TorchTogglePluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelTorchTogglePlugin].
  static TorchTogglePluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [TorchTogglePluginPlatform] when
  /// they register themselves.
  static set instance(TorchTogglePluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
