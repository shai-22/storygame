import 'package:flutter/material.dart';
import 'os_window.dart';

class DatabaseWindow extends OSWindow {
  DatabaseWindow() : super(title: "Employee Database");

  @override
  void renderContent(Canvas canvas) {
    final tp = TextPainter(
      text: TextSpan(
        text: "TOTAL RECORDS: ${game.employeeCount}\nSearch: [Daniel Navarro] -> NOT FOUND",
        style: const TextStyle(color: Colors.black, fontSize: 13, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: size.x - 40);
    tp.paint(canvas, const Offset(20, 50));
    game.triggerAct2();
  }
}
