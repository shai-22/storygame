import 'package:flutter/material.dart';
import 'os_window.dart';

class SecretDiaryWindow extends OSWindow {
  SecretDiaryWindow() : super(title: "Diary_Backup_0427.txt", size: Vector2(400, 300));

  @override
  void renderContent(Canvas canvas) {
    final tp = TextPainter(
      text: const TextSpan(
        text: "[11:59 PM] - He wasn't supposed to be here.\n\nI saw him in the reflection of the monitor.\nBut when I turned around...\n\nProject 404 is not an archive.\nIt's a cage.",
        style: TextStyle(color: Colors.black, fontSize: 13, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: size.x - 40);
    tp.paint(canvas, const Offset(20, 50));
  }

  @override
  void onRemove() {
    super.onRemove();
    game.showContinuePrompt();
  }
}
