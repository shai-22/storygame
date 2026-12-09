import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';

class ArchiveWindow extends OSWindow {
  bool archiving = false;
  double progress = 0.0;
  List<bool> selected = [false, false, false];
  Sprite? _toggleActive;
  Sprite? _toggleInactive;
  Sprite? _innerFrame;
  Sprite? _progressFill;
  Sprite? _btnSprite;

  ArchiveWindow() : super(title: "File Archive Manager");

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _toggleActive = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Toggle_Active.png'));
    _toggleInactive = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Toggle_Inactive.png'));
    _innerFrame = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Inner_Frame.png'));
    _progressFill = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Progress_Fill.png'));
    _btnSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (archiving && progress < 1.0) {
      progress += dt * 0.4;
      if (progress >= 1.0) {
        game.completeTask();
        removeFromParent();
      }
    }
  }

  @override
  void renderContent(Canvas canvas) {
    final files = ["2024_Employees.db", "Manager_Logs.txt", "Security_Tape_01.mp4"];
    for (int i = 0; i < files.length; i++) {
      final box = selected[i] ? _toggleActive : _toggleInactive;
      box?.render(canvas, position: Vector2(30, 60 + i * 35), size: Vector2(20, 20));
      final tp = TextPainter(
        text: TextSpan(text: files[i], style: const TextStyle(color: Colors.black, fontSize: 12, fontFamily: 'RetroFont')),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset(60, 62 + i * 35));
    }

    if (archiving) {
      _innerFrame?.render(canvas, position: Vector2(30, 200), size: Vector2(size.x - 60, 25));
      _progressFill?.render(canvas, position: Vector2(32, 202), size: Vector2((size.x - 64) * progress, 21));
    } else {
      _btnSprite?.render(canvas, position: Vector2(30, 200), size: Vector2(120, 35));
      final btp = TextPainter(
        text: const TextSpan(text: "START ARCHIVE", style: TextStyle(color: Colors.black, fontSize: 11, fontFamily: 'RetroFont')),
        textDirection: TextDirection.ltr,
      );
      btp.layout();
      btp.paint(canvas, Offset(30 + (120 - btp.width) / 2, 210));
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final localTap = event.canvasPosition - position;
    if (!archiving) {
      for (int i = 0; i < 3; i++) {
        if (localTap.x > 30 && localTap.x < 50 && localTap.y > 60 + i * 35 && localTap.y < 80 + i * 35) {
          selected[i] = !selected[i];
          return;
        }
      }
      if (localTap.x > 30 && localTap.x < 150 && localTap.y > 200 && localTap.y < 235 && selected.every((e) => e)) {
        archiving = true;
      }
    }
  }
}
