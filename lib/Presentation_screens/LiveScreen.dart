import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Twitch app kholne ke liye
import '../Widgets/Background.dart';

class Livescreen extends StatefulWidget {
  const Livescreen({super.key});

  @override
  State<Livescreen> createState() => _LivescreenState();
}

class _LivescreenState extends State<Livescreen> {
  // Twitch URL
  final String _twitchUrl = "https://twitch.tv/your_channel_name";
  // API se aane wala Thumbnail URL yahan dalna hai
  final String _thumbnailUrl = "https://static-cdn.jtvnw.net/previews-ttv/live_user_your_channel_name-640x360.jpg";

  Future<void> _launchTwitch() async {
    final Uri url = Uri.parse(_twitchUrl);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Background(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.055),
            child: Column(
              children: [
                SizedBox(height: h * 0.03),
                _buildHeader(w, h),
                SizedBox(height: h * 0.045),

                /// 🔥 PRO-LEVEL SOLUTION: Thumbnail + Play Button
                Container(
                  width: double.infinity,
                  height: h * 0.235,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(w * 0.03),
                    color: Colors.black,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // 1. Thumbnail Background
                      ClipRRect(
                        borderRadius: BorderRadius.circular(w * 0.03),
                        child: Image.network(
                          _thumbnailUrl,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (c, o, s) => const Center(child: Icon(Icons.videocam_off, color: Colors.white24)),
                        ),
                      ),

                      // 2. Play Button
                      IconButton(
                        onPressed: _launchTwitch,
                        icon: Icon(Icons.play_circle_fill, color: Colors.white.withOpacity(0.9), size: w * 0.15),
                      ),

                      // 3. Watching Badge Overlay
                      Positioned(
                        top: h * 0.015,
                        left: w * 0.04,
                        child: _buildWatchingBadge(w, h),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWatchingBadge(double w, double h) => Container(
    padding: EdgeInsets.symmetric(horizontal: w * 0.03, vertical: h * 0.008),
    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
    child: Row(
      children: [
        Icon(Icons.remove_red_eye_outlined, color: const Color(0xFF8DECC1), size: w * 0.04),
        SizedBox(width: w * 0.015),
        Text("14.2K watching", style: TextStyle(color: Colors.white, fontSize: w * 0.03)),
      ],
    ),
  );

  Widget _buildHeader(double w, double h) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Image.asset("assets/images/logo.png", width: w * 0.30),
      Container(
        padding: EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.003),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF9AF0C7))),
        child: Row(children: [Text("Live", style: const TextStyle(color: Colors.white)), SizedBox(width: 5), Icon(Icons.circle, color: Color(0xFF9AF0C7), size: 8)]),
      ),
    ],
  );
}