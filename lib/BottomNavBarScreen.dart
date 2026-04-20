import 'package:flutter/material.dart';
import 'package:superior_weather/Presentation_screens/HomeScreen.dart';
import 'package:superior_weather/Presentation_screens/LiveScreen.dart';
import 'package:superior_weather/Presentation_screens/MoreScreen.dart';
import 'package:superior_weather/Presentation_screens/RadarScreen.dart';
import 'package:superior_weather/Presentation_screens/ShopScreen.dart';

class Bottomnavbarscreen extends StatefulWidget {
  const Bottomnavbarscreen({super.key});

  @override
  State<Bottomnavbarscreen> createState() => _BottomnavbarscreenState();
}

class _BottomnavbarscreenState extends State<Bottomnavbarscreen> {
  int _currentIndex = 2;

  final List<Widget> _screens = const [
    Homescreen(),
    Radarscreen(),
    Livescreen(),
    Morescreen(),
    Shopscreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        height: 76,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFD9D9D9),
              width: 1,
            ),
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(0),
            topRight: Radius.circular(0),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  index: 0,
                  label: "Home",
                  imagePath: "assets/images/home.png",
                ),
                _buildNavItem(
                  index: 1,
                  label: "Radar",
                  imagePath: "assets/images/radar.png",
                ),
                _buildNavItem(
                  index: 2,
                  label: "Live",
                  imagePath: "assets/images/live.png",
                ),
                _buildNavItem(
                  index: 3,
                  label: "More",
                  imagePath: "assets/images/more.png",
                ),
                _buildNavItem(
                  index: 4,
                  label: "Shop",
                  imagePath: "assets/images/shop.png",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String label,
    required String imagePath,
  }) {
    final bool isSelected = _currentIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
        },
        borderRadius: BorderRadius.circular(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 22,
              height: 22,
              color: isSelected ? Colors.black : Colors.black54,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? Colors.black : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
