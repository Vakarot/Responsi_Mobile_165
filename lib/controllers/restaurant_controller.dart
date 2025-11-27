import 'package:flutter/material.dart';
import '../models/restaurant.dart';
import '../models/restaurant_detail.dart';
import '../services/api_service.dart';

class RestaurantController extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Restaurant> _restaurants = [];
  List<Restaurant> _filteredRestaurants = [];
  RestaurantDetail? _restaurantDetail;
  List<String> _categories = [];
  String _selectedCategory = '';
  bool _isLoading = false;
  String? _error;

  List<Restaurant> get restaurants => _filteredRestaurants;
  RestaurantDetail? get restaurantDetail => _restaurantDetail;
  List<String> get categories => _categories;
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchRestaurants() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _restaurants = await _apiService.getRestaurants();
      _filteredRestaurants = _restaurants;
      _categories = await _apiService.getCategories();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchRestaurantDetail(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _restaurantDetail = await _apiService.getRestaurantDetail(id);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> filterByCategory(String category) async {
    _selectedCategory = category;

    if (category.isEmpty) {
      _filteredRestaurants = _restaurants;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final searchResults = await _apiService.searchRestaurants(category);
      _filteredRestaurants = searchResults;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearFilter() {
    _selectedCategory = '';
    _filteredRestaurants = _restaurants;
    notifyListeners();
  }
}
