import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../model/weather_api_services.dart';

class Radarscreen extends StatefulWidget {
  const Radarscreen({super.key});

  @override
  State<Radarscreen> createState() => _RadarscreenState();
}

class _RadarscreenState extends State<Radarscreen> {
  late Future<Map<String, dynamic>?> _radarDataFuture;
  String? _currentLiveTileUrl;

  // Starting zoom level track karne ke liye variable
  double _currentZoom = 6.5;

  // Focus Coordinates: Multan
  final LatLng _defaultLocation = const LatLng(30.24, 71.49);

  @override
  void initState() {
    super.initState();
    _radarDataFuture = _loadLiveRadarTile();
  }

  Future<Map<String, dynamic>?> _loadLiveRadarTile() async {
    try {
      final data = await WeatherApiService.getRadarFrames();
      if (data != null && data['past_frames'] != null && data['past_frames'].isNotEmpty) {
        setState(() {
          _currentLiveTileUrl = data['past_frames'].last['url'];
        });
      }
      return data;
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    // 📱 Media Query Sizes for Full Responsiveness
    final size = MediaQuery.of(context).size;
    final paddingTop = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xff0b121e),
      body: SafeArea(
        top: false,
        child: FutureBuilder<Map<String, dynamic>?>(
          future: _radarDataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: Colors.white));
            }

            if (snapshot.hasError || _currentLiveTileUrl == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off, color: Colors.white70, size: size.width * 0.12),
                    SizedBox(height: size.height * 0.015),
                    Text(
                      "Check your internet\nconnection",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: size.width * 0.04,
                      ),
                    ),
                  ],
                ),
              );
            }

            return Stack(
              children: [
                // 1. INTERACTIVE REAL MAP (Strictly English Only Layer)
                FlutterMap(
                  options: MapOptions(
                    initialCenter: _defaultLocation,
                    initialZoom: _currentZoom,
                    maxZoom: 18.0, // Full deep zoom allowed
                    minZoom: 3.0,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all,
                    ),
                    onPositionChanged: (position, hasGesture) {
                      if (position.zoom != null && position.zoom != _currentZoom) {
                        setState(() {
                          _currentZoom = position.zoom!;
                        });
                      }
                    },
                  ),
                  children: [
                    // Base Layer: CartoDB Voyager Server - Strictly Only English Labels Used Worldwide
                    TileLayer(
                      urlTemplate: 'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}{r}.png',
                      subdomains: const ['a', 'b', 'c', 'd'],
                      userAgentPackageName: 'com.superior.weather',
                    ),

                    // Radar Overlay Layer: Sirf tab load hogi jab zoom 7.5 se kam ho
                    if (_currentZoom < 7.5)
                      TileLayer(
                        urlTemplate: _currentLiveTileUrl!,
                        backgroundColor: Colors.transparent,
                        userAgentPackageName: 'com.superior.weather',
                        tileProvider: NetworkTileProvider(
                          headers: {
                            'User-Agent': 'com.superior.weather',
                            'Accept': 'image/webp,image/*,*/*'
                          },
                        ),
                        errorTileCallback: (tile, error, stackTrace) {
                          // Silent catch
                        },
                      ),
                  ],
                ),

                // 2. TOP BAR ITEMS (Logo - Fully Responsive)
                Positioned(
                  top: paddingTop + (size.height * 0.02),
                  left: size.width * 0.05,
                  child: Image.asset(
                    "assets/images/logo.png",
                    width: size.width * 0.28,
                    fit: BoxFit.contain,
                  ),
                ),

                // 3. DYNAMIC STATUS BADGE (Fully Responsive)
                Positioned(
                  top: paddingTop + (size.height * 0.02),
                  right: size.width * 0.05,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: size.width * 0.03,
                        vertical: size.height * 0.008
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xff121b2b).withOpacity(0.85),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: _currentZoom < 7.5 ? const Color(0xff7fe0b0) : Colors.blueAccent,
                          width: 1
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: size.width * 0.02,
                          height: size.width * 0.02,
                          decoration: BoxDecoration(
                            color: _currentZoom < 7.5 ? Colors.red : Colors.blue,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: size.width * 0.015),
                        Text(
                          _currentZoom < 7.5 ? "LIVE RADAR" : "CITY MAP",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: size.width * 0.028,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}