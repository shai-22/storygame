import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import '../game/employee_game.dart';

class DesktopIcon extends PositionComponent with TapCallbacks, HasGameReference<Employee404Game> {
  final String label;
  final String iconPath;
  final Function onTap;
  Sprite? _sprite;
  late TextPainter _tp;

  DesktopIcon({required this.label, required this.iconPath, required Vector2 position, required this.onTap}) {
    this.position = position;
    size = Vector2(80, 85);
  }

  @override
  Future<void> onLoad() async {
    _sprite = Sprite(game.images.fromCache(iconPath));
    _tp = TextPainter(
      text: TextSpan(text: label, style: const TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    _tp.layout(maxWidth: 70);
  }

  @override
  void render(Canvas canvas) {
    _sprite?.render(canvas, position: Vector2(24, 5), size: Vector2(32, 32));
    _tp.paint(canvas, Offset((size.x - _tp.width) / 2, 42));
  }

  @override
  void onTapDown(TapDownEvent event) {
    game.playClick();
    onTap();
  }
}
