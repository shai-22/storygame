import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';

class CalculatorWindow extends OSWindow {
  String display = "";
  Sprite? _innerFrame;
  Sprite? _btnSprite;

  CalculatorWindow() : super(title: "Calculator", size: Vector2(250, 350));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _innerFrame = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Inner_Frame.png'));
    _btnSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
  }

  @override
  void renderContent(Canvas canvas) {
    _innerFrame?.render(canvas, position: Vector2(10, 40), size: Vector2(size.x - 20, 40));
    final tp = TextPainter(
      text: TextSpan(text: display, style: const TextStyle(color: Colors.black, fontSize: 20, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(size.x - tp.width - 20, 50));

    for (int i = 0; i < 10; i++) {
      int r = i ~/ 3;
      int c = i % 3;
      Vector2 pos = Vector2(20 + c * 50, 100 + r * 50);
      _btnSprite?.render(canvas, position: pos, size: Vector2(40, 40));
      final tpi = TextPainter(
        text: TextSpan(text: "$i", style: const TextStyle(color: Colors.black, fontSize: 14, fontFamily: 'RetroFont')),
        textDirection: TextDirection.ltr,
      );
      tpi.layout();
      tpi.paint(canvas, Offset(pos.x + (40 - tpi.width) / 2, pos.y + 10));
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final localTap = event.canvasPosition - position;
    for (int i = 0; i < 10; i++) {
      int r = i ~/ 3;
      int c = i % 3;
      if (localTap.x > 20 + c * 50 && localTap.x < 60 + c * 50 && localTap.y > 100 + r * 50 && localTap.y < 140 + r * 50) {
        display += "$i";
        if (display.length >= 5) {
          game.completeTask();
          removeFromParent();
        }
        return;
      }
    }
  }
}
