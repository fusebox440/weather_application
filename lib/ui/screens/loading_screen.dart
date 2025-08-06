// lib/ui/screens/loading_screen.dart

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/services/weather_provider.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    _fetchWeatherData();
  }

  Future<void> _fetchWeatherData() async {
    final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        weatherProvider.setErrorMessage('Location permissions are denied.');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      weatherProvider.setErrorMessage('Location permissions are permanently denied.');
      return;
    }

    if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
      try {
        print("Fetching current location...");
        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.low);
        print("Location successfully fetched: Latitude: ${position.latitude}, Longitude: ${position.longitude}");

        await weatherProvider.fetchWeatherByLocation(position.latitude, position.longitude);
        await weatherProvider.fetchForecastData(position.latitude, position.longitude);

        Navigator.pushReplacementNamed(context, '/home');
      } catch (e) {
        print("Failed to get location: $e");
        weatherProvider.setErrorMessage('Could not get location. Please check your settings.');
      }
    } else {
      print("Location permissions were not granted.");
      weatherProvider.setErrorMessage('Location permissions were not granted.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF4A90E2),
              Color(0xFF50E3C2),
            ],
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SpinKitPulse(
                color: Colors.white,
                size: 80.0,
              ),
              SizedBox(height: 20),
              Text(
                'Fetching weather data...',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}