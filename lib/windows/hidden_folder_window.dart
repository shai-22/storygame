import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';
import 'scary_note_window.dart';

class HiddenFolderWindow extends OSWindow {
  HiddenFolderWindow() : super(title: "RESTRICTED ACCESS", size: Vector2(300, 200));

  @override
  void renderContent(Canvas canvas) {
    final audioIcon = Sprite(game.images.fromCache('assets/images/icons/cd_audio.png'));
    audioIcon.render(canvas, position: Vector2(40, 60), size: Vector2(48, 48));
    final atp = TextPainter(
      text: const TextSpan(text: "REC_001.wav", style: TextStyle(color: Colors.black, fontSize: 10, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    atp.layout();
    atp.paint(canvas, const Offset(35, 115));

    final noteIcon = Sprite(game.images.fromCache('assets/images/icons/document_editor.png'));
    noteIcon.render(canvas, position: Vector2(160, 60), size: Vector2(48, 48));
    final ntp = TextPainter(
      text: const TextSpan(text: "README.txt", style: TextStyle(color: Colors.black, fontSize: 10, fontFamily: 'RetroFont')),
      textDirection: TextDirection.ltr,
    );
    ntp.layout();
    ntp.paint(canvas, const Offset(160, 115));
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final localTap = event.canvasPosition - position;
    if (localTap.x > 40 && localTap.x < 88 && localTap.y > 60 && localTap.y < 108) {
      FlameAudio.play('loud_fan.mp3', volume: 0.2);
    }
    if (localTap.x > 160 && localTap.x < 208 && localTap.y > 60 && localTap.y < 108) {
      game.openWindow(ScaryNoteWindow());
    }
  }
}
