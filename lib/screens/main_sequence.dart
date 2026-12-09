import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';

import 'boot_video_screen.dart';
import 'game_screen.dart';
import 'prologue_screen.dart';

class MainSequence extends StatefulWidget {
  const MainSequence({super.key});

  @override
  State<MainSequence> createState() => _MainSequenceState();
}

class _MainSequenceState extends State<MainSequence> {
  int _sequenceStep = 0; // 0: Prologue, 1: Boot Video, 2: Game

  @override
  void initState() {
    super.initState();
    _startBackgroundAudio();
  }

  Future<void> _startBackgroundAudio() async {
    try {
      await FlameAudio.audioCache.load('loud_fan.mp3');
      await FlameAudio.bgm.play('loud_fan.mp3', volume: 0.3);
    } catch (e) {
      debugPrint("Error playing background audio: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_sequenceStep) {
      case 0:
        return PrologueScreen(onFinished: () => setState(() => _sequenceStep = 1));
      case 1:
        return BootVideoScreen(onFinished: () => setState(() => _sequenceStep = 2));
      case 2:
        return const GameScreen();
      default:
        return const Scaffold(backgroundColor: Colors.black);
    }
  }
}
