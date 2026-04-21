import 'package:flutter/material.dart';

class MoonPhaseWidget extends StatelessWidget {
  const MoonPhaseWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final days = ["Thu\n19", "Fri\n19", "Sat\n19", "Sun\n19", "Mon\n19"];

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
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoText(context, "Waxing Crescent"),
                    SizedBox(height: size.height * 0.01),
                    _subText(context, "07:33 - Thu, Feb 19"),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, "Illumination: 6%"),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, "MoonRise: PM"),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, "MoonSet: AM"),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, "Next Full moon: 12 Days"),
                  ],
                ),
              ),
              SizedBox(
                width: size.width * 0.24,
                height: size.width * 0.24,
                child: Image.asset(
                  "assets/images/image7.png",
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
          SizedBox(height: size.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days.map((e) => _dayBox(context, e)).toList(),
          ),
          SizedBox(height: size.height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              5,
                  (index) => Column(
                children: [
                  SizedBox(
                    width: size.width * 0.08,
                    height: size.width * 0.08,
                    child: Image.asset(
                      "assets/images/image7.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: size.height * 0.008),
                  Text(
                    "Waxing\nCrescent",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: size.width * 0.024,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dayBox(BuildContext context, String text) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.04,
        vertical: size.height * 0.01,
      ),
      decoration: BoxDecoration(
        color: Color(0xffE3FFF1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: size.width * 0.028,
        ),
      ),
    );
  }

  Widget _infoText(BuildContext context, String text) {
    final size = MediaQuery.of(context).size;
    return Text(
      text,
      style: TextStyle(
        color: Colors.white,
        fontSize: size.width * 0.04,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _subText(BuildContext context, String text) {
    final size = MediaQuery.of(context).size;
    return Text(
      text,
      style: TextStyle(
        color: Colors.white70,
        fontSize: size.width * 0.03,
      ),
    );
  }
}