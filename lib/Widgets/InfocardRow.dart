import 'package:flutter/material.dart';

class InfoCardsRow extends StatelessWidget {
  const InfoCardsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20)
      ),
      padding: EdgeInsets.symmetric(vertical: size.height*0.01,horizontal: size.height*0.01),
      child: Row(
        children: [
          Expanded(
            child: _card(
              context,
              title: "Rain",
              value: "100%",
              bgColor: Colors.black.withOpacity(0.8),
              image: const AssetImage("assets/images/image4.png"),
              valueColor: Colors.white,
            ),
          ),
          SizedBox(width: size.width * 0.025),
          Expanded(
            child: _card(
              context,
              title: "UV",
              value: "Low",
              bgColor: const Color(0xff58d68d),
              image: const AssetImage("assets/images/image5.png"),
              valueColor: Colors.white,
            ),
          ),
          SizedBox(width: size.width * 0.025),
          Expanded(
            child: _card(
              context,
              title: "AQI",
              value: "Moderate",
              bgColor: const Color(0xfff4ea2a),
              image: const AssetImage("assets/images/image6.png"),
              valueColor: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(
      BuildContext context, {
        required String title,
        required String value,
        required Color bgColor,
        required ImageProvider image,
        required Color valueColor,
      }) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.03,
        vertical: size.height * 0.015,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: TextStyle(
                  color: valueColor.withOpacity(0.85),
                  fontSize: size.width * 0.033,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Image(
                image: image,
                height: size.width * 0.06,
                width: size.width * 0.06,
                fit: BoxFit.contain,
              ),
            ],
          ),
          SizedBox(height: size.height * 0.004),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: size.width * 0.04,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}