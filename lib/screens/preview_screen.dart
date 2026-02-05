import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'camera_screen.dart';
import 'feed_screen.dart';

class PreviewScreen extends StatefulWidget {
  final String imagePath;

  const PreviewScreen({super.key, required this.imagePath});

  @override
  State<PreviewScreen> createState() => _PreviewScreenState();
}

class _PreviewScreenState extends State<PreviewScreen> {
  int _timeLeft = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft == 0) {
        timer.cancel();
        _autoDiscard();
      } else {
        setState(() {
          _timeLeft--;
        });
      }
    });
  }

  void _autoDiscard() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Time’s up. Capture again."),
      ),
    );

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const CameraScreen()),
          (route) => false,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Preview"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                "$_timeLeft s",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.redAccent,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Image.file(
              File(widget.imagePath),
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  maxLength: 80,
                  decoration: const InputDecoration(
                    hintText: "Say something real...",
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    _timer?.cancel();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const FeedScreen()),
                          (route) => false,
                    );
                  },
                  child: const Text("Post Now"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
