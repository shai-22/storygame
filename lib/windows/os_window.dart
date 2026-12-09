import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import '../game/employee_game.dart';

export 'package:flame/components.dart';

abstract class OSWindow extends PositionComponent with TapCallbacks, DragCallbacks, HasGameReference<Employee404Game> {
  String title;
  Sprite? headerSprite;
  Sprite? buttonSprite;
  late TextPainter _titleTp;
  late TextPainter _closeTp;
  final _bgPaint = Paint()..color = const Color(0xFFC0C0C0);
  final _borderPaint = Paint()..color = Colors.black..style = PaintingStyle.stroke..strokeWidth = 1;

  Employee404Game get gameRef => game;

  OSWindow({required this.title, Vector2? position, Vector2? size}) {
    this.position = position ?? Vector2(200, 100);
    this.size = size ?? Vector2(500, 400);
  }

  @override
  Future<void> onLoad() async {
    headerSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Window_Header.png'));
    buttonSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
    _titleTp = TextPainter(
      text: TextSpan(
        text: title,
        style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'RetroFont', fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    );
    _titleTp.layout();
    _closeTp = TextPainter(
      text: const TextSpan(text: "X", style: TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
      textDirection: TextDirection.ltr,
    );
    _closeTp.layout();
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(size.toRect(), _bgPaint);
    canvas.drawRect(size.toRect(), _borderPaint);
    headerSprite?.render(canvas, position: Vector2(2, 2), size: Vector2(size.x - 4, 25));
    _titleTp.paint(canvas, const Offset(10, 6));
    canvas.drawRect(Rect.fromLTWH(size.x - 22, 4, 18, 18), _bgPaint);
    _closeTp.paint(canvas, Offset(size.x - 18, 5));
    renderContent(canvas);
  }

  void renderContent(Canvas canvas);

  @override
  void onDragUpdate(DragUpdateEvent event) {
    position += event.canvasDelta;
  }

  @override
  void onTapDown(TapDownEvent event) {
    game.playClick();
    final localTap = event.canvasPosition - position;
    if (localTap.x > size.x - 25 && localTap.x < size.x && localTap.y < 25) {
      removeFromParent();
    }
  }
}
