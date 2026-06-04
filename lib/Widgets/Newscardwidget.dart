import 'package:flutter/material.dart';

class NewsCardWidget extends StatelessWidget {
  // Future mein real news data pass karne ke liye generic map ya parameters
  final Map<String, dynamic>? newsData;

  const NewsCardWidget({super.key, this.newsData});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Data dynamic agar pass ho to ye values use hongi, warna aapka original fallback data chalega
    String title = newsData?['title'] ?? "Here’s what to expect from Tuesday weather forecast";
    String time = newsData?['time'] ?? "14 minutes ago";
    String source = newsData?['source'] ?? "WC Channel";

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Image.asset(
              "assets/images/badal.png",
              height: size.height * 0.16,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(size.width * 0.04),
            child: Column(
              crossAxisAlignment :CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size.width * 0.042,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: size.height * 0.015),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: size.width * 0.03,
                      ),
                    ),
                    Text(
                      source,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: size.width * 0.03,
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