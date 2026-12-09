import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';

class SecurityCameraWindow extends OSWindow {
  SecurityCameraWindow() : super(title: "CCTV - Corridor 4", size: Vector2(400, 300));

  double glitchTimer = 0;
  bool isDistorted = false;

  @override
  void update(double dt) {
    super.update(dt);
    glitchTimer += dt;
    if (glitchTimer > 2.0) {
      glitchTimer = 0;
      isDistorted = !isDistorted;
    }
  }

  @override
  void renderContent(Canvas canvas) {
    final paint = Paint()..color = Colors.black;
    canvas.drawRect(Rect.fromLTWH(10, 40, size.x - 20, size.y - 60), paint);

    final statusText = game.act >= 2 ? "WARNING: UNKNOWN ENTITY DETECTED\n" : "NO MOVEMENT DETECTED";
    final textPainter = TextPainter(
      text: TextSpan(
        text: "LIVE FEED - CORRIDOR 4\n${DateTime.now()}\n\n$statusText",
        style: TextStyle(
          color: isDistorted ? Colors.red : Colors.green,
          fontSize: 12,
          fontFamily: 'RetroFont',
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(maxWidth: size.x - 40);
    textPainter.paint(canvas, const Offset(20, 50));

    // Draw scanlines using updated color transparency API
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.1)
      ..strokeWidth = 1;
    for (double i = 40; i < size.y - 20; i += 4) {
      canvas.drawLine(Offset(10, i), Offset(size.x - 10, i), linePaint);
    }

    if (game.act >= 3 && isDistorted) {
      final ghostPainter = TextPainter(
        text: const TextSpan(
          text: "H E L P  M E",
          style: TextStyle(color: Colors.white24, fontSize: 24, fontFamily: 'RetroFont'),
        ),
        textDirection: TextDirection.ltr,
      );
      ghostPainter.layout();
      ghostPainter.paint(canvas, Offset((size.x - ghostPainter.width) / 2, (size.y / 2)));
    }
  }
}
