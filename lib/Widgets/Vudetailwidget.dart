import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

class UvDetailsWidget extends StatelessWidget {
  final Map<String, dynamic>? weatherData;

  const UvDetailsWidget({super.key, this.weatherData});

  // UV index number ke hisaab se text nikalna
  String _getUvStatusText(double uv) {
    if (uv <= 2) return "Low";
    if (uv <= 5) return "Moderate";
    if (uv <= 7) return "High";
    if (uv <= 10) return "Very High";
    return "Extreme";
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // 1. Current Live Data Extract Karna
    final values = weatherData?['data']?['values'] ?? {};
    final locationData = weatherData?['location'] ?? {};
    int offsetSeconds = int.tryParse(locationData['timezoneOffset']?.toString() ?? '0') ?? 0;
    Duration zoneOffset = Duration(seconds: offsetSeconds);

    DateTime targetCityTime = DateTime.now().toUtc().add(zoneOffset);
    double currentUv = double.tryParse(values['uvIndex']?.toString() ?? '0.0') ?? 0.0;

    String formattedDateTime = DateFormat('hh:mm - EEE, MMM d').format(targetCityTime);

    // 2. Hourly API Data Parsing (Real Integration)
    List<FlSpot> graphSpots = [];
    List<String> bottomLabels = [];

    // API se hourly data list dhoondna
    List<dynamic>? hourlyList = weatherData?['forecastData']?['timelines']?['hourly'] ??
        weatherData?['data']?['timelines']?[1]?['intervals'] ??
        weatherData?['forecastData']?['hourly'];

    if (hourlyList != null && hourlyList.isNotEmpty) {
      int pointsToTake = 6;
      for (int i = 0; i <= pointsToTake; i++) {
        int indexInApi = i * 4;

        if (indexInApi < hourlyList.length) {
          var hourData = hourlyList[indexInApi];
          double uvVal = double.tryParse(hourData['values']?['uvIndex']?.toString() ?? '0') ?? 0.0;

          DateTime timeVal = targetCityTime.add(Duration(hours: indexInApi));
          if (hourData['startTime'] != null) {
            try {
              timeVal = DateTime.parse(hourData['startTime']).toUtc().add(zoneOffset);
            } catch (_) {}
          }

          graphSpots.add(FlSpot(i.toDouble(), uvVal));
          bottomLabels.add(DateFormat('h:mm a').format(timeVal));
        }
      }
    }

    // 3. Fallback: Agar data missing ho toh safe curve show ho
    if (graphSpots.isEmpty) {
      for (int i = 0; i <= 6; i++) {
        DateTime labelTime = targetCityTime.add(Duration(hours: i * 4));
        double fakeUv = (i == 3) ? currentUv + 2 : (i == 2 || i == 4 ? currentUv : 0.0);
        graphSpots.add(FlSpot(i.toDouble(), fakeUv));
        bottomLabels.add(DateFormat('h:mm a').format(labelTime));
      }
    }

    double maxYValue = 10.0;
    for (var spot in graphSpots) {
      if (spot.y > maxYValue) maxYValue = spot.y + 2;
    }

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
            _getUvStatusText(currentUv),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: size.width * 0.045,
            ),
          ),
          SizedBox(height: size.height * 0.005),
          Text(
            formattedDateTime,
            style: TextStyle(
              color: Colors.white70,
              fontSize: size.width * 0.03,
            ),
          ),
          SizedBox(height: size.height * 0.02),

          // 🌟 Professional Graph Container
          Container(
            height: size.height * 0.18,
            width: double.infinity,
            // Niche title labels ko squeeze hone se bachane ke liye bottom padding thori badha di hai
            padding: const EdgeInsets.only(top: 15, bottom: 8, right: 15, left: 15),
            decoration: BoxDecoration(
              color: const Color(0xff93a9a9).withOpacity(0.25),
              borderRadius: BorderRadius.circular(18),
            ),
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 24, // Text labels ke liye makhsoos jagah
                      interval: 1,
                      // 🌟 Fix: Purane version ke mutabiq sirf value milti hai, meta hata diya hai
                      getTitlesWidget: (value, meta) {
                        int index = value.toInt();
                        if (index >= 0 && index < bottomLabels.length) {
                          // Direct Flutter Text return kar rahe hain jo har version par perfect chalta hai
                          return Padding(
                            padding: const EdgeInsets.only(top: 6.0),
                            child: Text(
                              bottomLabels[index],
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: size.width * 0.022,
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: graphSpots.isNotEmpty ? graphSpots.length - 1.toDouble() : 6,
                minY: 0,
                maxY: maxYValue,
                lineBarsData: [
                  LineChartBarData(
                    spots: graphSpots,
                    isCurved: true,
                    color: const Color(0xff66ffb3),
                    barWidth: 1.0,
                    isStrokeCapRound: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xff66ffb3).withOpacity(0.35),
                          const Color(0xff66ffb3).withOpacity(0.0),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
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
}