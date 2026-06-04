import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:superior_weather/Widgets/AQI%20widget.dart';
import 'package:superior_weather/Widgets/CurrentWeatherWidget.dart';
import 'package:superior_weather/Widgets/ForecastsectionWidget.dart';
import 'package:superior_weather/Widgets/InfocardRow.dart';
import 'package:superior_weather/Widgets/Newscardwidget.dart';
import 'package:superior_weather/Widgets/Vudetailwidget.dart';
import 'package:superior_weather/Widgets/detailgridwidget.dart';
import 'package:superior_weather/Widgets/moonphareswidget.dart';
import 'package:superior_weather/Widgets/sunconditionwidget.dart';
import 'package:superior_weather/Widgets/topheaderwidget.dart';

import '../model/weather_api_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Map<String, dynamic>?> weatherDataFuture;

  String currentCityName = "Multan, PK";
  double currentLat = 30.24;
  double currentLng = 71.49;

  bool isFahrenheit = true;

  void toggleTemperatureUnit() {
    setState(() {
      isFahrenheit = !isFahrenheit;
    });
  }

  @override
  void initState() {
    super.initState();
    weatherDataFuture = _loadKeysAndFetchWeather();
  }

  // 🌟 PULL TO REFRESH LOGIC
  Future<void> _handleRefresh() async {
    setState(() {
      weatherDataFuture = _loadKeysAndFetchWeather();
    });
    // Jab tak naya data na aaye, spinner ghoomta rahega
    await weatherDataFuture;
  }

  Future<Map<String, dynamic>?> _loadKeysAndFetchWeather() async {
    try {
      await WeatherApiService.loadKeysFromFirestore();
      final weatherData = await WeatherApiService.getCurrentWeather(currentLat, currentLng);

      if (weatherData != null) {
        try {
          final meteoData = await WeatherApiService.getOpenMeteo(currentLat, currentLng);
          if (meteoData != null && meteoData['utc_offset_seconds'] != null) {
            weatherData['location'] ??= {};
            (weatherData['location'] as Map<String, dynamic>)['timezoneOffset'] =
            meteoData['utc_offset_seconds'];
          }
        } catch (_) {}

        try {
          final forecastData = await WeatherApiService.getForecast(currentLat, currentLng);
          if (forecastData != null) {
            weatherData['forecastData'] = forecastData;
          }
        } catch (_) {}

        try {
          final historyData = await WeatherApiService.getRecentHistory(currentLat, currentLng);
          if (historyData != null) {
            weatherData['historyData'] = historyData;
          }
        } catch (_) {}
      }

      return weatherData;
    } catch (e) {
      debugPrint("Data load hone mein error aaya: $e");
      return null;
    }
  }

  Future<List<dynamic>> _searchCitiesFromApi(String query) async {
    if (query.isEmpty || query.length < 3) return [];
    try {
      final url = Uri.parse(
          'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5&addressdetails=1&accept-language=en');
      final response = await http.get(url, headers: {
        'User-Agent': 'SuperiorWeatherApp/1.0',
      });
      if (response.statusCode == 200) {
        return json.decode(response.body) as List<dynamic>;
      }
    } catch (e) {
      debugPrint("City search error: $e");
    }
    return [];
  }

  void _showCitySearchBottomSheet() {
    final TextEditingController searchController = TextEditingController();
    List<dynamic> apiSearchResults = [];
    bool isSearching = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xff1a2536).withOpacity(0.95),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final localSize = MediaQuery.of(context).size;
            return Padding(
              padding: EdgeInsets.only(
                top: localSize.height * 0.025,
                left: localSize.width * 0.05,
                right: localSize.width * 0.05,
                bottom: MediaQuery.of(context).viewInsets.bottom + localSize.height * 0.025,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: localSize.width * 0.12,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.white30,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: localSize.height * 0.02),
                  Text(
                    "Global Location Search",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: localSize.width * 0.045,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: localSize.height * 0.018),
                  TextField(
                    controller: searchController,
                    style: TextStyle(color: Colors.white, fontSize: localSize.width * 0.038),
                    decoration: InputDecoration(
                      hintText: "Type city name...",
                      hintStyle: const TextStyle(color: Colors.white54),
                      prefixIcon: Icon(Icons.search,
                          color: const Color(0xff7fe0b0), size: localSize.width * 0.055),
                      suffixIcon: isSearching
                          ? Padding(
                        padding: EdgeInsets.all(localSize.width * 0.03),
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: const Color(0xff7fe0b0)),
                      )
                          : null,
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.12),
                      contentPadding: EdgeInsets.symmetric(
                          vertical: localSize.height * 0.015,
                          horizontal: localSize.width * 0.04),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) async {
                      if (value.length >= 3) {
                        setSheetState(() => isSearching = true);
                        var results = await _searchCitiesFromApi(value);
                        setSheetState(() {
                          apiSearchResults = results;
                          isSearching = false;
                        });
                      } else {
                        setSheetState(() => apiSearchResults = []);
                      }
                    },
                  ),
                  SizedBox(height: localSize.height * 0.02),
                  Container(
                    constraints: BoxConstraints(maxHeight: localSize.height * 0.38),
                    child: apiSearchResults.isEmpty
                        ? Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: localSize.height * 0.03),
                        child: Text(
                          searchController.text.length < 3
                              ? "Type at least 3 letters..."
                              : "No global city found.",
                          style: TextStyle(
                              color: Colors.white38,
                              fontSize: localSize.width * 0.035),
                        ),
                      ),
                    )
                        : ListView.builder(
                      shrinkWrap: true,
                      itemCount: apiSearchResults.length,
                      itemBuilder: (context, index) {
                        final place = apiSearchResults[index];
                        String displayName = place['display_name'] ?? "Unknown";
                        String shortName = place['address']['city'] ??
                            place['address']['town'] ??
                            displayName.split(',')[0];
                        String country = place['address']['country'] ?? "";
                        String listTitle = "$shortName, $country";

                        return ListTile(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: localSize.width * 0.01,
                              vertical: localSize.height * 0.002),
                          leading: Icon(Icons.public,
                              color: const Color(0xff7fe0b0),
                              size: localSize.width * 0.06),
                          title: Text(listTitle,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  fontSize: localSize.width * 0.038)),
                          subtitle: Text(displayName,
                              style: TextStyle(
                                  color: Colors.white38,
                                  fontSize: localSize.width * 0.028),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          onTap: () {
                            Navigator.pop(context);
                            setState(() {
                              currentCityName = listTitle;
                              currentLat = double.parse(place['lat'].toString());
                              currentLng = double.parse(place['lon'].toString());
                              weatherDataFuture = _loadKeysAndFetchWeather();
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = MediaQuery.of(context).padding;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: size.height,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/homebackground.png"),
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
        child: FutureBuilder<Map<String, dynamic>?>(
          future: weatherDataFuture,
          builder: (context, snapshot) {
            // 🌟 PRO TRICK: !snapshot.hasData laga diya.
            // Is se jab pull-to-refresh hoga toh full screen loader nahi aayega, sirf top par chota spinner aayega!
            if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
              return const Center(child: CircularProgressIndicator(color: Colors.white));
            }

            if (snapshot.hasError || (!snapshot.hasData && snapshot.connectionState == ConnectionState.done)) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.wifi_off, color: Colors.white, size: size.width * 0.12),
                      SizedBox(height: size.height * 0.02),
                      Text(
                        "Check your internet\nconnection",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: size.width * 0.04),
                      ),
                      SizedBox(height: size.height * 0.02),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.06, vertical: size.height * 0.015),
                        ),
                        onPressed: () =>
                            setState(() => weatherDataFuture = _loadKeysAndFetchWeather()),
                        child: const Text("Retry Again"),
                      ),
                    ],
                  ),
                ),
              );
            }

            final weatherData = snapshot.data!;

            // 🌟 REFRESH INDICATOR WRAPPER
            return RefreshIndicator(
              onRefresh: _handleRefresh,
              color: const Color(0xff7fe0b0),
              backgroundColor: const Color(0xff1a2536),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(), // Important for pull-to-refresh
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.045,
                      vertical: size.height * 0.01,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: size.height * 0.01),
                        TopHeaderWidget(
                            cityName: currentCityName,
                            onLocationTap: _showCitySearchBottomSheet),
                        SizedBox(height: size.height * 0.029),

                        CurrentWeatherWidget(
                          weatherData: weatherData,
                          isFahrenheit: isFahrenheit,
                          onToggleUnit: toggleTemperatureUnit,
                        ),

                        SizedBox(height: size.height * 0.022),
                        InfoCardsRow(weatherData: weatherData),
                        SizedBox(height: size.height * 0.022),
                        ForecastSectionWidget(weatherData: weatherData),
                        SizedBox(height: size.height * 0.022),
                        _buildSectionTitle("Details", size),
                        DetailsGridWidget(
                          weatherData: weatherData,
                          isFahrenheit: isFahrenheit,
                          onToggleUnit: toggleTemperatureUnit,
                        ),
                        SizedBox(height: size.height * 0.022),

                        _buildSectionTitle("Sun condition", size),
                        SunConditionWidget(weatherData: weatherData),
                        SizedBox(height: size.height * 0.022),

                        _buildSectionTitle("UV Details", size),
                        UvDetailsWidget(weatherData: weatherData),
                        SizedBox(height: size.height * 0.022),

                        _buildSectionTitle("Moon Phase", size),
                        MoonPhaseWidget(weatherData: weatherData),
                        SizedBox(height: size.height * 0.022),

                        _buildSectionTitle("AQI", size),
                        AqiWidget(weatherData: weatherData),
                        SizedBox(height: size.height * 0.022),

                        _buildSectionTitle("News", size),
                        const NewsCardWidget(),

                        SizedBox(height: size.height * 0.03 + padding.bottom),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Size size) {
    return Padding(
      padding: EdgeInsets.only(bottom: size.height * 0.015),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: size.width * 0.046,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}