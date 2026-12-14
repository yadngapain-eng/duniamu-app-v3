// lib/gamepad/game_engine_detector.dart
enum GameEngine {
  unityWebGL, godot, flashRuffle, flashPure, pixijs, phaser,
  cocos, layaair, gdevelop, html5Canvas, unknown
}

class GameEngineDetector {
  static GameEngine detect(String html) {
    final s = html.toLowerCase();
    if (s.contains('unitywebgl') || s.contains('unityloader')) return GameEngine.unityWebGL;
    if (s.contains('godot')) return GameEngine.godot;
    if (s.contains('ruffle')) return GameEngine.flashRuffle;
    if (s.contains('.swf')) return GameEngine.flashPure;
    if (s.contains('pixi')) return GameEngine.pixijs;
    if (s.contains('phaser')) return GameEngine.phaser;
    if (s.contains('cocos')) return GameEngine.cocos;
    if (s.contains('laya')) return GameEngine.layaair;
    if (s.contains('gdevelop')) return GameEngine.gdevelop;
    if (s.contains('canvas')) return GameEngine.html5Canvas;
    return GameEngine.unknown;
  }

  static String warningFor(GameEngine e) {
    switch (e) {
      case GameEngine.unityWebGL:
        return 'Game Unity WebGL butuh WebView modern. Jika layar putih, perangkat belum mendukung.';
      case GameEngine.flashRuffle:
        return 'Game Flash berjalan via Ruffle. Sebagian game AS3 mungkin tidak kompatibel.';
      case GameEngine.flashPure:
        return 'Game Flash AS3 mungkin tidak kompatibel dengan Ruffle mobile.';
      default:
        return '';
    }
  }
}
