// lib/ui/widgets/daily_forecast_card.dart

import 'package:flutter/material.dart';
import 'package:weather_app/models/daily_weather_model.dart';
import 'package:weather_app/utils/icon_mapper.dart';
import 'package:weather_app/utils/date_formatter.dart';
import 'package:weather_icons/weather_icons.dart';

class DailyForecastCard extends StatelessWidget {
  final DailyWeatherModel forecast;

  const DailyForecastCard({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 50,
            child: Text(
              formatTimestampToDay(forecast.dt),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          BoxedIcon(getWeatherIcon(forecast.weatherMain), size: 24, color: Colors.white),
          const SizedBox(width: 20),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "${forecast.tempMin.toStringAsFixed(0)}°C",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  "${forecast.tempMax.toStringAsFixed(0)}°C",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}