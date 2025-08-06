// lib/ui/widgets/weather_details_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_icons/weather_icons.dart';

class WeatherDetailsBottomSheet extends StatelessWidget {
  final WeatherModel weather;

  const WeatherDetailsBottomSheet({super.key, required this.weather});

  String _formatTime(int timestamp) {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true).toLocal();
    return DateFormat.jm().format(dateTime); // e.g., "6:00 PM"
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
      decoration: const BoxDecoration(
        color: Color(0xFF2E3B5C), // Dark blue color for the sheet
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 4,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.white54,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Weather Details',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),
          _buildDetailRow(
            icon: WeatherIcons.sunrise,
            label: 'Sunrise',
            value: _formatTime(weather.sunrise),
          ),
          _buildDetailRow(
            icon: WeatherIcons.sunset,
            label: 'Sunset',
            value: _formatTime(weather.sunset),
          ),
          _buildDetailRow(
            icon: WeatherIcons.barometer,
            label: 'Pressure',
            value: '${weather.pressure} hPa',
          ),
          _buildDetailRow(
            icon: WeatherIcons.humidity,
            label: 'Humidity',
            value: '${weather.humidity}%',
          ),
          _buildDetailRow(
            icon: WeatherIcons.strong_wind,
            label: 'Wind Speed',
            value: '${weather.windSpeed.toStringAsFixed(1)} km/h',
          ),
          _buildDetailRow(
            icon: Icons.compress,
            label: 'Air Density',
            value: '${weather.seaLevel ?? 'N/A'} hPa',
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({required IconData icon, required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ),
          Text(
            value,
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