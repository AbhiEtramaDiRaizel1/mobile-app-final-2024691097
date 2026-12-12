import 'package:shared_preferences/shared_preferences.dart';

class FavoritesStorage {

  // Get all saved favorite meal IDs
  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList('favorites') ?? [];
  }

  // Add a meal to favorites
  static Future<void> addFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();

    final favorites = prefs.getStringList('favorites') ?? [];

    if (!favorites.contains(mealId)) {
      favorites.add(mealId);
      await prefs.setStringList('favorites', favorites);
    }
  }

  // Remove a meal from favorites
  static Future<void> removeFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();

    final favorites = prefs.getStringList('favorites') ?? [];

    favorites.remove(mealId);

    await prefs.setStringList('favorites', favorites);
  }

  // Check whether a meal is already a favorite
  static Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();

    return favorites.contains(mealId);
  }
}