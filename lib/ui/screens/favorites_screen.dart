// lib/ui/screens/favorites_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/services/favorites_manager.dart';
import 'package:weather_app/services/weather_provider.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<String> _favoriteCities = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await FavoritesManager.getFavorites();
    setState(() {
      _favoriteCities = favorites;
      _isLoading = false;
    });
  }

  Future<void> _removeFavorite(String cityName) async {
    await FavoritesManager.removeFavorite(cityName);
    _loadFavorites(); // Reload the list after removal
  }

  void _onCityTapped(BuildContext context, String cityName) {
    final weatherProvider = Provider.of<WeatherProvider>(context, listen: false);
    weatherProvider.fetchWeatherByCityName(cityName);
    Navigator.pop(context); // Go back to the home screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Cities'),
        backgroundColor: Colors.transparent,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favoriteCities.isEmpty
          ? const Center(
        child: Text(
          'No favorite cities added yet!',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: _favoriteCities.length,
        itemBuilder: (context, index) {
          final cityName = _favoriteCities[index];
          return Dismissible(
            key: Key(cityName),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.redAccent,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (direction) {
              _removeFavorite(cityName);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$cityName removed from favorites'),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              color: Colors.white.withOpacity(0.1),
              child: ListTile(
                title: Text(cityName, style: const TextStyle(fontWeight: FontWeight.bold)),
                trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white70),
                onTap: () => _onCityTapped(context, cityName),
              ),
            ),
          );
        },
      ),
    );
  }
}