// lib/services/weather_provider.dart

import 'package:flutter/material.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/models/hourly_weather_model.dart';
import 'package:weather_app/models/daily_weather_model.dart';
import 'package:weather_app/services/favorites_manager.dart';
import 'package:weather_app/services/weather_api_client.dart'; // Import the new client

class WeatherProvider with ChangeNotifier {
  WeatherModel? _weatherData;
  List<HourlyWeatherModel> _hourlyForecast = [];
  List<DailyWeatherModel> _dailyForecast = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isFavorite = false;

  final WeatherApiClient _weatherApiClient = WeatherApiClient(); // Instantiate the client

  WeatherModel? get weatherData => _weatherData;
  List<HourlyWeatherModel> get hourlyForecast => _hourlyForecast;
  List<DailyWeatherModel> get dailyForecast => _dailyForecast;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isFavorite => _isFavorite;

  void setErrorMessage(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  bool isDaytime() {
    if (_weatherData == null) return true;
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return now >= _weatherData!.sunrise && now < _weatherData!.sunset;
  }

  Future<void> _checkFavoriteStatus() async {
    if (_weatherData != null) {
      final favorites = await FavoritesManager.getFavorites();
      _isFavorite = favorites.contains(_weatherData!.cityName);
      notifyListeners();
    }
  }

  Future<void> toggleFavoriteStatus() async {
    if (_weatherData == null) return;
    if (_isFavorite) {
      await FavoritesManager.removeFavorite(_weatherData!.cityName);
    } else {
      await FavoritesManager.addFavorite(_weatherData!.cityName);
    }
    _isFavorite = !_isFavorite;
    notifyListeners();
  }

  Future<void> fetchWeatherByLocation(double lat, double lon) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final jsonData = await _weatherApiClient.fetchCurrentWeather(lat, lon);
      _weatherData = WeatherModel.fromJson(jsonData);
      await _checkFavoriteStatus();
    } catch (e) {
      _errorMessage = 'An error occurred fetching current weather: $e';
    } finally {
      notifyListeners();
    }
  }

  Future<void> fetchWeatherByCityName(String cityName) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final jsonData = await _weatherApiClient.fetchCurrentWeatherByCityName(cityName);
      _weatherData = WeatherModel.fromJson(jsonData);
      await _checkFavoriteStatus();
    } catch (e) {
      _errorMessage = 'An error occurred fetching current weather for $cityName: $e';
    } finally {
      notifyListeners();
    }
  }

  Future<void> fetchForecastData(double lat, double lon) async {
    _isLoading = true;
    _errorMessage = null;
    _hourlyForecast = [];
    _dailyForecast = [];
    notifyListeners();

    try {
      final jsonData = await _weatherApiClient.fetchForecastData(lat, lon);

      if (jsonData['hourly'] != null) {
        _hourlyForecast = (jsonData['hourly'] as List)
            .map((item) => HourlyWeatherModel.fromJson(item))
            .toList();
      }

      if (jsonData['daily'] != null) {
        _dailyForecast = (jsonData['daily'] as List)
            .map((item) => DailyWeatherModel.fromJson(item))
            .toList();
      }
    } catch (e) {
      _errorMessage = 'An error occurred fetching forecast data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}