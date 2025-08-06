// lib/services/favorites_manager.dart

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesManager {
  static const _favoritesKey = 'favorite_cities';

  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_favoritesKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.cast<String>();
    }
    return [];
  }

  static Future<void> addFavorite(String cityName) async {
    final favorites = await getFavorites();
    if (!favorites.contains(cityName)) {
      favorites.add(cityName);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_favoritesKey, json.encode(favorites));
    }
  }

  static Future<void> removeFavorite(String cityName) async {
    final favorites = await getFavorites();
    favorites.remove(cityName);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_favoritesKey, json.encode(favorites));
  }
}