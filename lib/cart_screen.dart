import 'package:flutter/material.dart';
import 'package:module/shop_provider.dart';
import 'package:provider/provider.dart';


class CartScreen extends StatefulWidget {
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double discount = 0;

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();

    final total = shop.totalPrice;
    final discountedTotal = total - (total * discount / 100);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        title: const Text("Cart"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: shop.cart.isEmpty
                ? const Center(child: Text("Cart is empty"))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: shop.cart.length,
                    itemBuilder: (_, i) {
                      final item = shop.cart[i];
                      return _cartItem(shop, item);
                    },
                  ),
          ),

          /// DISCOUNT + TOTAL
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Discount %",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      discount = double.tryParse(value) ?? 0;
                    });
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Total",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(
                      "\$${discountedTotal.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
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
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => const AlertDialog(
                          title: Text("Order Placed"),
                          content: Text("Your order has been successfully placed!"),
                        ),
                      );
                    },
                    child: const Text("Confirm Order"),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _cartItem(ShopProvider shop, item) {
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
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => shop.removeFromCart(item),
          ),
        ],
      ),
    );
  }
}
