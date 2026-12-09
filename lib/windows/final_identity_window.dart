import 'dart:async' as async;
import 'package:flutter/material.dart';
import 'os_window.dart';

class FinalIdentityWindow extends OSWindow {
  String opName = "";
  bool _bsodTriggered = false;

  FinalIdentityWindow() : super(title: "System Operator Status", size: Vector2(400, 250));

  @override
  void update(double dt) {
    super.update(dt);
    if (opName.length < "Alex Reyes".length) {
      opName = "Alex Reyes".substring(0, opName.length + 1);
      game.playTyping();
    } else if (!_bsodTriggered) {
      _bsodTriggered = true;
      async.Future.delayed(const Duration(seconds: 3), () {
        game.startBombardment();
      });
    }
  }

  @override
  void renderContent(Canvas canvas) {
    final tp = TextPainter(
      text: TextSpan(
        text: "PREVIOUS OPERATOR: $opName\nCURRENT STATUS: ASSIMILATED\n\nWELCOME TO THE DATABASE.",
        style: const TextStyle(color: Colors.black, fontSize: 14, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: size.x - 40);
    tp.paint(canvas, const Offset(20, 50));
  }
}
