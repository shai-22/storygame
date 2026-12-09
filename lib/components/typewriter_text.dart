import 'dart:async' as async;
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';

class TypewriterText extends StatefulWidget {
  final String text;
  final TextStyle style;
  const TypewriterText({super.key, required this.text, required this.style});

  @override
  State<TypewriterText> createState() => _TypewriterTextState();
}

class _TypewriterTextState extends State<TypewriterText> {
  String _visibleText = "";
  async.Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  @override
  void didUpdateWidget(TypewriterText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _startTyping();
    }
  }

  void _startTyping() {
    _timer?.cancel();
    _visibleText = "";
    int charIndex = 0;
    _timer = async.Timer.periodic(const Duration(milliseconds: 60), (timer) {
      if (charIndex < widget.text.length) {
        if (mounted) {
          setState(() {
            _visibleText += widget.text[charIndex];
          });
          FlameAudio.play('generated_typing.wav', volume: 0.1);
        }
        charIndex++;
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(_visibleText, style: widget.style, textAlign: TextAlign.center);
  }
}
