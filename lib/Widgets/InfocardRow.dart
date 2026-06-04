import 'package:flutter/material.dart';

class InfoCardsRow extends StatelessWidget {
  // HomeScreen se live data lene ke liye variable
  final Map<String, dynamic>? weatherData;

  const InfoCardsRow({super.key, this.weatherData});

  // 1. Precipitation Probability (Rain %) nikalne ka tareeqa
  String _getRainProbability() {
    try {
      if (weatherData != null && weatherData!['data'] != null) {
        var values = weatherData!['data']['values'];
        var rainProb = values['precipitationProbability'];
        if (rainProb != null) {
          return "${rainProb.toStringAsFixed(0)}%";
        }
      }
    } catch (e) {
      print("Error reading rain probability: $e");
    }
    return "0%"; // Default value agar data na mile
  }

  // 2. UV Index number ko text mein convert karne ka tareeqa taake UI format kharab na ho
  String _getUvText() {
    try {
      if (weatherData != null && weatherData!['data'] != null) {
        var values = weatherData!['data']['values'];
        var uvIndex = values['uvIndex'];
        if (uvIndex != null) {
          int uv = int.tryParse(uvIndex.toString()) ?? 0;
          if (uv <= 2) return "Low";
          if (uv <= 5) return "Moderate";
          if (uv <= 7) return "High";
          if (uv <= 10) return "Very High";
          return "Extreme";
        }
      }
    } catch (e) {
      print("Error reading UV index: $e");
    }
    return "Low";
  }

  // 3. EPA AQI standard index ko text mein badalna
  String _getAqiText() {
    try {
      if (weatherData != null && weatherData!['data'] != null) {
        var values = weatherData!['data']['values'];
        // Tomorrow.io mein epaAqi air quality ko represent karta hai
        var aqiVal = values['epaAqi'];
        if (aqiVal != null) {
          int aqi = int.tryParse(aqiVal.toString()) ?? 0;
          if (aqi <= 50) return "Good";
          if (aqi <= 100) return "Moderate";
          if (aqi <= 150) return "Unhealthy"; // For sensitive groups
          return "Poor";
        }
      }
    } catch (e) {
      print("Error reading AQI: $e");
    }
    return "Moderate";
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.01,
        horizontal: size.height * 0.01,
      ),
      child: Row(
        children: [
          // 1. Rain Card with Dynamic Value
          Expanded(
            child: _card(
              context,
              title: "Rain",
              value: _getRainProbability(),
              bgColor: Colors.black.withOpacity(0.8),
              image: const AssetImage("assets/images/image4.png"),
              valueColor: Colors.white,
            ),
          ),
          SizedBox(width: size.width * 0.025),

          // 2. UV Card with Dynamic Value
          Expanded(
            child: _card(
              context,
              title: "UV",
              value: _getUvText(),
              bgColor: const Color(0xff58d68d),
              image: const AssetImage("assets/images/image5.png"),
              valueColor: Colors.white,
            ),
          ),
          SizedBox(width: size.width * 0.025),

          // 3. AQI Card with Dynamic Value
          Expanded(
            child: _card(
              context,
              title: "AQI",
              value: _getAqiText(),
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
        crossAxisAlignment :CrossAxisAlignment.start,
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