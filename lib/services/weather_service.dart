import 'dart:convert';

import 'package:crop_d_ai2/constants/api_keys.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  /// GET CURRENT LOCATION
  Future<String> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    /// CHECK LOCATION SERVICE
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception("Location services are disabled");
    }

    /// CHECK PERMISSION
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permissions are permanently denied");
    }

    /// GET POSITION
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    /// RETURN LATITUDE & LONGITUDE
    return "${position.latitude},${position.longitude}";
  }

  /// FETCH WEATHER
  Future<Map<String, dynamic>> fetchWeather() async {
    try {
      final apiKey = ApiKeys.weatherApiKey;

      final location = await getCurrentLocation();

      final url = Uri.parse(
        "https://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$location&days=1&aqi=yes",
      );

      final response = await http.get(url);

      final data = jsonDecode(response.body);

      print(data);

      if (data.containsKey('error')) {
        throw Exception(data['error']['message']);
      }

      return data;
    } catch (e) {
      throw Exception("Weather fetch failed: $e");
    }
  }
}
