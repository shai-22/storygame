import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';

class CoreWindow extends OSWindow {
  Sprite? _btnSprite;

  CoreWindow() : super(title: "CORE_TERMINAL");

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _btnSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
  }

  @override
  void renderContent(Canvas canvas) {
    final tp = TextPainter(
      text: const TextSpan(
        text: "Integration Status: PENDING\nObserver detected.\nAccept Integration?",
        style: TextStyle(color: Colors.black, fontSize: 14, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, const Offset(20, 50));
    _btnSprite?.render(canvas, position: Vector2(20, 200), size: Vector2(100, 30));
    final btp = TextPainter(
      text: const TextSpan(text: "ACCEPT", style: TextStyle(color: Colors.black, fontSize: 11, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    btp.layout();
    btp.paint(canvas, Offset(20 + (100 - btp.width) / 2, 208));
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final localTap = event.canvasPosition - position;
    if (localTap.y > 200 && localTap.y < 230) {
      game.finishGame(true);
    }
  }
}
