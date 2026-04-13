// lib/providers/cart_provider.dart
import 'package:flutter/foundation.dart';
import '../models/shoe_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final List<String> _wishlist = [];

  List<CartItem> get items => _items;
  List<String> get wishlistIds => _wishlist;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount =>
      _items.fold(0.0, (sum, item) => sum + (item.shoe.price * item.quantity));

  bool isInWishlist(String shoeId) => _wishlist.contains(shoeId);

  void toggleWishlist(String shoeId) {
    if (_wishlist.contains(shoeId)) {
      _wishlist.remove(shoeId);
    } else {
      _wishlist.add(shoeId);
    }
    notifyListeners();
  }

  void addToCart(Shoe shoe, String size, String color) {
    final existingIndex = _items.indexWhere(
      (item) =>
          item.shoe.id == shoe.id &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(
        CartItem(shoe: shoe, selectedSize: size, selectedColor: color),
      );
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void updateQuantity(int index, int quantity) {
    if (quantity <= 0) {
      removeFromCart(index);
    } else {
      _items[index].quantity = quantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
