import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal_model.dart';

class FavoriteService {
  static const String _key = 'favorite_meals';

  Future<List<FavoriteMeal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((e) => FavoriteMeal.fromJson(json.decode(e))).toList();
  }

  Future<bool> isFavorite(String id) async {
    final favs = await getFavorites();
    return favs.any((f) => f.id == id);
  }

  Future<void> add(FavoriteMeal meal) async {
    final favs = await getFavorites();
    if (favs.any((f) => f.id == meal.id)) return;
    favs.add(meal);
    await _save(favs);
  }

  Future<void> remove(String id) async {
    final favs = await getFavorites();
    favs.removeWhere((f) => f.id == id);
    await _save(favs);
  }

  Future<void> _save(List<FavoriteMeal> favs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      favs.map((f) => json.encode(f.toJson())).toList(),
    );
  }
}