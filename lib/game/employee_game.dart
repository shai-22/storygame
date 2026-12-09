import 'dart:async' as async;
import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../components/desktop_component.dart';
import '../components/desktop_icon.dart';
import '../components/guide_component.dart';
import '../components/popup_notification.dart';
import '../components/taskbar_component.dart';
import '../components/thoughts_component.dart';
import '../windows/archive_window.dart';
import '../windows/calculator_window.dart';
import '../windows/core_window.dart';
import '../windows/database_window.dart';
import '../windows/document_window.dart';
import '../windows/familiar_picture_window.dart';
import '../windows/final_identity_window.dart';
import '../windows/forum_window.dart';
import '../windows/hidden_folder_window.dart';
import '../windows/logs_window.dart';
import '../windows/os_window.dart';
import '../windows/recycle_bin_window.dart';
import '../windows/secret_diary_window.dart';
import '../windows/security_camera_window.dart';

class Employee404Game extends FlameGame
    with TapCallbacks, DragCallbacks, MouseMovementDetector, KeyboardEvents {
  int act = 0; // 0: Normal Day, 1: Act I...
  bool isNight = false;
  int tasksCompleted = 0;
  String currentThoughts = "";

  Sprite? cursorSprite;
  Sprite? standardCursor;
  Sprite? clickCursor;
  Sprite? bsodSprite;

  Vector2 mousePos = Vector2.zero();
  final math.Random _random = math.Random();
  double _anomalyTimer = 0;
  bool systemFightingBack = false;
  bool identityCollapsed = false;
  bool bsodActive = false;
  bool blackScreenActive = false;
  bool glitchedBootActive = false;
  bool rebooted = false;
  bool _audioStopped = false;
  bool gameFinishedActive = false;
  String _visibleEndText = "";
  double _endTypingTimer = 0;
  int employeeCount = 427;

  @override
  Future<void> onLoad() async {
    images.prefix = '';

    await images.loadAll([
      'assets/images/Windows_Wallpaper.png',
      'assets/images/Blue_Screen_Death.png',
      'assets/RetroWindowsGUI/Window_Base.png',
      'assets/RetroWindowsGUI/Window_Header.png',
      'assets/RetroWindowsGUI/Windows_Button.png',
      'assets/RetroWindowsGUI/Windows_Inner_Frame.png',
      'assets/RetroWindowsGUI/Windows_Progress_Fill.png',
      'assets/RetroWindowsGUI/Windows_Toggle_Active.png',
      'assets/RetroWindowsGUI/Windows_Toggle_Inactive.png',
    ]);

    try {
      await images.load('assets/images/abandoned_office.png');
    } catch (e) {
      debugPrint("Could not load abandoned_office.png: $e");
    }

    await images.loadAll([
      'assets/images/icons/document_editor.png',
      'assets/images/icons/folder.png',
      'assets/images/icons/calculator.png',
      'assets/images/icons/search_internet.png',
      'assets/images/icons/file_cabinet.png',
      'assets/images/icons/terminal.png',
      'assets/images/icons/mail_envelope.png',
      'assets/images/icons/instant_message.png',
      'assets/images/icons/secure_window.png',
      'assets/images/icons/success.png',
      'assets/images/icons/critical_document_error.png',
      'assets/images/icons/system_warning.png',
      'assets/images/icons/cursor.png',
      'assets/images/icons/click.png',
      'assets/images/icons/deleted_folder.png',
      'assets/images/icons/webcam.png',
      'assets/images/icons/cd_audio.png',
    ]);

    standardCursor = Sprite(images.fromCache('assets/images/icons/cursor.png'));
    clickCursor = Sprite(images.fromCache('assets/images/icons/click.png'));
    bsodSprite = Sprite(images.fromCache('assets/images/Blue_Screen_Death.png'));
    cursorSprite = standardCursor;

    add(DesktopComponent());
    add(TaskbarComponent());
    add(ThoughtsComponent());
    add(GuideComponent());

    _setupWorkDayIcons();
  }

  void _setupWorkDayIcons() {
    add(DesktopIcon(
      label: 'Notes',
      iconPath: 'assets/images/icons/document_editor.png',
      position: Vector2(40, 40),
      onTap: () => openWindow(DocumentWindow()),
    ));

    add(DesktopIcon(
      label: 'Archiving',
      iconPath: 'assets/images/icons/folder.png',
      position: Vector2(40, 140),
      onTap: () => openWindow(ArchiveWindow()),
    ));

    add(DesktopIcon(
      label: 'Calc',
      iconPath: 'assets/images/icons/calculator.png',
      position: Vector2(40, 240),
      onTap: () => openWindow(CalculatorWindow()),
    ));

    add(DesktopIcon(
      label: 'Trash',
      iconPath: 'assets/images/icons/deleted_folder.png',
      position: Vector2(40, 340),
      onTap: () => openWindow(RecycleBinWindow()),
    ));

    add(DesktopIcon(
      label: 'CCTV',
      iconPath: 'assets/images/icons/webcam.png',
      position: Vector2(40, 440),
      onTap: () => openWindow(SecurityCameraWindow()),
    ));
  }

  void completeTask() {
    tasksCompleted++;
    if (tasksCompleted >= 3) {
      _transitionToNight();
    }
  }

  void _transitionToNight() {
    if (isNight) return;
    isNight = true;
    currentThoughts = "It's getting late... maybe I should check the forums.";
    add(DesktopIcon(
      label: 'Forum',
      iconPath: 'assets/images/icons/search_internet.png',
      position: Vector2(140, 40),
      onTap: () => openWindow(ForumWindow()),
    ));
  }

  void startInvestigation() {
    act = 1;
    add(DesktopIcon(
      label: 'Database',
      iconPath: 'assets/images/icons/file_cabinet.png',
      position: Vector2(140, 140),
      onTap: () => openWindow(DatabaseWindow()),
    ));
    add(DesktopIcon(
      label: 'Logs',
      iconPath: 'assets/images/icons/terminal.png',
      position: Vector2(140, 240),
      onTap: () => openWindow(LogsWindow()),
    ));
  }

  void triggerAct2() {
    if (act == 1) {
      act = 2;
      add(PopupNotification('ALERT: Unauthorized Search Pattern detected.'));
    }
  }

  void triggerAct3() {
    if (act == 2) {
      act = 3;
      systemFightingBack = true;
    }
  }

  void triggerAct4() {
    if (act == 3) {
      act = 4;
      add(DesktopIcon(
        label: 'CORE',
        iconPath: 'assets/images/icons/secure_window.png',
        position: Vector2(140, 340),
        onTap: () => openWindow(CoreWindow()),
      ));
    }
  }

  @override
  void onMouseMove(PointerHoverInfo info) {
    mousePos = info.eventPosition.widget;
  }

  void _updateCursor(Vector2 position) {
    if (standardCursor == null || clickCursor == null) return;
    bool hovering = false;
    final components = componentsAtPoint(position);
    for (final c in components) {
      if (c is DesktopIcon) {
        hovering = true;
        break;
      }
      if (c is OSWindow) {
        final localPos = position - c.position;
        if (localPos.x > c.size.x - 25 && localPos.x < c.size.x && localPos.y < 25) {
          hovering = true;
          break;
        }
        if (c is DocumentWindow) {
          if (localPos.y > c.size.y - 50 && localPos.x > c.size.x - 110 && c.typedText.length >= c.targetText.length) {
            hovering = true;
            break;
          }
        } else if (c is ArchiveWindow) {
          if (!c.archiving) {
            for (int i = 0; i < 3; i++) {
              if (localPos.x > 30 && localPos.x < 50 && localPos.y > 60 + i * 35 && localPos.y < 80 + i * 35) {
                hovering = true;
                break;
              }
            }
            if (hovering) break;
            if (localPos.x > 30 && localPos.x < 150 && localPos.y > 200 && localPos.y < 235 && c.selected.every((e) => e)) {
              hovering = true;
              break;
            }
          }
        } else if (c is CalculatorWindow) {
          for (int i = 0; i < 10; i++) {
            int r = i ~/ 3;
            int col = i % 3;
            if (localPos.x > 20 + col * 50 && localPos.x < 60 + col * 50 && localPos.y > 100 + r * 50 && localPos.y < 140 + r * 50) {
              hovering = true;
              break;
            }
          }
        } else if (c is ForumWindow) {
          if (localPos.y > c.size.y - 60 && localPos.x > c.size.x - 130) {
            hovering = true;
            break;
          }
        } else if (c is CoreWindow) {
          if (localPos.y > 200 && localPos.y < 230) {
            hovering = true;
            break;
          }
        }
      }
      if (c is PopupNotification) {
        final localPos = position - c.position;
        if (localPos.x > (c.size.x - 100) / 2 && localPos.x < (c.size.x + 100) / 2 && localPos.y > c.size.y - 45 && localPos.y < c.size.y - 15) {
          hovering = true;
          break;
        }
      }
    }
    cursorSprite = hovering ? clickCursor : standardCursor;
  }

  @override
  KeyEventResult onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if (event is KeyDownEvent) {
      for (final child in children.whereType<OSWindow>()) {
        if (child is DocumentWindow) {
          child.handleKey(event);
        }
      }
    }
    return KeyEventResult.handled;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameFinishedActive) {
      _endTypingTimer += dt;
      if (_endTypingTimer > 0.15 && _visibleEndText.length < "to be continued...".length) {
        _visibleEndText += "to be continued..."[_visibleEndText.length];
        _endTypingTimer = 0;
        playTyping();
      }
      return;
    }
    _updateCursor(mousePos);
    if (systemFightingBack && !identityCollapsed) {
      _anomalyTimer += dt;
      if (_anomalyTimer > 4.0 + _random.nextDouble() * 4.0) {
        _anomalyTimer = 0;
        _triggerRandomAnomaly();
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (bsodActive) {
      if (!_audioStopped) {
        _audioStopped = true;
        FlameAudio.bgm.stop();
        async.Future.delayed(const Duration(seconds: 5), () {
          bsodActive = false;
          blackScreenActive = true;
        });
      }
      bsodSprite?.render(canvas, size: size);
      return;
    }
    if (blackScreenActive) {
      canvas.drawRect(size.toRect(), Paint()..color = Colors.black);
      final tp = TextPainter(
        text: const TextSpan(text: "SYSTEM OFFLINE.\n\n[ PRESS TO BOOT ]", style: TextStyle(color: Colors.green, fontSize: 18, fontFamily: 'RetroFont')),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset((size.x - tp.width) / 2, (size.y - tp.height) / 2));
      return;
    }
    if (gameFinishedActive) {
      canvas.drawRect(size.toRect(), Paint()..color = Colors.black);
      final tp = TextPainter(
        text: TextSpan(text: _visibleEndText, style: const TextStyle(color: Colors.white, fontSize: 24, fontFamily: 'RetroFont')),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset((size.x - tp.width) / 2, (size.y - tp.height) / 2));
      return;
    }
    cursorSprite?.render(canvas, position: mousePos, size: Vector2(28, 28));
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    if (blackScreenActive) {
      triggerReboot();
    }
  }

  void playClick() {
    FlameAudio.play('mouse_click.wav');
  }

  void playTyping() {
    FlameAudio.play('generated_typing.wav', volume: 0.1);
  }

  void _triggerRandomAnomaly() {
    final types = ['popup', 'move', 'close'];
    final type = types[_random.nextInt(types.length)];
    if (type == 'popup') {
      final msgs = ["Stop looking.", "Unauthorized access.", "Memory leak in Sector 4.", "ERROR: System sanity low.", "I see you."];
      add(PopupNotification(msgs[_random.nextInt(msgs.length)]));
    } else if (type == 'move') {
      final w = children.whereType<OSWindow>().toList();
      if (w.isNotEmpty) w[_random.nextInt(w.length)].position += Vector2(_random.nextDouble() * 60 - 30, _random.nextDouble() * 60 - 30);
    } else if (type == 'close') {
      final w = children.whereType<OSWindow>().toList();
      if (w.isNotEmpty) w[_random.nextInt(w.length)].removeFromParent();
    }
  }

  void startBombardment() {
    async.Timer.periodic(const Duration(milliseconds: 150), (timer) {
      if (children.whereType<PopupNotification>().length > 20) {
        timer.cancel();
        bsodActive = true;
        return;
      }
      final msgs = ["CRITICAL ERROR", "SYSTEM OVERFLOW", "STOP", "I SEE YOU", "FATAL", "INTEGRATION FAILURE", "IDENTITY LOSS"];
      add(PopupNotification(msgs[_random.nextInt(msgs.length)]));
    });
  }

  void triggerReboot() {
    blackScreenActive = false;
    glitchedBootActive = true;
    async.Future.delayed(const Duration(seconds: 4), () {
      glitchedBootActive = false;
      rebooted = true;
      openWindow(SecretDiaryWindow());
      openWindow(FamiliarPictureWindow());
    });
  }

  void showContinuePrompt() {
    add(PopupNotification("Do you wish to continue?", singleOption: true, onDismiss: () {
      add(DesktopIcon(
        label: '??_??',
        iconPath: 'assets/images/icons/folder.png',
        position: Vector2(size.x - 100, 40),
        onTap: () => openWindow(HiddenFolderWindow()),
      ));
    }));
  }

  void finishGameSequence() {
    gameFinishedActive = true;
  }

  void openWindow(OSWindow window) {
    final existing = children.whereType<OSWindow>().where((w) => w.runtimeType == window.runtimeType);
    if (existing.isEmpty) add(window);
  }

  void finishGame(bool choice) {
    identityCollapsed = true;
    children.whereType<OSWindow>().forEach((w) => w.removeFromParent());
    children.whereType<DesktopIcon>().forEach((i) => i.removeFromParent());
    openWindow(FinalIdentityWindow());
  }
}
