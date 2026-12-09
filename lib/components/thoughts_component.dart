import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game/employee_game.dart';

class ThoughtsComponent extends PositionComponent with HasGameReference<Employee404Game> {
  @override
  void render(Canvas canvas) {
    if (game.currentThoughts.isNotEmpty) {
      final tp = TextPainter(
        text: TextSpan(
          text: game.currentThoughts,
          style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'RetroFont', fontStyle: FontStyle.italic),
        ),
        textDirection: TextDirection.ltr,
      );
      tp.layout(maxWidth: 200);
      tp.paint(canvas, Offset(game.size.x - 220, game.size.y - 120));
    }
  }
}
