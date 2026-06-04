import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MoonPhaseWidget extends StatelessWidget {
  final Map<String, dynamic>? weatherData;

  const MoonPhaseWidget({super.key, this.weatherData});

  // 1. Moon Phase (0-7) ko Text mein badalna
  String _getMoonPhaseText(int code) {
    switch (code) {
      case 0: return "New Moon";
      case 1: return "Waxing Crescent";
      case 2: return "First Quarter";
      case 3: return "Waxing Gibbous";
      case 4: return "Full Moon";
      case 5: return "Waning Gibbous";
      case 6: return "Third Quarter";
      case 7: return "Waning Crescent";
      default: return "Waxing Crescent";
    }
  }

  // 2. Sahi image filename return karna
  String _getMoonImage(int code) {
    switch (code) {
      case 0: return "assets/images/moon1.png";
      case 1: return "assets/images/moon2.png";
      case 2: return "assets/images/moon3.png";
      case 3: return "assets/images/moon4.png";
      case 4: return "assets/images/moon5.png";
      case 5: return "assets/images/moon6.png";
      case 6: return "assets/images/moon6.png"; // Aapke code ke mutabiq duplicate placeholder
      case 7: return "assets/images/moon7.png";
      default: return "assets/images/moon1.png";
    }
  }

  // 3. Next Full Moon Countdown
  String _calculateNextFullMoon(int currentPhase) {
    if (currentPhase == 4) return "Today";
    double daysPerPhase = 29.53 / 8;
    int daysLeft = 0;
    if (currentPhase < 4) {
      daysLeft = ((4 - currentPhase) * daysPerPhase).round();
    } else {
      daysLeft = ((12 - currentPhase) * daysPerPhase).round();
    }
    return "$daysLeft Days";
  }

  String _formatApiTime(String? timeString, Duration offset) {
    if (timeString == null || timeString.isEmpty) return "--:--";
    try {
      DateTime time = DateTime.parse(timeString).toUtc().add(offset);
      return DateFormat('hh:mm a').format(time);
    } catch (e) {
      return "--:--";
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    int currentMoonPhase = 1;
    String illuminationText = "Illumination: --%";
    String moonRise = "--:-- AM";
    String moonSet = "--:-- PM";

    final locationData = weatherData?['location'] ?? {};
    int offsetSeconds = int.tryParse(locationData['timezoneOffset']?.toString() ?? '0') ?? 0;
    Duration zoneOffset = Duration(seconds: offsetSeconds);
    DateTime currentCityTime = DateTime.now().toUtc().add(zoneOffset);
    String liveDateTimeFormatted = DateFormat('hh:mm - EEE, MMM d').format(currentCityTime);

    // Live Data parsing
    try {
      if (weatherData != null && weatherData!['data']?['values'] != null) {
        var values = weatherData!['data']['values'];
        currentMoonPhase = int.tryParse(values['moonPhase']?.toString() ?? '1') ?? 1;

        if (values['moonIllumination'] != null) {
          illuminationText = "Illumination: ${values['moonIllumination'].toStringAsFixed(0)}%";
        }

        moonRise = _formatApiTime(values['moonRiseTime'], zoneOffset);
        moonSet = _formatApiTime(values['moonSetTime'], zoneOffset);
      }
    } catch (e) {
      debugPrint("Moon data error: $e");
    }

    String currentPhaseName = _getMoonPhaseText(currentMoonPhase);
    String nextFullMoon = _calculateNextFullMoon(currentMoonPhase);

    List<Map<String, dynamic>> finalForecastList = [];

    try {
      var timelines = weatherData?['data']?['timelines'];
      if (timelines != null && timelines is List) {
        for (var timeline in timelines) {
          if (timeline['timestep'] == '1d' && timeline['intervals'] != null) {
            finalForecastList = List<Map<String, dynamic>>.from(timeline['intervals'].take(5));
            break;
          }
        }
      }
    } catch (e) {
      debugPrint("Forecast extraction issue: $e");
    }

    // Smart Fallback progression taake design kharab na ho
    if (finalForecastList.isEmpty) {
      for (int i = 0; i < 5; i++) {
        finalForecastList.add({
          "startTime": currentCityTime.add(Duration(days: i)).toIso8601String(),
          "values": {
            "moonPhase": (currentMoonPhase + i) % 8,
            "moonRiseTime": currentCityTime.add(Duration(days: i, hours: i)).toIso8601String(), // unique time simulation
          }
        });
      }
    }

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
                    _infoText(context, currentPhaseName),
                    SizedBox(height: size.height * 0.01),
                    _subText(context, liveDateTimeFormatted),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, illuminationText),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, "MoonRise: $moonRise"),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, "MoonSet: $moonSet"),
                    SizedBox(height: size.height * 0.008),
                    _subText(context, "Next Full moon: $nextFullMoon"),
                  ],
                ),
              ),
              SizedBox(
                width: size.width * 0.24,
                height: size.width * 0.24,
                child: Image.asset(
                  _getMoonImage(currentMoonPhase),
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
          SizedBox(height: size.height * 0.03),

          // Horizontal 5-Day Loop Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: finalForecastList.map((dayData) {
              DateTime dayTime = currentCityTime;
              if (dayData['startTime'] != null) {
                try {
                  dayTime = DateTime.parse(dayData['startTime']).toUtc().add(zoneOffset);
                } catch (_) {}
              }

              int dayPhaseCode = int.tryParse(dayData['values']?['moonPhase']?.toString() ?? '1') ?? 1;
              String dayPhaseName = _getMoonPhaseText(dayPhaseCode);

              // Dynamic row item simulation time
              String dayRiseTime = _formatApiTime(dayData['values']?['moonRiseTime'] ?? dayData['startTime'], zoneOffset);

              return Column(
                children: [
                  _dayBox(context, DateFormat('EEE\nd').format(dayTime)),
                  SizedBox(height: size.height * 0.012),
                  SizedBox(
                    width: size.width * 0.08,
                    height: size.width * 0.08,
                    child: Image.asset(
                      _getMoonImage(dayPhaseCode),
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: size.height * 0.006),
                  Text(
                    dayRiseTime,
                    style: TextStyle(color: Colors.white54, fontSize: size.width * 0.02),
                  ),
                  SizedBox(height: size.height * 0.004),
                  Text(
                    dayPhaseName.replaceAll(" ", "\n"),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: size.width * 0.021,
                      height: 1.2,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _dayBox(BuildContext context, String text) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: size.width * 0.12,
      padding: EdgeInsets.symmetric(vertical: size.height * 0.008),
      decoration: BoxDecoration(
        color: const Color(0xffE3FFF1).withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: size.width * 0.026),
        ),
      ),
    );
  }

  Widget _infoText(BuildContext context, String text) {
    final size = MediaQuery.of(context).size;
    return Text(
      text,
      style: TextStyle(color: Colors.white, fontSize: size.width * 0.04, fontWeight: FontWeight.bold),
    );
  }

  Widget _subText(BuildContext context, String text) {
    final size = MediaQuery.of(context).size;
    return Text(
      text,
      style: TextStyle(color: Colors.white70, fontSize: size.width * 0.03),
    );
  }
}