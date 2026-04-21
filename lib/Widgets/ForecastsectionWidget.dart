import 'package:flutter/material.dart';

class ForecastSectionWidget extends StatelessWidget {
  const ForecastSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final items = [
      {"time": "2 PM", "temp": "28°", "icon": Icons.wb_sunny},
      {"time": "3 PM", "temp": "27°", "icon": Icons.wb_sunny},
      {"time": "4 PM", "temp": "26°", "icon": Icons.cloud},
      {"time": "5 PM", "temp": "22°", "icon": Icons.thunderstorm},
      {"time": "6 PM", "temp": "25°", "icon": Icons.cloudy_snowing},
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _dayTab(context, "Yesterday", false),
              _dayTab(context, "Today", true),
              _dayTab(context, "Tomorrow", false),
            ],
          ),
          SizedBox(height: size.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: items.map((e) {
              return _forecastItem(
                context,
                e["time"] as String,
                e["temp"] as String,
                e["icon"] as IconData,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _dayTab(BuildContext context, String text, bool selected) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.05,
        vertical: size.height * 0.01,
      ),
      decoration: BoxDecoration(
        color: selected ? const Color(0xff7cf0a3) : Colors.transparent,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.white70,
          fontWeight: selected ? FontWeight.bold : FontWeight.w400,
          fontSize: size.width * 0.035,
        ),
      ),
    );
  }

  Widget _forecastItem(
      BuildContext context,
      String time,
      String temp,
      IconData icon,
      ) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        Text(
          time,
          style: TextStyle(
            color: Colors.white70,
            fontSize: size.width * 0.03,
          ),
        ),
        SizedBox(height: size.height * 0.01),
        Icon(icon, color: Colors.amberAccent, size: size.width * 0.07),
        SizedBox(height: size.height * 0.008),
        Text(
          temp,
          style: TextStyle(
            color: Colors.white,
            fontSize: size.width * 0.035,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}