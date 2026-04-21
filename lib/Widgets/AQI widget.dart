import 'package:flutter/material.dart';

class AqiWidget extends StatelessWidget {
  const AqiWidget({super.key});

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "AQI - Air Quality Index",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: size.width * 0.04,
            ),
          ),
          SizedBox(height: size.height * 0.02),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(size.width * 0.03),
                decoration: BoxDecoration(
                  color: const Color(0xff7fe0b0).withOpacity(0.35),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  Icons.air,
                  color: const Color(0xff7fe0b0),
                  size: size.width * 0.08,
                ),
              ),
              SizedBox(width: size.width * 0.04),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "10 AQI (US Standard)",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size.width * 0.04,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: size.height * 0.004),
                  Text(
                    "Good",
                    style: TextStyle(
                      color: const Color(0xff7fe0b0),
                      fontSize: size.width * 0.035,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            ],
          ),
          SizedBox(height: size.height * 0.02),
          Text(
            "Enjoy outdoor activities. Open your windows to bring clean, fresh air indoors",
            style: TextStyle(
              color: Colors.white70,
              fontSize: size.width * 0.032,
              height: 1.4,
            ),
          ),
          SizedBox(height: size.height * 0.02),
          Divider(color: Colors.white.withOpacity(0.3)),
          SizedBox(height: size.height * 0.015),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _AqiMiniIndicator(title: "PM2.5", value: "1.9"),
              _AqiMiniIndicator(title: "PM10", value: "--"),
              _AqiMiniIndicator(title: "O3", value: "--"),
              _AqiMiniIndicator(title: "SO2", value: "--"),
              _AqiMiniIndicator(title: "CO", value: "--"),
            ],
          ),

          SizedBox(height: size.height * 0.025),
          Row(
            children: [
              Expanded(
                child: _button(context, "AQI Map"),
              ),
              SizedBox(width: size.width * 0.03),
              Expanded(
                child: _button(context, "AQI Ranking"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _button(BuildContext context, String title) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
      decoration: BoxDecoration(
        color: const Color(0xff8ff0bd),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: size.width * 0.034,
          ),
        ),
      ),
    );
  }
}

class _AqiMiniIndicator extends StatelessWidget {
  final String title;
  final String value;

  const _AqiMiniIndicator({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white70,
            fontSize: size.width * 0.028,
          ),
        ),
        SizedBox(height: size.height * 0.008),
        Container(
          width: size.width * 0.08,
          height: size.height * 0.008,
          decoration: BoxDecoration(
            color: title == "PM2.5" ? const Color(0xff8ff0bd) : Colors.white70,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        SizedBox(height: size.height * 0.008),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: size.width * 0.03,
          ),
        ),
      ],
    );
  }
}