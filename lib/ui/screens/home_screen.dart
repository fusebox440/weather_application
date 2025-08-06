// lib/ui/screens/home_screen.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/services/weather_provider.dart';
import 'package:weather_app/ui/widgets/weather_detail_card.dart';
import 'package:weather_app/utils/icon_mapper.dart';
import 'package:weather_app/utils/gradient_mapper.dart';
import 'package:weather_app/ui/widgets/hourly_forecast_card.dart';
import 'package:weather_app/ui/widgets/daily_forecast_card.dart';
import 'package:weather_app/ui/widgets/hourly_temperature_chart.dart';
import 'package:weather_app/ui/widgets/weather_details_bottom_sheet.dart';
import 'package:weather_icons/weather_icons.dart';
import 'package:weather_app/models/weather_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _handleRefresh(BuildContext context) async {
    final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        weatherProvider.setErrorMessage('Location permissions are denied.');
        return;
      }
    }

    if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
      try {
        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.low);
        await weatherProvider.fetchWeatherByLocation(position.latitude, position.longitude);
        await weatherProvider.fetchForecastData(position.latitude, position.longitude);
      } catch (e) {
        weatherProvider.setErrorMessage('Could not get location. Please check your settings.');
      }
    }
  }

  void _showDetailsBottomSheet(BuildContext context, WeatherModel weather) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return WeatherDetailsBottomSheet(weather: weather);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.weatherData;
    final hourlyForecast = weatherProvider.hourlyForecast;
    final dailyForecast = weatherProvider.dailyForecast;

    if (weatherProvider.isLoading && weather == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    if (weatherProvider.errorMessage != null) {
      return Scaffold(
        body: Center(child: Text(weatherProvider.errorMessage!)),
      );
    }
    if (weather == null) {
      return const Scaffold(
        body: Center(child: Text("No weather data available")),
      );
    }

    final isDay = weatherProvider.isDaytime();
    final gradientColors = getGradientColors(weather.weatherMain, isDay);

    final isTablet = MediaQuery.of(context).size.width > 600;

    Widget mainContent = SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Main Weather Card
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Hero(
                        tag: 'weather-icon',
                        child: BoxedIcon(getWeatherIcon(weather.weatherMain), size: 60, color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            weather.cityName,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              weatherProvider.toggleFavoriteStatus();
                            },
                            child: Icon(
                              weatherProvider.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: weatherProvider.isFavorite ? Colors.redAccent : Colors.white,
                              size: 28,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${weather.temperature.toStringAsFixed(1)}°C",
                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Feels like: ${weather.feelsLike.toStringAsFixed(1)}°C",
                        style: const TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          WeatherDetailCard(
                            icon: WeatherIcons.humidity,
                            value: "${weather.humidity}%",
                            label: "Humidity",
                          ),
                          WeatherDetailCard(
                            icon: WeatherIcons.strong_wind,
                            value: "${weather.windSpeed.toStringAsFixed(1)} km/h",
                            label: "Wind",
                          ),
                          WeatherDetailCard(
                            icon: WeatherIcons.barometer,
                            value: "${weather.pressure} hPa",
                            label: "Pressure",
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "Condition: ${weather.description}",
                        style: const TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _showDetailsBottomSheet(context, weather),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.2),
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                "Show More Details",
                style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );

    Widget forecastContent = SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            // Hourly Forecast Section
            if (hourlyForecast.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "Hourly Forecast",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 120, // Give it a fixed height
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: hourlyForecast.length,
                      itemBuilder: (context, index) {
                        if (index < 24) {
                          return HourlyForecastCard(forecast: hourlyForecast[index]);
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Hourly Temperature Chart
                  HourlyTemperatureChart(hourlyForecast: hourlyForecast),
                ],
              ),
            const SizedBox(height: 20),
            // Daily Forecast Section
            if (dailyForecast.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      "7-Day Forecast",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true, // Takes up only the space it needs
                    physics: const NeverScrollableScrollPhysics(), // Disables nested scrolling
                    itemCount: dailyForecast.length,
                    itemBuilder: (context, index) {
                      return DailyForecastCard(forecast: dailyForecast[index]);
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/manual-location');
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: RefreshIndicator(
        onRefresh: () => _handleRefresh(context),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: gradientColors,
            ),
          ),
          child: isTablet
              ? Row(
            children: [
              Expanded(child: mainContent),
              Expanded(child: forecastContent),
            ],
          )
              : Column(
            children: [
              Expanded(child: mainContent),
              Expanded(child: forecastContent),
            ],
          ),
        ),
      ),
    );
  }
}