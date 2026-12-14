// lib/gamepad/gamepad_bridge.dart
import 'package:flutter/services.dart' show rootBundle;
import 'package:webview_flutter/webview_flutter.dart';

/// Injects the in-page gamepad polling script into the current WebView.
/// No external package needed -- uses navigator.getGamepads() in-page.
class GamepadBridge {
  final WebViewController controller;
  static String? _jsCache;

  GamepadBridge(this.controller);

  /// Idempotent -- JS side guards with window.__duniamuGamepad.
  Future<void> inject() async {
    _jsCache ??= await rootBundle.loadString('assets/gamepad_bridge.js');
    try {
      await controller.runJavaScript(_jsCache!);
    } catch (e) {
      // ignore: avoid_print
      print('[GamepadBridge] inject failed: $e');
    }
  }
}
