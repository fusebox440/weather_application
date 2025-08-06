// lib/services/weather_api_client.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/api_keys.dart';

class WeatherApiClient {
  Future<dynamic> fetchCurrentWeather(double lat, double lon) async {
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/weather',
      {
        'lat': lat.toString(),
        'lon': lon.toString(),
        'units': 'metric',
        'appid': openWeatherMapApiKey,
      },
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch current weather data: ${response.statusCode}');
    }
  }

  Future<dynamic> fetchCurrentWeatherByCityName(String cityName) async {
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/2.5/weather',
      {
        'q': cityName,
        'units': 'metric',
        'appid': openWeatherMapApiKey,
      },
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch weather data for $cityName: ${response.statusCode}');
    }
  }

  Future<dynamic> fetchForecastData(double lat, double lon) async {
    final uri = Uri.https(
      'api.openweathermap.org',
      '/data/3.0/onecall',
      {
        'lat': lat.toString(),
        'lon': lon.toString(),
        'exclude': 'minutely,current,alerts',
        'units': 'metric',
        'appid': openWeatherMapApiKey,
      },
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch forecast data: ${response.statusCode}');
    }
  }
}