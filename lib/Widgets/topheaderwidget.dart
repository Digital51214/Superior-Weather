import 'package:flutter/material.dart';

class TopHeaderWidget extends StatelessWidget {
  final String cityName;
  final VoidCallback onLocationTap;

  const TopHeaderWidget({
    super.key,
    required this.cityName,
    required this.onLocationTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image(
          image: const AssetImage("assets/images/logo.png"),
          width: size.width * 0.30,
          fit: BoxFit.contain,
        ),
        // GestureDetector lagaya taake click hone par search khule
        GestureDetector(
          onTap: onLocationTap,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.02, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: Colors.white,
                  size: size.width * 0.045,
                ),
                SizedBox(width: size.width * 0.01),
                Text(
                  cityName, // 👈 Ab yeh dynamic ho gaya hai
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: size.width * 0.038,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.white,
                  size: size.width * 0.05,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}