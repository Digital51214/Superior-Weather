// import 'package:flutter/material.dart';
// import 'package:media_kit/media_kit.dart';
// import 'package:media_kit_video/media_kit_video.dart';
//
// import 'Onboarding_screen.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   late final Player _player;
//   late final VideoController _controller;
//
//   bool _hasNavigated = false;
//
//   @override
//   void initState() {
//     super.initState();
//
//     MediaKit.ensureInitialized();
//
//     _player = Player();
//     _controller = VideoController(_player);
//
//     _initVideo();
//   }
//
//   Future<void> _initVideo() async {
//     try {
//       await _player.open(
//         Media('asset://assets/videos/vertical.mp4'), // ✅ CORRECT PATH
//         play: true,
//       );
//
//       _player.stream.completed.listen((completed) {
//         if (completed) {
//           _goToNextScreen();
//         }
//       });
//     } catch (e) {
//       debugPrint("VIDEO ERROR: $e");
//       _goToNextScreen();
//     }
//   }
//
//   void _goToNextScreen() {
//     if (_hasNavigated || !mounted) return;
//
//     _hasNavigated = true;
//
//     Future.microtask(() {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const OnboardingScreen()),
//       );
//     });
//   }
//
//   @override
//   void dispose() {
//     _player.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SizedBox.expand(
//         child: FittedBox(
//           fit: BoxFit.cover,
//           child:
//           SizedBox(
//
//
//             width: 1080,
//             height: 1920,
//             child: Video(controller: _controller),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import 'Onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Player _player;
  late final VideoController _controller;

  StreamSubscription? _sub;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();

    MediaKit.ensureInitialized();

    _player = Player();
    _controller = VideoController(_player);

    _initVideo();
  }

  Future<void> _initVideo() async {
    try {
      await _player.open(
        Media('asset:///assets/videos/vertical.mp4'),
        play: true,
      );

      // ✅ FIX: use COMPLETED stream (reliable)
      _sub = _player.stream.completed.listen((event) {
        if (event == true) {
          _goNext();
        }
      });

    } catch (e) {
      debugPrint("VIDEO ERROR: $e");
      _goNext();
    }
  }

  void _goNext() {
    if (_hasNavigated || !mounted) return;

    _hasNavigated = true;

    _player.stop();

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    );
  }

  @override
  void dispose() {
    _sub?.cancel();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SizedBox.expand(
        child: IgnorePointer(
          child: Video(
            controller: _controller,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}