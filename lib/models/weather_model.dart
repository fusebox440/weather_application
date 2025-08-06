// lib/models/weather_model.dart

class WeatherModel {
  final String cityName;
  final double temperature;
  final String weatherMain;
  final String description;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final int sunrise;
  final int sunset;
  final double? seaLevel; // Added this new property

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.weatherMain,
    required this.description,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.sunrise,
    required this.sunset,
    this.seaLevel, // Updated constructor
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      temperature: (json['main']['temp'] as num).toDouble(),
      weatherMain: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      pressure: json['main']['pressure'],
      sunrise: json['sys']['sunrise'],
      sunset: json['sys']['sunset'],
      seaLevel: (json['main']['sea_level'] as num?)?.toDouble(), // Updated factory to parse it
    );
  }
}