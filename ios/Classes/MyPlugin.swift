import Flutter
import UIKit

public class MyPlugin: NSObject, FlutterPlugin {
  static var savedMessage = "Hello Plugin!"  // 기본값

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "my_plugin", binaryMessenger: registrar.messenger())
    let instance = MyPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    case "setMessage":
      if let args = call.arguments as? [String: Any], let message = args["message"] as? String {
        MyPlugin.savedMessage = message
        result(nil)
      } else {
        result(FlutterError(code: "INVALID_ARGS", message: "Missing message", details: nil))
      }
    case "getMessage":
      result(MyPlugin.savedMessage)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
