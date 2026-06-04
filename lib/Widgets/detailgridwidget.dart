import 'package:flutter/material.dart';

class DetailsGridWidget extends StatelessWidget {
  final Map<String, dynamic>? weatherData;
  final bool isFahrenheit; // 🌟 Passed from parent
  final VoidCallback onToggleUnit; // 🌟 Passed from parent

  const DetailsGridWidget({
    super.key,
    this.weatherData,
    required this.isFahrenheit,
    required this.onToggleUnit,
  });

  String _getTemperature() {
    try {
      if (weatherData != null && weatherData!['data'] != null) {
        var tempC = weatherData!['data']['values']['temperature'];
        if (tempC != null) {
          if (isFahrenheit) {
            double tempF = ((tempC as num) * 9 / 5) + 32;
            return "${tempF.toStringAsFixed(0)}°";
          } else {
            return "${(tempC as num).toStringAsFixed(0)}°";
          }
        }
      }
    } catch (e) {
      print("Error converting temperature: $e");
    }
    return "--°";
  }

  String _getPressure() {
    try {
      if (weatherData != null && weatherData!['data'] != null) {
        var pressHpa = weatherData!['data']['values']['pressureSurfaceLevel'];
        if (pressHpa != null) {
          double pressIn = (pressHpa as num) * 0.02953;
          return "${pressIn.toStringAsFixed(2)} in";
        }
      }
    } catch (e) {
      print("Error calculating pressure: $e");
    }
    return "-- in";
  }

  String _getUvIndex() {
    try {
      if (weatherData != null && weatherData!['data'] != null) {
        var uv = weatherData!['data']['values']['uvIndex'];
        if (uv != null) return uv.toString();
      }
    } catch (e) {
      print("Error getting UV Index: $e");
    }
    return "0";
  }

  String _getHumidity() {
    try {
      if (weatherData != null && weatherData!['data'] != null) {
        var humidity = weatherData!['data']['values']['humidity'];
        if (humidity != null) return "${(humidity as num).toStringAsFixed(0)}%";
      }
    } catch (e) {
      print("Error getting humidity: $e");
    }
    return "--%";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              // 🌟 Tapping triggers the parent sync function
              child: GestureDetector(
                onTap: onToggleUnit,
                child: _DetailCard(
                  icon: Icons.device_thermostat,
                  value: _getTemperature(),
                  label: isFahrenheit ? "Fahrenheit" : "Celsius",
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _DetailCard(
                icon: Icons.speed,
                value: _getPressure(),
                label: "Pressure",
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _DetailCard(
                icon: Icons.sunny,
                value: _getUvIndex(),
                label: "UV Index",
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _DetailCard(
                icon: Icons.water_drop,
                value: _getHumidity(),
                label: "Humidity",
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DetailCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _DetailCard({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.04, vertical: size.height * 0.018),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xff66ffb3), size: size.width * 0.07),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: size.width * 0.045)),
                Text(label, style: TextStyle(color: Colors.white70, fontSize: size.width * 0.032)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}