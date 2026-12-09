import 'package:flutter/material.dart';
import 'os_window.dart';

class ScaryNoteWindow extends OSWindow {
  ScaryNoteWindow() : super(title: "README.txt", size: Vector2(350, 150));

  @override
  void renderContent(Canvas canvas) {
    final tp = TextPainter(
      text: const TextSpan(
        text: "There's no one behind you.",
        style: TextStyle(color: Colors.red, fontSize: 16, fontFamily: 'RetroFont', fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset((size.x - tp.width) / 2, 60));
  }

  @override
  void onRemove() {
    super.onRemove();
    game.finishGameSequence();
  }
}
