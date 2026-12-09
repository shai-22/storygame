import 'package:flutter/material.dart';
import 'os_window.dart';

class LogsWindow extends OSWindow {
  LogsWindow() : super(title: "Kernel Logs");

  @override
  void renderContent(Canvas canvas) {
    final tp = TextPainter(
      text: const TextSpan(
        text: "09:00 - User Logged In\n09:15 - Flag: Unauthorized Query\n09:30 - Sanitizing sector 404...",
        style: TextStyle(color: Colors.black, fontSize: 12, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, const Offset(20, 50));
    game.triggerAct3();
    game.triggerAct4();
  }
}
