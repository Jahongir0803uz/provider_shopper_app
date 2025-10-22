import 'package:flutter/material.dart';
import '../../models/product_model.dart';

class FavoriteProvider extends ChangeNotifier {
  // 🔒 Ichki ro'yxat (private)
  final List<Product> _favorites = [];

  // 🔓 O'qish uchun getter
  List<Product> get favorites => _favorites;

  // ❤️ Shu mahsulot sevimlilarda bormi?
  bool isFavorite(Product product) {
    return _favorites.any((item) => item.id == product.id);
  }

  // 🔁 Sevimlilarga qo'shish / olib tashlash
  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _favorites.removeWhere((item) => item.id == product.id);
    } else {
      _favorites.add(product);
    }
    notifyListeners(); // UI yangilanishi uchun
  }

  // 🔢 Sevimlilar soni
  int get favoriteCount => _favorites.length;

  // 🗑️ Hammasini tozalash
  void clearAll() {
    _favorites.clear();
    notifyListeners();
  }
}
