import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:torch_toggle_plugin/torch_toggle_plugin.dart';
import 'package:torch_toggle_plugin/torch_toggle_plugin_method_channel.dart';
import 'package:torch_toggle_plugin/torch_toggle_plugin_platform_interface.dart';

class MockTorchTogglePluginPlatform
    with MockPlatformInterfaceMixin
    implements TorchTogglePluginPlatform {
  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final initialPlatform = TorchTogglePluginPlatform.instance;

  test('$MethodChannelTorchTogglePlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelTorchTogglePlugin>());
  });

  test('getPlatformVersion', () async {
    final torchTogglePlugin = TorchTogglePlugin();
    final fakePlatform = MockTorchTogglePluginPlatform();
    TorchTogglePluginPlatform.instance = fakePlatform;

    expect(await torchTogglePlugin.getPlatformVersion(), '42');
  });
}
