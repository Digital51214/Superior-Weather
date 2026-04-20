import 'package:flutter/material.dart';
import 'package:superior_weather/Presentation_screens/NewsScreen.dart';
import '../Widgets/Background.dart';

class Morescreen extends StatefulWidget {
  const Morescreen({super.key});

  @override
  State<Morescreen> createState() => _MorescreenState();
}

class _MorescreenState extends State<Morescreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final h = size.height;
    final w = size.width;

    final List<Map<String, dynamic>> moreItems = [
      {
        "title": "Weather Forecast",
        "icon": Icons.cloud_outlined,
      },
      {
        "title": "Location Permissions",
        "icon": Icons.location_on_outlined,
      },
      {
        "title": "Social Media",
        "icon": Icons.share_outlined,
      },
      {
        "title": "News",
        "icon": Icons.newspaper_outlined,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Background(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.055),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: h * 0.03),

                /// logo
                Align(
                  alignment: Alignment.centerLeft,
                  child: Image.asset(
                    "assets/images/logo.png",
                    width: w * 0.31,
                    fit: BoxFit.contain,
                  ),
                ),

                SizedBox(height: h * 0.04),

                /// menu list
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    itemCount: moreItems.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: h * 0.01),
                    itemBuilder: (context, index) {
                      return _buildMoreItem(
                        context,
                        title: moreItems[index]["title"],
                        icon: moreItems[index]["icon"],
                        h: h,
                        w: w,
                        onTap: () {
                          if (index == 0) {

                          } else if (index == 1) {

                          } else if (index == 2) {

                          } else if (index == 3) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Newsscreen(),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoreItem(
      BuildContext context, {
        required String title,
        required IconData icon,
        required double h,
        required double w,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(w * 0.04),
      child: Container(
        height: h * 0.073,
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: w * 0.04,
          vertical: h * 0.01,
        ),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(w * 0.05),
          border: Border.all(
            color: Colors.white.withOpacity(0.65),
            width: w * 0.0028,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: w * 0.128,
              height: w * 0.128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF98F1C8),
                  width: w * 0.004,
                ),
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: const Color(0xFF98F1C8),
                  size: w * 0.06,
                ),
              ),
            ),
            SizedBox(width: w * 0.04),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: w * 0.045,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: const Color(0xFF98F1C8),
              size: w * 0.085,
            ),
          ],
        ),
      ),
    );
  }
}