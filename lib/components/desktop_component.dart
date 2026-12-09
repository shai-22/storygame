import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game/employee_game.dart';

class DesktopComponent extends PositionComponent with HasGameReference<Employee404Game> {
  late Sprite wallpaper;
  final math.Random _random = math.Random();

  @override
  Future<void> onLoad() async {
    wallpaper = Sprite(game.images.fromCache('assets/images/Windows_Wallpaper.png'));
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(Rect.fromLTWH(0, 0, game.size.x, game.size.y), Paint()..color = const Color(0xFF008080));
    wallpaper.render(canvas, size: game.size);

    if (game.isNight) {
      canvas.drawRect(
        Rect.fromLTWH(0, 0, game.size.x, game.size.y),
        Paint()..color = Colors.black.withValues(alpha: 0.4),
      );
    }

    if (game.rebooted) {
      canvas.drawRect(
        Rect.fromLTWH(0, 0, game.size.x, game.size.y),
        Paint()..color = Colors.red.withValues(alpha: 0.1),
      );
    }

    if ((game.systemFightingBack && !game.identityCollapsed) || game.glitchedBootActive) {
      if (_random.nextDouble() < (game.glitchedBootActive ? 0.2 : 0.07)) {
        _renderGlitch(canvas);
      }
    }
  }

  void _renderGlitch(Canvas canvas) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.2);
    for (int i = 0; i < 4; i++) {
      canvas.drawRect(Rect.fromLTWH(0, _random.nextDouble() * game.size.y, game.size.x, 5), paint);
    }
  }
}
