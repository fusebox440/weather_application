// lib/models/hourly_weather_model.dart

class HourlyWeatherModel {
  final int dt;
  final double temperature;
  final String weatherMain;
  final String weatherIcon;

  HourlyWeatherModel({
    required this.dt,
    required this.temperature,
    required this.weatherMain,
    required this.weatherIcon,
  });

  factory HourlyWeatherModel.fromJson(Map<String, dynamic> json) {
    return HourlyWeatherModel(
      dt: json['dt'],
      temperature: (json['temp'] as num).toDouble(),
      weatherMain: json['weather'][0]['main'],
      weatherIcon: json['weather'][0]['icon'],
    );
  }
}