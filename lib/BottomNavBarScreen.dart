import 'package:flutter/material.dart';
import 'package:superior_weather/Presentation_screens/homescreen.dart';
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
  int _currentIndex = 0;

  // 🔥 Fixed: Const hataya hai kyunki screens ab dynamic data leti hain
  final List<Widget> _screens = [
    const HomeScreen(),
    const Radarscreen(),
    const Livescreen(),
    const Morescreen(),
    const Shopscreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // 📱 Media Query Sizes for Full Responsiveness
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        // Dynamic Height setup (Screen size ke mutabiq automatic stretch hoga)
        height: size.height * 0.085,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFFD9D9D9),
              width: 1,
            ),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.02,
                vertical: size.height * 0.006
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  index: 0,
                  label: "Home",
                  imagePath: "assets/images/home.png",
                  size: size,
                ),
                _buildNavItem(
                  index: 1,
                  label: "Radar",
                  imagePath: "assets/images/radar.png",
                  size: size,
                ),
                _buildNavItem(
                  index: 2,
                  label: "Live",
                  imagePath: "assets/images/live.png",
                  size: size,
                ),
                _buildNavItem(
                  index: 3,
                  label: "More",
                  imagePath: "assets/images/more.png",
                  size: size,
                ),
                _buildNavItem(
                  index: 4,
                  label: "Shop",
                  imagePath: "assets/images/shop.png",
                  size: size,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Nav Item (Pass Size object for individual local widget calculations)
  Widget _buildNavItem({
    required int index,
    required String label,
    required String imagePath,
    required Size size,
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
              width: size.width * 0.055,   // Responsive Width
              height: size.width * 0.055,  // Responsive Height
              color: isSelected ? Colors.black : Colors.black54,
              fit: BoxFit.contain,
            ),
            SizedBox(height: size.height * 0.004), // Responsive Padding gap
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis, // Text safe safeguard
              style: TextStyle(
                fontSize: size.width * 0.028, // Responsive Font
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