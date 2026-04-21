import 'package:flutter/material.dart';

class SunConditionWidget extends StatelessWidget {
  const SunConditionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _textColumn(context, "Conditions", "Sunny"),
              _textColumn(context, "UV index", "0.3"),
            ],
          ),
          SizedBox(height: size.height * 0.03),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 2,
                width: double.infinity,
                color: Colors.white70,
              ),
              Icon(
                Icons.wb_sunny_outlined,
                color: Colors.orangeAccent,
                size: size.width * 0.08,
              ),
            ],
          ),
          SizedBox(height: size.height * 0.015),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "03:15 AM",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: size.width * 0.03,
                ),
              ),
              Text(
                "06:15 PM",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: size.width * 0.03,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _textColumn(BuildContext context, String title, String value) {
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white70,
            fontSize: size.width * 0.03,
          ),
        ),
        SizedBox(height: size.height * 0.005),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: size.width * 0.04,
          ),
        ),
      ],
    );
  }
}