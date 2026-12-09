import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../components/typewriter_text.dart';

class PrologueScreen extends StatefulWidget {
  final VoidCallback onFinished;
  const PrologueScreen({super.key, required this.onFinished});

  @override
  State<PrologueScreen> createState() => _PrologueScreenState();
}

class _PrologueScreenState extends State<PrologueScreen> {
  int _lineIndex = -1;
  bool _showPrologueTitle = true;
  bool _isGlitching = false;
  final math.Random _random = math.Random();

  final List<String> _backstory = const [
    "Project 404 was supposed to be a simple archival system.",
    "But the more we archived, the more we lost.",
    "Employees didn't quit. They didn't die.",
    "They simply became... data.",
    "And data can be edited.",
    "Tonight, you finish the logs.",
  ];

  @override
  void initState() {
    super.initState();
    _startSequence();
  }

  Future<void> _startSequence() async {
    await Future.delayed(const Duration(seconds: 4));
    if (mounted) {
      setState(() => _isGlitching = true);
    }
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        _showPrologueTitle = false;
        _isGlitching = false;
      });
    }

    for (int i = 0; i < _backstory.length; i++) {
      if (!mounted) return;
      setState(() => _lineIndex = i);
      await Future.delayed(const Duration(seconds: 7));
    }
    widget.onFinished();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.5,
              child: Image.asset(
                'assets/images/Black_Screen.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.black),
              ),
            ),
          ),
          Center(
            child: _showPrologueTitle
                ? Transform.translate(
                    offset: _isGlitching
                        ? Offset(_random.nextDouble() * 10 - 5, _random.nextDouble() * 10 - 5)
                        : Offset.zero,
                    child: Text(
                      "Prologue",
                      style: TextStyle(
                        color: _isGlitching ? Colors.red : Colors.white,
                        fontSize: 32,
                        fontFamily: 'RetroFont',
                      ),
                    ),
                  )
                : _lineIndex >= 0
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: TypewriterText(
                          text: _backstory[_lineIndex],
                          style: const TextStyle(color: Colors.green, fontSize: 18, fontFamily: 'RetroFont'),
                        ),
                      )
                    : const SizedBox(),
          ),
        ],
      ),
    );
  }
}
