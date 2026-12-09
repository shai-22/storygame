import 'package:flutter/material.dart';
import 'main_sequence.dart';

class InteractionBarrier extends StatefulWidget {
  const InteractionBarrier({super.key});

  @override
  State<InteractionBarrier> createState() => _InteractionBarrierState();
}

class _InteractionBarrierState extends State<InteractionBarrier> {
  bool _started = false;

  @override
  Widget build(BuildContext context) {
    if (_started) return const MainSequence();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: TextButton(
          onPressed: () => setState(() => _started = true),
          child: const Text(
            "PRESS TO BOOT SYSTEM",
            style: TextStyle(color: Colors.green, fontSize: 24, fontFamily: 'RetroFont'),
          ),
        ),
      ),
    );
  }
}
