import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import '../game/employee_game.dart';

class PopupNotification extends PositionComponent with TapCallbacks, HasGameReference<Employee404Game> {
  final String message;
  final bool singleOption;
  final VoidCallback? onDismiss;
  Sprite? _errorIcon;
  Sprite? _buttonSprite;

  PopupNotification(this.message, {this.singleOption = false, this.onDismiss}) {
    size = Vector2(320, 160);
  }

  @override
  Future<void> onLoad() async {
    _errorIcon = Sprite(game.images.fromCache('assets/images/icons/critical_document_error.png'));
    _buttonSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    position = Vector2((size.x - this.size.x) / 2, (size.y - this.size.y) / 2);
    if (game.systemFightingBack) {
      position += Vector2(math.Random().nextDouble() * 200 - 100, math.Random().nextDouble() * 200 - 100);
    }
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(size.toRect(), Paint()..color = const Color(0xFFC0C0C0));
    canvas.drawRect(size.toRect(), Paint()..color = Colors.red..style = PaintingStyle.stroke..strokeWidth = 2);
    final header = Paint()..color = const Color(0xFF800000);
    canvas.drawRect(Rect.fromLTWH(2, 2, size.x - 4, 25), header);

    _errorIcon?.render(canvas, position: Vector2(10, 45), size: Vector2(32, 32));

    final tp = TextPainter(
      text: TextSpan(text: message, style: const TextStyle(color: Colors.black, fontSize: 12, fontFamily: 'RetroFont', fontWeight: FontWeight.bold)),
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: size.x - 60);
    tp.paint(canvas, const Offset(50, 50));

    _buttonSprite?.render(canvas, position: Vector2((size.x - 100) / 2, size.y - 45), size: Vector2(100, 30));
    final btp = TextPainter(
      text: const TextSpan(text: "DISMISS", style: TextStyle(color: Colors.black, fontSize: 11, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    btp.layout();
    btp.paint(canvas, Offset((size.x - btp.width) / 2, size.y - 37));
  }

  @override
  void onTapDown(TapDownEvent event) {
    game.playClick();
    if (onDismiss != null) onDismiss!();
    removeFromParent();
  }
}
