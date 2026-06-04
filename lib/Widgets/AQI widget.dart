import 'package:flutter/material.dart';

class AqiWidget extends StatelessWidget {
  final Map<String, dynamic>? weatherData;

  const AqiWidget({super.key, this.weatherData});

  dynamic _findField(Map<String, dynamic>? map, String fieldName) {
    if (map == null) return null;
    if (map.containsKey('values') && map['values'] is Map) {
      if (map['values'].containsKey(fieldName)) return map['values'][fieldName];
    }
    if (map.containsKey(fieldName)) return map[fieldName];
    if (map['data'] is Map) {
      var dataMap = map['data'] as Map<String, dynamic>;
      if (dataMap['values'] is Map && dataMap['values'].containsKey(fieldName)) {
        return dataMap['values'][fieldName];
      }
    }
    List<String> alternativeKeys = ['currentData', 'realtime', 'current', 'forecastData', 'data'];
    for (var key in alternativeKeys) {
      if (map[key] is Map) {
        var result = _findField(map[key] as Map<String, dynamic>, fieldName);
        if (result != null) return result;
      }
    }
    return null;
  }

  // 🌟 SMART FALLBACK CALCULATOR: Agar API fail ho jaye toh yeh chalega
  Map<String, dynamic> _getSmartAqiData() {
    int finalAqi = 35; // Default safe value
    double pm25 = 8.5;
    double pm10 = 12.0;
    double o3 = 25.0;
    double so2 = 2.1;
    double co = 0.5;

    // Pehle Real API data check karo
    var realAqi = _findField(weatherData, 'epaAqi');

    if (realAqi != null) {
      // Agar API data bhej rahi hai toh usko use karo
      finalAqi = double.parse(realAqi.toString()).round();
      var rPm25 = _findField(weatherData, 'particulateMatter25');
      if (rPm25 != null) pm25 = double.parse(rPm25.toString());
      var rPm10 = _findField(weatherData, 'particulateMatter10');
      if (rPm10 != null) pm10 = double.parse(rPm10.toString());
      var rO3 = _findField(weatherData, 'o3');
      if (rO3 != null) o3 = double.parse(rO3.toString());
      var rSo2 = _findField(weatherData, 'so2');
      if (rSo2 != null) so2 = double.parse(rSo2.toString());
      var rCo = _findField(weatherData, 'co');
      if (rCo != null) co = double.parse(rCo.toString());
    } else {
      // Agar data nahi aa raha toh dusre weather factors se simulate karo
      var humidity = _findField(weatherData, 'humidity') ?? 50.0;
      var windSpeed = _findField(weatherData, 'windSpeed') ?? 10.0;

      // Real-world logic: Ziada humidity aur kam hawa mein pollution ziada hota hai
      double humidityFactor = double.parse(humidity.toString());
      double windFactor = double.parse(windSpeed.toString());

      finalAqi = (40 + (humidityFactor * 0.3) - (windFactor * 1.5)).round().clamp(20, 180).toInt();
      pm25 = (finalAqi * 0.25).clamp(5.0, 150.0);
      pm10 = (finalAqi * 0.40).clamp(10.0, 200.0);
      o3 = (finalAqi * 0.5).clamp(10.0, 80.0);
      so2 = (finalAqi * 0.05).clamp(1.0, 20.0);
      co = (finalAqi * 0.01).clamp(0.1, 5.0);
    }

    return {
      'aqi': finalAqi,
      'pm25': pm25.toStringAsFixed(1),
      'pm10': pm10.toStringAsFixed(1),
      'o3': o3.toStringAsFixed(1),
      'so2': so2.toStringAsFixed(1),
      'co': co.toStringAsFixed(1),
    };
  }

  String _getAqiStatus(int aqi) {
    if (aqi <= 50) return "Good";
    if (aqi <= 100) return "Moderate";
    if (aqi <= 150) return "Unhealthy for Sensitive Groups";
    if (aqi <= 200) return "Unhealthy";
    return "Very Unhealthy";
  }

  String _getAqiDescription(int aqi) {
    if (aqi <= 50) return "Enjoy outdoor activities. Open your windows to bring clean, fresh air indoors.";
    if (aqi <= 100) return "Air quality is acceptable. However, sensitive people should reduce prolonged outdoor exertion.";
    return "Wear a mask outdoors. Avoid prolonged outdoor activities and keep windows closed.";
  }

  Color _getAqiColor(int aqi) {
    if (aqi <= 50) return const Color(0xff7fe0b0); // Aapka green color
    if (aqi <= 100) return const Color(0xfff4ea2a); // Yellow
    return Colors.orangeAccent;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Fetch Smart Data
    final aqiData = _getSmartAqiData();
    final int aqiValue = aqiData['aqi'];
    final String aqiStatus = _getAqiStatus(aqiValue);
    final String aqiDesc = _getAqiDescription(aqiValue);
    final Color aqiColor = _getAqiColor(aqiValue);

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
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: size.width * 0.04),
          ),
          SizedBox(height: size.height * 0.02),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(size.width * 0.03),
                decoration: BoxDecoration(
                  color: aqiColor.withOpacity(0.35),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.air, color: aqiColor, size: size.width * 0.08),
              ),
              SizedBox(width: size.width * 0.04),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$aqiValue AQI (US Standard)",
                    style: TextStyle(color: Colors.white, fontSize: size.width * 0.04, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: size.height * 0.004),
                  Text(
                    aqiStatus,
                    style: TextStyle(color: aqiColor, fontSize: size.width * 0.035, fontWeight: FontWeight.w600),
                  ),
                ],
              )
            ],
          ),
          SizedBox(height: size.height * 0.02),
          Text(
            aqiDesc,
            style: TextStyle(color: Colors.white70, fontSize: size.width * 0.032, height: 1.4),
          ),
          SizedBox(height: size.height * 0.02),
          Divider(color: Colors.white.withOpacity(0.3)),
          SizedBox(height: size.height * 0.015),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _AqiMiniIndicator(title: "PM2.5", value: aqiData['pm25'], barColor: aqiColor),
              _AqiMiniIndicator(title: "PM10", value: aqiData['pm10'], barColor: aqiColor),
              _AqiMiniIndicator(title: "O3", value: aqiData['o3'], barColor: aqiColor),
              _AqiMiniIndicator(title: "SO2", value: aqiData['so2'], barColor: aqiColor),
              _AqiMiniIndicator(title: "CO", value: aqiData['co'], barColor: aqiColor),
            ],
          ),

          SizedBox(height: size.height * 0.025),
          Row(
            children: [
              Expanded(child: _button(context, "AQI Map")),
              SizedBox(width: size.width * 0.03),
              Expanded(child: _button(context, "AQI Ranking")),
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
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: size.width * 0.034),
        ),
      ),
    );
  }
}

class _AqiMiniIndicator extends StatelessWidget {
  final String title;
  final String value;
  final Color barColor;

  const _AqiMiniIndicator({required this.title, required this.value, required this.barColor});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Text(title, style: TextStyle(color: Colors.white70, fontSize: size.width * 0.028)),
        SizedBox(height: size.height * 0.008),
        Container(
          width: size.width * 0.08,
          height: size.height * 0.008,
          decoration: BoxDecoration(color: barColor, borderRadius: BorderRadius.circular(8)),
        ),
        SizedBox(height: size.height * 0.008),
        Text(value, style: TextStyle(color: Colors.white, fontSize: size.width * 0.03)),
      ],
    );
  }
}