import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SunConditionWidget extends StatelessWidget {
  final Map<String, dynamic>? weatherData;

  const SunConditionWidget({super.key, this.weatherData});

  // Weather code se exact condition text nikalne ke liye
  String _getConditionText(int? code) {
    if (code == null) return "Clear";
    if (code >= 5000) return "Snow Storm";
    if (code >= 4000) return "Rainy";
    if (code >= 2000) return "Foggy";
    if (code >= 1100) return "Cloudy";
    return "Sunny";
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // 1. Safely extract data maps
    final values = weatherData?['data']?['values'] ?? {};
    final locationData = weatherData?['location'] ?? {};

    // 2. 🌟 Timezone Logic Fix (Open-Meteo sends offset in seconds, e.g., 18000)
    int offsetSeconds = int.tryParse(locationData['timezoneOffset']?.toString() ?? '0') ?? 0;
    Duration zoneOffset = Duration(seconds: offsetSeconds);

    // Target city ka exact current time
    DateTime targetCityTime = DateTime.now().toUtc().add(zoneOffset);

    // 3. Extract Sunrise & Sunset accurately
    DateTime sunriseTime = targetCityTime.copyWith(hour: 6, minute: 0);
    DateTime sunsetTime = targetCityTime.copyWith(hour: 18, minute: 30);

    var dailyValues = weatherData?['forecastData']?['timelines']?['daily']?[0]?['values'] ??
        weatherData?['data']?['timelines']?[0]?['intervals']?[0]?['values'];

    var rawSunrise = values['sunriseTime'] ?? dailyValues?['sunriseTime'];
    var rawSunset = values['sunsetTime'] ?? dailyValues?['sunsetTime'];

    if (rawSunrise != null) {
      try {
        sunriseTime = DateTime.parse(rawSunrise.toString()).toUtc().add(zoneOffset);
      } catch (_) {}
    }
    if (rawSunset != null) {
      try {
        sunsetTime = DateTime.parse(rawSunset.toString()).toUtc().add(zoneOffset);
      } catch (_) {}
    }

    String sunriseStr = DateFormat('hh:mm a').format(sunriseTime);
    String sunsetStr = DateFormat('hh:mm a').format(sunsetTime);

    // 4. 🌟 Smart 24-Hour Day/Night Progress Calculation
    double progress = 0.0;
    bool isNight = false;

    if (targetCityTime.isAfter(sunriseTime) && targetCityTime.isBefore(sunsetTime)) {
      // ☀️ Din ka waqt: Suraj move karega left se right
      isNight = false;
      int totalMins = sunsetTime.difference(sunriseTime).inMinutes;
      int elapsedMins = targetCityTime.difference(sunriseTime).inMinutes;
      if (totalMins > 0) {
        progress = elapsedMins / totalMins;
      }
    } else {
      // 🌙 Raat ka waqt: Chaand move karega left se right
      isNight = true;

      // Raat ki progress nikalne ke liye past sunset aur next sunrise calculate kar rahe hain
      DateTime prevSunset = sunsetTime.isAfter(targetCityTime)
          ? sunsetTime.subtract(const Duration(days: 1))
          : sunsetTime;
      DateTime nextSunrise = sunriseTime.isBefore(targetCityTime)
          ? sunriseTime.add(const Duration(days: 1))
          : sunriseTime;

      int totalNightMins = nextSunrise.difference(prevSunset).inMinutes;
      int elapsedNightMins = targetCityTime.difference(prevSunset).inMinutes;

      if (totalNightMins > 0) {
        progress = elapsedNightMins / totalNightMins;
      }
    }

    // Progress ko 0.0 aur 1.0 ke darmiyan clamp rakhna safe rehta hai
    progress = progress.clamp(0.0, 1.0);

    // 5. Condition aur UV Index values
    int? weatherCode = int.tryParse(values['weatherCode']?.toString() ?? '');
    String conditionText = _getConditionText(weatherCode);
    String uvIndex = values['uvIndex']?.toString() ?? "0.0";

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
              _textColumn(context, "Conditions", conditionText),
              _textColumn(context, "UV index", uvIndex),
            ],
          ),
          SizedBox(height: size.height * 0.03),

          // LayoutBuilder dynamic width calculate karke icon ko un-freeze karega
          LayoutBuilder(
            builder: (context, constraints) {
              double iconSize = size.width * 0.08;
              double maxMovement = constraints.maxWidth - iconSize;
              double leftPosition = maxMovement * progress;

              return SizedBox(
                height: iconSize,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    // Track Line
                    Container(
                      height: 2,
                      width: double.infinity,
                      color: Colors.white30,
                    ),
                    // Moving Sun/Moon Icon
                    Positioned(
                      left: leftPosition,
                      child: Icon(
                        isNight ? Icons.nightlight_round : Icons.wb_sunny,
                        color: isNight ? Colors.indigo.shade200 : Colors.orangeAccent,
                        size: iconSize,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: size.height * 0.015),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                sunriseStr,
                style: TextStyle(color: Colors.white70, fontSize: size.width * 0.03),
              ),
              Text(
                sunsetStr,
                style: TextStyle(color: Colors.white70, fontSize: size.width * 0.03),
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
          style: TextStyle(color: Colors.white70, fontSize: size.width * 0.03),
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