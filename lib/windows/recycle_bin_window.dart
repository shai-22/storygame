import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';
import '../components/popup_notification.dart';

class RecycleBinWindow extends OSWindow {
  RecycleBinWindow() : super(title: "Recycle Bin", size: Vector2(300, 400));

  @override
  void renderContent(Canvas canvas) {
    final files = [
      "README_FIRST.txt",
      "Draft_Resignation.doc",
      "Daniel_Photo.jpg (CORRUPTED)",
    ];

    for (int i = 0; i < files.length; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: files[i],
          style: const TextStyle(color: Colors.black, fontSize: 12, fontFamily: 'RetroFont'),
        ),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset(20, 50 + i * 30));
    }

    if (game.act >= 2) {
      final btn = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
      btn.render(canvas, position: Vector2(20, 300), size: Vector2(150, 40));
      final btp = TextPainter(
        text: const TextSpan(text: "RESTORE ALL", style: TextStyle(color: Colors.black, fontSize: 11, fontFamily: 'RetroFont')),
        textDirection: TextDirection.ltr,
      );
      btp.layout();
      btp.paint(canvas, Offset(20 + (150 - btp.width) / 2, 312));
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final localTap = event.canvasPosition - position;
    if (game.act >= 2 && localTap.y > 300 && localTap.y < 340) {
      game.add(PopupNotification("ERROR: File 'Daniel_Photo.jpg' is currently being edited by SYSTEM. Access Denied."));
    }
  }
}
