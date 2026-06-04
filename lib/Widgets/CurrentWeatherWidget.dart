import 'dart:math';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CurrentWeatherWidget extends StatelessWidget {
  final Map<String, dynamic> weatherData;
  final bool isFahrenheit; // 🌟 Passed from parent
  final VoidCallback onToggleUnit; // 🌟 Passed from parent

  const CurrentWeatherWidget({
    super.key,
    required this.weatherData,
    required this.isFahrenheit,
    required this.onToggleUnit,
  });

  String _getWeatherImagePath(int code) {
    if (code >= 5000) return 'assets/images/snow_icon.png';
    if (code >= 4000) return 'assets/images/page2.png';
    if (code >= 2000) return 'assets/images/fog_icon.png';
    if (code >= 1100) return 'assets/images/page1.png';
    return 'assets/images/sunny_icon.png';
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double circleSize = size.width * 0.88;

    final values = weatherData['data']?['values'] ?? {};

    final double tempC = double.tryParse(values['temperature']?.toString() ?? '0') ?? 0.0;
    final int tempF = ((tempC * 9 / 5) + 32).round();
    final double windSpeed = double.tryParse(values['windSpeed']?.toString() ?? '9.25') ?? 9.25;
    final int rainProb = int.tryParse(values['precipitationProbability']?.toString() ?? '0') ?? 0;

    int code = int.tryParse(values['weatherCode']?.toString() ?? '1000') ?? 1000;
    String weatherStatus = "Clear";
    if (code >= 5000) {
      weatherStatus = "Snow Storm";
    } else if (code >= 4000) {
      weatherStatus = "Rainy";
    } else if (code >= 2000) {
      weatherStatus = "Foggy";
    } else if (code >= 1100) {
      weatherStatus = "Cloudy";
    }

    DateTime cityTime = DateTime.now();
    Duration zoneOffset = const Duration();
    var locationData = weatherData['location'] ?? weatherData;
    var localTimeStr = locationData['localtime'];
    if (localTimeStr != null) {
      try {
        cityTime = DateFormat("yyyy-MM-dd HH:mm").parse(localTimeStr.toString());
      } catch (_) {}
    }

    var rawOffset = locationData['timezoneOffset'] ?? locationData['utcOffset'] ?? locationData['timezone'] ?? locationData['tz_offset'];
    if (rawOffset != null) {
      double parsedOffset = double.tryParse(rawOffset.toString()) ?? 0.0;
      if (parsedOffset.abs() > 1000) {
        zoneOffset = Duration(seconds: parsedOffset.toInt());
      } else if (parsedOffset.abs() > 20) {
        zoneOffset = Duration(minutes: parsedOffset.toInt());
      } else {
        int hours = parsedOffset.toInt();
        int mins = ((parsedOffset.abs() - hours.abs()) * 60).round();
        zoneOffset = parsedOffset < 0 ? Duration(hours: hours, minutes: -mins) : Duration(hours: hours, minutes: mins);
      }
      if (localTimeStr == null) {
        cityTime = DateTime.now().toUtc().add(zoneOffset);
      }
    } else if (localTimeStr == null) {
      zoneOffset = DateTime.now().timeZoneOffset;
    }

    String formattedDate = DateFormat('EEEE, MMM d, yyyy').format(cityTime);
    String formattedTime = DateFormat('h:mm a').format(cityTime);

    DateTime sunriseTime = cityTime.copyWith(hour: 6, minute: 0);
    DateTime sunsetTime = cityTime.copyWith(hour: 18, minute: 30);
    var dailyValues = weatherData['data']?['timelines']?[0]?['intervals']?[0]?['values'];
    var rawSunrise = values['sunriseTime'] ?? dailyValues?['sunriseTime'];
    var rawSunset = values['sunsetTime'] ?? dailyValues?['sunsetTime'];

    if (rawSunrise != null) {
      DateTime? parsedSunrise = DateTime.tryParse(rawSunrise.toString());
      if (parsedSunrise != null) sunriseTime = parsedSunrise.toUtc().add(zoneOffset);
    }
    if (rawSunset != null) {
      DateTime? parsedSunset = DateTime.tryParse(rawSunset.toString());
      if (parsedSunset != null) sunsetTime = parsedSunset.toUtc().add(zoneOffset);
    }

    String sunriseStr = DateFormat('h:mm a').format(sunriseTime);
    String sunsetStr = DateFormat('h:mm a').format(sunsetTime);

    return Center(
      child: SizedBox(
        width: circleSize,
        height: circleSize,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: circleSize,
              height: circleSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.13),
                border: Border.all(color: Colors.white.withOpacity(0.25), width: 1.5),
              ),
            ),
            CustomPaint(
              size: Size(circleSize, circleSize),
              painter: _ArcPainter(currentTime: cityTime, sunrise: sunriseTime, sunset: sunsetTime, iconSize: size.width * 0.045),
            ),
            Positioned(
              left: size.width * 0.03,
              top: circleSize * 0.42,
              child: Column(
                children: [
                  Image.asset('assets/images/image1.png', width: size.width * 0.075, height: size.width * 0.075),
                  SizedBox(height: size.height * 0.002),
                  Text(sunriseStr, style: TextStyle(color: Colors.white, fontSize: size.width * 0.025, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Positioned(
              right: size.width * 0.03,
              top: circleSize * 0.42,
              child: Column(
                children: [
                  Image.asset('assets/images/image1.png', width: size.width * 0.075, height: size.width * 0.075),
                  SizedBox(height: size.height * 0.002),
                  Text(sunsetStr, style: TextStyle(color: Colors.white, fontSize: size.width * 0.025, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: size.height * 0.015),
                Text('Currently', style: TextStyle(color: const Color(0xFFFFEB3B), fontSize: size.width * 0.032, fontWeight: FontWeight.bold)),
                SizedBox(height: size.height * 0.003),

                // 🌟 Tapping triggers the central parent function
                GestureDetector(
                  onTap: onToggleUnit,
                  child: Text(
                    isFahrenheit ? '${tempF}°F' : '${tempC.round()}°C',
                    style: TextStyle(color: Colors.white, fontSize: size.width * 0.09, fontWeight: FontWeight.bold, height: 1.1),
                  ),
                ),

                SizedBox(height: size.height * 0.001),
                Column(
                  children: [
                    Image.asset(_getWeatherImagePath(code), width: size.width * 0.23, height: size.width * 0.23, fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => Icon(Icons.cloud, color: Colors.white, size: size.width * 0.2)),
                    Text(weatherStatus, style: TextStyle(fontSize: size.width * 0.028, color: Colors.white, fontWeight: FontWeight.w500)),
                  ],
                ),
                SizedBox(height: size.height * 0.007),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.03, vertical: size.height * 0.006),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.45), borderRadius: BorderRadius.circular(size.width * 0.02)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image(image: const AssetImage("assets/images/image2.png"), height: size.width * 0.032, width: size.width * 0.032),
                      SizedBox(width: size.width * 0.008),
                      Text('SE', style: TextStyle(color: Colors.white, fontSize: size.width * 0.026)),
                      SizedBox(width: size.width * 0.035),
                      Icon(Icons.air, color: Colors.white70, size: size.width * 0.032),
                      SizedBox(width: size.width * 0.008),
                      Text('${windSpeed.toStringAsFixed(2)}mph', style: TextStyle(color: Colors.white, fontSize: size.width * 0.026)),
                      SizedBox(width: size.width * 0.035),
                      Image(image: const AssetImage("assets/images/image3.png"), height: size.width * 0.032, width: size.width * 0.032),
                      SizedBox(width: size.width * 0.008),
                      Text('$rainProb%', style: TextStyle(color: Colors.white, fontSize: size.width * 0.026)),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.008),
                Text(
                  isFahrenheit
                      ? "Today's Low ${tempF - 2}°  ::  Today's High ${tempF + 4}°"
                      : "Today's Low ${(tempC - 1.1).round()}°  ::  Today's High ${(tempC + 2.2).round()}°",
                  style: TextStyle(color: Colors.white, fontSize: size.width * 0.032, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: size.height * 0.004),
                Text(formattedDate, style: TextStyle(color: Colors.white60, fontSize: size.width * 0.032)),
                SizedBox(height: size.height * 0.002),
                Text(formattedTime, style: TextStyle(color: Colors.white, fontSize: size.width * 0.075, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  final DateTime currentTime;
  final DateTime sunrise;
  final DateTime sunset;
  final double iconSize;

  _ArcPainter({required this.currentTime, required this.sunrise, required this.sunset, required this.iconSize});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.44;
    final bgPaint = Paint()..color = Colors.white.withOpacity(0.2)..strokeWidth = 2.5..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final activePaint = Paint()..color = Colors.yellow..strokeWidth = 2.5..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), _degToRad(190), _degToRad(160), false, bgPaint);

    double progress = 0.0;
    if (currentTime.isAfter(sunrise) && currentTime.isBefore(sunset)) {
      int totalDaylightMinutes = sunset.difference(sunrise).inMinutes;
      int elapsedMinutes = currentTime.difference(sunrise).inMinutes;
      if (totalDaylightMinutes > 0) progress = elapsedMinutes / totalDaylightMinutes;
    } else if (currentTime.isAfter(sunset) || currentTime.isAtSameMomentAs(sunset)) {
      progress = 1.0;
    }

    double activeSweepAngle = 160 * progress;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), _degToRad(190), _degToRad(activeSweepAngle), false, activePaint);

    final sunAngle = _degToRad(190 + activeSweepAngle);
    final sunX = center.dx + radius * cos(sunAngle);
    final sunY = center.dy + radius * sin(sunAngle);

    final textPainter = TextPainter(
      text: TextSpan(text: String.fromCharCode(Icons.wb_sunny.codePoint), style: TextStyle(fontSize: iconSize, fontFamily: Icons.wb_sunny.fontFamily, color: Colors.yellow)),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    textPainter.paint(canvas, Offset(sunX - (iconSize / 2), sunY - (iconSize / 2)));
  }

  double _degToRad(double deg) => deg * pi / 180;

  @override
  bool shouldRepaint(covariant _ArcPainter oldDelegate) =>
      oldDelegate.currentTime != currentTime || oldDelegate.sunrise != sunrise || oldDelegate.sunset != sunset || oldDelegate.iconSize != iconSize;
}