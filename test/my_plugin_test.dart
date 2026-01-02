import 'package:flutter_test/flutter_test.dart';
import 'package:my_plugin/my_plugin.dart';
import 'package:my_plugin/my_plugin_platform_interface.dart';
import 'package:my_plugin/my_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockMyPluginPlatform
    with MockPlatformInterfaceMixin
    implements MyPluginPlatform {

  String? _message;

  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<void> setMessage(String message) async {
    _message = message;
  }

  @override
  Future<String?> getMessage() async {
    return _message;
  }
}

void main() {
  final MyPluginPlatform initialPlatform = MyPluginPlatform.instance;

  test('$MethodChannelMyPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelMyPlugin>());
  });

  test('getPlatformVersion', () async {
    MyPlugin myPlugin = MyPlugin();
    MockMyPluginPlatform fakePlatform = MockMyPluginPlatform();
    MyPluginPlatform.instance = fakePlatform;

    expect(await myPlugin.getPlatformVersion(), '42');
  });

  test('setMessage and getMessage', () async {
    MyPlugin myPlugin = MyPlugin();
    MockMyPluginPlatform fakePlatform = MockMyPluginPlatform();
    MyPluginPlatform.instance = fakePlatform;

    await myPlugin.setMessage('Hello Test');
    expect(await myPlugin.getMessage(), 'Hello Test');
  });
}
