import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';

class DocumentWindow extends OSWindow {
  String targetText = "Project 404 Status: System is stable. No records missing.";
  String typedText = "";
  Sprite? _innerFrame;
  Sprite? _btnSprite;

  DocumentWindow() : super(title: "WordPad - Report.doc");

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _innerFrame = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Inner_Frame.png'));
    _btnSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
  }

  void handleKey(KeyEvent event) {
    // Only accept printable character inputs to avoid modifier key triggers
    if (event.character != null && event.character!.isNotEmpty && typedText.length < targetText.length) {
      typedText += targetText[typedText.length];
      game.playTyping();
    }
  }

  @override
  void renderContent(Canvas canvas) {
    _innerFrame?.render(canvas, position: Vector2(10, 40), size: Vector2(size.x - 20, size.y - 100));

    final tp = TextPainter(
      text: TextSpan(
        text: typedText + (typedText.length < targetText.length ? "_" : ""),
        style: const TextStyle(color: Colors.black, fontSize: 12, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: size.x - 40);
    tp.paint(canvas, const Offset(25, 55));

    final prompt = TextPainter(
      text: TextSpan(
        text: typedText.length >= targetText.length ? "PRESS SAVE" : "TYPE THE REPORT...",
        style: const TextStyle(color: Colors.blue, fontSize: 10, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    prompt.layout();
    prompt.paint(canvas, Offset(25, size.y - 50));

    _btnSprite?.render(canvas, position: Vector2(size.x - 110, size.y - 50), size: Vector2(100, 30));
    final btp = TextPainter(
      text: const TextSpan(text: "SAVE", style: TextStyle(color: Colors.black, fontSize: 11, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    btp.layout();
    btp.paint(canvas, Offset(size.x - 110 + (100 - btp.width) / 2, size.y - 42));
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final localTap = event.canvasPosition - position;
    if (localTap.y > size.y - 50 && localTap.x > size.x - 110 && typedText.length >= targetText.length) {
      game.completeTask();
      removeFromParent();
    }
  }
}
