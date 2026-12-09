import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game/employee_game.dart';

class TaskbarComponent extends PositionComponent with HasGameReference<Employee404Game> {
  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    position = Vector2(0, size.y - 40);
    this.size = Vector2(size.x, 40);
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(size.toRect(), Paint()..color = const Color(0xFFC0C0C0));
    canvas.drawLine(Offset.zero, Offset(size.x, 0), Paint()..color = Colors.white..strokeWidth = 2);

    final startTp = TextPainter(
      text: const TextSpan(text: "Start", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    startTp.layout();
    startTp.paint(canvas, const Offset(15, 12));

    String timeStr = game.isNight ? "11:58 PM" : "09:42 AM";
    final clockTp = TextPainter(
      text: TextSpan(text: timeStr, style: const TextStyle(color: Colors.black, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    clockTp.layout();
    clockTp.paint(canvas, Offset(size.x - clockTp.width - 15, 12));
  }
}
