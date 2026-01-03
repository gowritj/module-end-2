import 'package:flutter/material.dart';
import 'package:module/product_card.dart';


class ShopProvider extends ChangeNotifier {
  List<Product> products = [
    Product(id: '1', name: 'Nike Shoes', price: 250, image: 'assets/shoes.png'),
    Product(id: '2', name: 'iPhone', price: 1200, image: 'assets/phone.png'),
  ];

  List<Product> wishlist = [];
  List<Product> cart = [];

  void toggleFavorite(Product product) {
    product.isFavorite = !product.isFavorite;

    if (product.isFavorite) {
      wishlist.add(product);
    } else {
      wishlist.remove(product);
    }
    notifyListeners();
  }

  void removeFromWishlist(Product product) {
    product.isFavorite = false;
    wishlist.remove(product);
    notifyListeners();
  }

  void addToCart(Product product) {
    cart.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    cart.remove(product);
    notifyListeners();
  }

  double get totalPrice {
    return cart.fold(0, (sum, item) => sum + item.price);
  }
}
