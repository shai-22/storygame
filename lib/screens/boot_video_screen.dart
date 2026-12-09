import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class BootVideoScreen extends StatefulWidget {
  final VoidCallback onFinished;
  const BootVideoScreen({super.key, required this.onFinished});

  @override
  State<BootVideoScreen> createState() => _BootVideoScreenState();
}

class _BootVideoScreenState extends State<BootVideoScreen> {
  late VideoPlayerController _controller;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/images/animated_windows_startup.mp4');

    _controller.initialize().then((_) {
      if (mounted) {
        setState(() {
          _initialized = true;
        });
        _controller.setVolume(0.0);
        _controller.play();
      }
    }).catchError((error) {
      debugPrint("Video initialization failed: $error");
    });

    // Fallback and auto-advance
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: _initialized
            ? SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: VideoPlayer(_controller),
                  ),
                ),
              )
            : const CircularProgressIndicator(color: Color(0xFF008080)),
      ),
    );
  }
}
