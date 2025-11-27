import 'package:hive/hive.dart';
import '../models/restaurant.dart';

class FavoriteService {
  static const String _boxName = 'favorites';

  Future<Box<Restaurant>> _getBox() async {
    return await Hive.openBox<Restaurant>(_boxName);
  }

  Future<void> addFavorite(Restaurant restaurant) async {
    final box = await _getBox();
    await box.put(restaurant.id, restaurant);
  }

  Future<void> removeFavorite(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  Future<bool> isFavorite(String id) async {
    final box = await _getBox();
    return box.containsKey(id);
  }

  Future<List<Restaurant>> getFavorites() async {
    final box = await _getBox();
    return box.values.toList();
  }

  Future<void> clearFavorites() async {
    final box = await _getBox();
    await box.clear();
  }
}
