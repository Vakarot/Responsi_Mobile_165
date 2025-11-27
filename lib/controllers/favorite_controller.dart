import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../services/favorite_service.dart';

class FavoriteController extends ChangeNotifier {
  final FavoriteService _favoriteService = FavoriteService();

  List<Restaurant> _favorites = [];
  bool _isLoading = false;

  List<Restaurant> get favorites => _favorites;
  bool get isLoading => _isLoading;

  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    _favorites = await _favoriteService.getFavorites();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addFavorite(Restaurant restaurant) async {
    await _favoriteService.addFavorite(restaurant);
    await loadFavorites();
  }

  Future<void> removeFavorite(String id) async {
    await _favoriteService.removeFavorite(id);
    await loadFavorites();
  }

  Future<bool> isFavorite(String id) async {
    return await _favoriteService.isFavorite(id);
  }

  Future<void> toggleFavorite(Restaurant restaurant) async {
    final isFav = await isFavorite(restaurant.id);

    if (isFav) {
      await removeFavorite(restaurant.id);
    } else {
      await addFavorite(restaurant);
    }
  }
}
