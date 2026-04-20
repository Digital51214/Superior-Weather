import 'package:flutter/material.dart';
import 'package:superior_weather/Widgets/Backbutton.dart';

class Newsscreen extends StatefulWidget {
  const Newsscreen({super.key});

  @override
  State<Newsscreen> createState() => _NewsscreenState();
}

class _NewsscreenState extends State<Newsscreen> {
  final List<Map<String, String>> newsList = [
    {
      "image": "assets/images/badal.png",
      "title": "Here’s what to expect from\nTuesday weather forecast",
      "time": "14 minutes ago",
      "channel": "WC Channel",
    },
    {
      "image": "assets/images/badal.png",
      "title": "Here’s what to expect from\nTuesday weather forecast",
      "time": "14 minutes ago",
      "channel": "WC Channel",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/backgroundimage.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.055),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: h * 0.03),

                /// top row inside body
                Row(
                  children: [
                    CustomBackButton(),
                    SizedBox(width: w * 0.09),
                    Text(
                      "News",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: w * 0.075,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: h * 0.045),

                _buildNewsCard(
                  w: w,
                  h: h,
                  image: newsList[0]["image"]!,
                  title: newsList[0]["title"]!,
                  time: newsList[0]["time"]!,
                  channel: newsList[0]["channel"]!,
                ),

                SizedBox(height: h * 0.028),

                _buildNewsCard(
                  w: w,
                  h: h,
                  image: newsList[1]["image"]!,
                  title: newsList[1]["title"]!,
                  time: newsList[1]["time"]!,
                  channel: newsList[1]["channel"]!,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNewsCard({
    required double w,
    required double h,
    required String image,
    required String title,
    required String time,
    required String channel,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(w * 0.06),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// top image
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(w * 0.06),
              topRight: Radius.circular(w * 0.06),
            ),
            child: Image.asset(
              image,
              width: double.infinity,
              height: h * 0.14,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: EdgeInsets.fromLTRB(
              w * 0.06,
              h * 0.018,
              w * 0.06,
              h * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: const Color(0xFF333C73),
                    fontSize: w * 0.044,
                    fontWeight: FontWeight.w700,
                    height: 1.22,
                  ),
                ),
                SizedBox(height: h * 0.022),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        time,
                        style: TextStyle(
                          color: const Color(0xFFA8A0BB),
                          fontSize: w * 0.034,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Text(
                      channel,
                      style: TextStyle(
                        color: const Color(0xFF333C73),
                        fontSize: w * 0.034,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}