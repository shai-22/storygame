import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game/employee_game.dart';

class GuideComponent extends PositionComponent with HasGameReference<Employee404Game> {
  @override
  void render(Canvas canvas) {
    String instruction = "";
    if (game.tasksCompleted < 3) {
      instruction = "Task: Complete morning work (${game.tasksCompleted}/3). Open Notes, Archiving, or Calc.";
    } else if (!game.isNight) {
      instruction = "Tasks complete. Night shift begins...";
    } else if (game.act == 0) {
      instruction = "Overtime: Use 'Forum' to check recent threads.";
    } else if (game.act == 1) {
      instruction = "Something changed. Search 'Daniel Navarro' in Database.";
    } else if (game.act == 2) {
      instruction = "Anomalies found. Check 'Logs' for unauthorized patterns.";
    } else if (game.act == 3) {
      instruction = "System resistance high. Force open 'CORE' to finish.";
    }

    final tp = TextPainter(
      text: TextSpan(
        text: instruction,
        style: const TextStyle(color: Colors.yellow, fontSize: 13, fontFamily: 'RetroFont', fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: game.size.x - 40);
    tp.paint(canvas, const Offset(20, 20));
  }
}
