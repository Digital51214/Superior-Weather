import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

class WeatherApiService {
  static String? _tomorrowApiKey;
  static String? _twitchClientId;
  static String? _twitchClientSecret;
  static String? _twitchAccessToken;

  static Future<void> loadKeysFromFirestore() async {
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('secrets')
          .doc('api_keys')
          .get();

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data != null) {
          _tomorrowApiKey = data['tomorrow_key'] ?? data['tomorrow_api_key'] ?? data['apiKey'];
          _twitchClientId = data['twitch_client_id'] ?? data['twitch_client'];
          _twitchClientSecret = data['twitch_secret'] ?? data['twitch_client_secret'];
          print("✔ Superior Weather Keys Loaded Successfully!");
        }
      } else {
        print("❌ Error: Firestore mein 'secrets' collection ya 'api_keys' document nahi mila!");
      }
    } catch (e) {
      print("❌ Error loading keys from Firestore: $e");
    }
  }
// WeatherApiService.dart mein isko replace karein
  static Future<Map<String, dynamic>?> getCurrentWeather(double lat, double lon) async {
    if (_tomorrowApiKey == null) await loadKeysFromFirestore();

    // 🌟 FIX: AQI aur baqi saari gases (pollutants) ki fields add kar di hain
    final fields = "temperature,weatherCode,windSpeed,windDirection,humidity,epaAqi,particulateMatter25,particulateMatter10,o3,so2,co";

    final url = Uri.parse(
        'https://api.tomorrow.io/v4/weather/realtime?location=$lat,$lon&apikey=$_tomorrowApiKey&units=metric&fields=$fields');

    final response = await http.get(url);
    if (response.statusCode == 200) return json.decode(response.body);

    print("API Error (Realtime): ${response.body}");
    return null;
  }
// WeatherApiService.dart mein is method ko replace karein
  static Future<Map<String, dynamic>?> getForecast(double lat, double lon) async {
    if (_tomorrowApiKey == null) await loadKeysFromFirestore();

    // 🌟 FIX: timesteps mein 1h aur 1d dono mangwaye hain taake Hourly aur Moon Phase dono chalein
    final url = Uri.parse(
        'https://api.tomorrow.io/v4/weather/forecast?location=$lat,$lon&apikey=$_tomorrowApiKey&units=metric&timesteps=1h,1d');

    final response = await http.get(url);
    if (response.statusCode == 200) return json.decode(response.body);
    print("API Error: ${response.body}");
    return null;
  }
  // ✅ NAYA — Yesterday ka hourly data
  static Future<Map<String, dynamic>?> getRecentHistory(double lat, double lon) async {
    if (_tomorrowApiKey == null) await loadKeysFromFirestore();
    final url = Uri.parse(
        'https://api.tomorrow.io/v4/weather/history/recent?location=$lat,$lon&apikey=$_tomorrowApiKey&units=metric&timesteps=1h');
    final response = await http.get(url);
    if (response.statusCode == 200) return json.decode(response.body);
    return null;
  }

  static Future<Map<String, dynamic>?> getAlerts(double lat, double lon) async {
    if (_tomorrowApiKey == null) await loadKeysFromFirestore();
    final url = Uri.parse(
        'https://api.tomorrow.io/v4/events?location=$lat,$lon&apikey=$_tomorrowApiKey&insights=precipitation');
    final response = await http.get(url);
    if (response.statusCode == 200) return json.decode(response.body);
    return null;
  }

  static Future<Map<String, dynamic>?> getOpenMeteo(double lat, double lon) async {
    final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true&hourly=temperature_2m,precipitation,windspeed_10m,weathercode&daily=temperature_2m_max,temperature_2m_min,precipitation_sum&timezone=auto');
    final response = await http.get(url);
    if (response.statusCode == 200) return json.decode(response.body);
    return null;
  }

  static Future<Map<String, dynamic>?> getRadarFrames() async {
    final url = Uri.parse('https://api.rainviewer.com/public/weather-maps.json');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final host = data['host'] ?? 'https://tilecache.rainviewer.com';

      List pastFrames = (data['radar']['past'] ?? []).map((f) => {
        'time': f['time'],
        'path': f['path'],
        'url': '$host${f['path']}/256/{z}/{x}/{y}/2/1_1.png',
      }).toList();

      List futureFrames = (data['radar']['nowcast'] ?? []).map((f) => {
        'time': f['time'],
        'path': f['path'],
        'url': '$host${f['path']}/256/{z}/{x}/{y}/2/1_1.png',
      }).toList();

      return {
        'host': host,
        'past_frames': pastFrames,
        'future_frames': futureFrames,
      };
    }
    return null;
  }

  static Future<List<dynamic>?> searchLocation(String city) async {
    final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$city&format=json&limit=5&addressdetails=1');
    final response = await http.get(url, headers: {
      'User-Agent': 'SuperiorWeatherApp/1.0',
    });

    if (response.statusCode == 200) {
      List results = json.decode(response.body);
      return results.map((place) => {
        'name': place['display_name'],
        'lat': double.tryParse(place['lat'].toString()),
        'lon': double.tryParse(place['lon'].toString()),
        'city': place['address']['city'] ??
            place['address']['town'] ??
            place['address']['village'],
        'country': place['address']['country'],
      }).toList();
    }
    return null;
  }

  static Future<String?> _getTwitchAccessToken() async {
    if (_twitchAccessToken != null) return _twitchAccessToken;
    if (_twitchClientId == null) await loadKeysFromFirestore();

    final url = Uri.parse('https://id.twitch.tv/oauth2/token');
    final response = await http.post(url, body: {
      'client_id': _twitchClientId,
      'client_secret': _twitchClientSecret,
      'grant_type': 'client_credentials',
    });

    if (response.statusCode == 200) {
      _twitchAccessToken = json.decode(response.body)['access_token'];
      return _twitchAccessToken;
    }
    return null;
  }

  static Future<Map<String, dynamic>?> getTwitchStreamInfo(String channelName) async {
    final token = await _getTwitchAccessToken();
    if (token == null || _twitchClientId == null) return null;

    final url = Uri.parse('https://api.twitch.tv/helix/streams?user_login=$channelName');
    final response = await http.get(url, headers: {
      'Client-ID': _twitchClientId!,
      'Authorization': 'Bearer $token',
    });

    if (response.statusCode == 200) {
      final data = json.decode(response.body)['data'];
      if (data.isEmpty) {
        return {
          'live': false,
          'embed_url': 'https://player.twitch.tv/?channel=$channelName&parent=localhost',
        };
      }
      final stream = data[0];
      return {
        'live': true,
        'title': stream['title'],
        'viewer_count': stream['viewer_count'],
        'thumbnail_url': stream['thumbnail_url']
            .toString()
            .replaceAll('{width}', '640')
            .replaceAll('{height}', '360'),
        'embed_url': 'https://player.twitch.tv/?channel=$channelName&parent=localhost',
      };
    }
    return null;
  }
}