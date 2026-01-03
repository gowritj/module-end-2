import 'package:flutter/material.dart';
import 'package:module/shop_provider.dart';
import 'package:provider/provider.dart';


class WishlistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        title: const Text("Wishlist"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: shop.wishlist.isEmpty
          ? const Center(child: Text("No items in wishlist"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: shop.wishlist.length,
              itemBuilder: (_, i) {
                final item = shop.wishlist[i];
                return _wishlistItem(context, shop, item);
              },
            ),
    );
  }

  Widget _wishlistItem(BuildContext context, ShopProvider shop, item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Image.asset(item.image, height: 60),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text("\$${item.price}",
                    style: const TextStyle(color: Colors.orange)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.green),
            onPressed: () => shop.addToCart(item),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => shop.removeFromWishlist(item),
          ),
        ],
      ),
    );
  }
}
