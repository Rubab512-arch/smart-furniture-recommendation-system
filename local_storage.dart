
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String favoritesKey = 'favorite_furniture';

  static Future<void> saveFavorites(
      List<Map<String, dynamic>> favorites) async {
    final prefs = await SharedPreferences.getInstance();

    final data = jsonEncode(favorites);

    await prefs.setString(favoritesKey, data);
  }

  static Future<List<Map<String, dynamic>>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(favoritesKey);

    if (data == null) {
      return [];
    }

    final List decoded = jsonDecode(data);

    return decoded
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  static Future<void> clearFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(favoritesKey);
  }
}
