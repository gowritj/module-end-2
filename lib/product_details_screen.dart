import 'package:flutter/material.dart';
import 'package:module/product_card.dart';
import 'package:module/shop_provider.dart';
import 'package:provider/provider.dart';


class ProductDetailsScreen extends StatelessWidget {
  final Product product;
  const ProductDetailsScreen(this.product, {super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.read<ShopProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: Icon(
              product.isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () => shop.toggleFavorite(product),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(product.image, height: 180),
            const SizedBox(height: 20),
            Text(product.name,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("\$${product.price}",
                style: const TextStyle(
                    fontSize: 20,
                    color: Colors.orange,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text(
              "Experience ultimate comfort and style with premium materials.",
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () => shop.addToCart(product),
                child: const Text("Add to Cart"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
