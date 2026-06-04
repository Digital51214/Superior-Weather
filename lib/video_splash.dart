import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import 'Presentation_screens/homescreen.dart';

class VideoSplashScreen extends StatefulWidget {
  const VideoSplashScreen({super.key});

  @override
  State<VideoSplashScreen> createState() => _VideoSplashScreenState();
}

class _VideoSplashScreenState extends State<VideoSplashScreen> {

  late final Player player;
  late final VideoController controller;

  @override
  void initState() {
    super.initState();

    // Initialize MediaKit
    MediaKit.ensureInitialized();

    player = Player();

    controller = VideoController(player);

    initVideo();
  }

  Future<void> initVideo() async {

    await player.open(
      Media('asset:///assets/videos/pg.mp4'),
      play: true,
    );

    // Listen for video completion
    player.stream.completed.listen((completed) {
      if (completed) {
        goToNextScreen();
      }
    });
  }

  void goToNextScreen() {

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      ),
    );
  }

  @override
  void dispose() {

    player.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: Center(
        child: AspectRatio(
          aspectRatio: 9 / 16,
          child: Video(
            controller: controller,
          ),
        ),
      ),
    );
  }
}