import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'os_window.dart';

class ForumWindow extends OSWindow {
  int page = 0;
  Sprite? _innerFrame;
  Sprite? _btnSprite;
  final List<List<String>> threads = const [
    [
      "USER_99: Anyone seen the new policy?",
      "ADMIN: Yes, check the internal mail.",
      "USER_99: Boring. Same as last year.",
    ],
    [
      "COFFEE_LOVER: The machine is broken again.",
      "HENDERSON: Fix it yourself then. Or work faster.",
      "COFFEE_LOVER: Mr. Henderson is in a bad mood today!",
    ],
    [
      "SARA_L: Henderson is... different today.",
      "SARA_L: He just stood in the hall for an hour.",
      "USER_04: Smiled at me. He never smiles.",
      "SARA_L: Creepy nice. I don't like it.",
    ],
    [
      "ERROR: Thread not found.",
      "WHERE IS DANIEL?",
      "HE IS GONE.",
      "STOP SEARCHING.",
    ]
  ];

  ForumWindow() : super(title: "Netscape Navigator - Company Forum");

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _innerFrame = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Inner_Frame.png'));
    _btnSprite = Sprite(game.images.fromCache('assets/RetroWindowsGUI/Windows_Button.png'));
  }

  @override
  void renderContent(Canvas canvas) {
    _innerFrame?.render(canvas, position: Vector2(10, 40), size: Vector2(size.x - 20, size.y - 120));

    final currentThread = threads[page];
    for (int i = 0; i < currentThread.length; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: currentThread[i],
          style: TextStyle(color: page == 3 ? Colors.red : Colors.black, fontSize: 12, fontFamily: 'RetroFont'),
        ),
        textDirection: TextDirection.ltr,
      );
      tp.layout(maxWidth: size.x - 40);
      tp.paint(canvas, Offset(25, 55 + i * 30));
    }

    _btnSprite?.render(canvas, position: Vector2(size.x - 130, size.y - 60), size: Vector2(120, 35));
    final btp = TextPainter(
      text: TextSpan(
        text: page < 3 ? "NEXT THREAD" : "EXIT FORUM",
        style: const TextStyle(color: Colors.black, fontSize: 11, fontFamily: 'RetroFont'),
      ),
      textDirection: TextDirection.ltr,
    );
    btp.layout();
    btp.paint(canvas, Offset(size.x - 130 + (120 - btp.width) / 2, size.y - 50));
  }

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final localTap = event.canvasPosition - position;
    if (localTap.y > size.y - 60 && localTap.x > size.x - 130) {
      if (page < 3) {
        page++;
      } else {
        game.startInvestigation();
        removeFromParent();
      }
    }
  }
}
