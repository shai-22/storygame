import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';

class FamiliarPictureWindow extends OSWindow {
  FamiliarPictureWindow() : super(title: "IMG_0042.jpg", size: Vector2(400, 350));

  @override
  void renderContent(Canvas canvas) {
    if (game.images.containsKey('assets/images/abandoned_office.png')) {
      final img = game.images.fromCache('assets/images/abandoned_office.png');
      Sprite(img).render(canvas, position: Vector2(10, 40), size: Vector2(size.x - 20, size.y - 100));
    } else {
      canvas.drawRect(Rect.fromLTWH(10, 40, size.x - 20, size.y - 100), Paint()..color = Colors.black);
      final tp = TextPainter(
        text: const TextSpan(text: "[IMAGE NOT FOUND]", style: TextStyle(color: Colors.red, fontSize: 10)),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset((size.x - tp.width) / 2, size.y / 2));
    }

    final tp = TextPainter(
      text: const TextSpan(text: "Is this familiar to you?", style: TextStyle(color: Colors.black, fontSize: 14, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset((size.x - tp.width) / 2, size.y - 45));
  }
}
