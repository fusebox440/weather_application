// lib/ui/widgets/hourly_forecast_card.dart

import 'package:flutter/material.dart';
import 'package:weather_app/models/hourly_weather_model.dart';
import 'package:weather_app/utils/icon_mapper.dart';
import 'package:weather_app/utils/date_formatter.dart';
import 'package:weather_icons/weather_icons.dart';

class HourlyForecastCard extends StatelessWidget {
  final HourlyWeatherModel forecast;

  const HourlyForecastCard({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            formatTimestampToTime(forecast.dt),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          BoxedIcon(getWeatherIcon(forecast.weatherMain), size: 24, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            "${forecast.temperature.toStringAsFixed(0)}°C",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}