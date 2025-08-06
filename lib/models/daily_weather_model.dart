// lib/models/daily_weather_model.dart

class DailyWeatherModel {
  final int dt;
  final double tempMin;
  final double tempMax;
  final String weatherMain;
  final String weatherIcon;

  DailyWeatherModel({
    required this.dt,
    required this.tempMin,
    required this.tempMax,
    required this.weatherMain,
    required this.weatherIcon,
  });

  factory DailyWeatherModel.fromJson(Map<String, dynamic> json) {
    return DailyWeatherModel(
      dt: json['dt'],
      tempMin: (json['temp']['min'] as num).toDouble(),
      tempMax: (json['temp']['max'] as num).toDouble(),
      weatherMain: json['weather'][0]['main'],
      weatherIcon: json['weather'][0]['icon'],
    );
  }
}