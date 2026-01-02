import 'my_plugin_platform_interface.dart';

class MyPlugin {
  Future<String?> getPlatformVersion() {
    return MyPluginPlatform.instance.getPlatformVersion();
  }

  Future<void> setMessage(String message) async {
    return MyPluginPlatform.instance.setMessage(message);
  }

  Future<String?> getMessage() async {
    return MyPluginPlatform.instance.getMessage();
  }
}
