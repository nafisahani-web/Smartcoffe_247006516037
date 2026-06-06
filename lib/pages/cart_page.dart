import 'package:flutter/material.dart';
import '../models/product.dart';
import 'payment_page.dart';

class CartPage extends StatefulWidget {
  final List<Product> cartItems;

  const CartPage({
    super.key,
    required this.cartItems,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    int totalPrice =
    widget.cartItems.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      backgroundColor: const Color(0xFFF5E6CA),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5C3D2E),
        foregroundColor: Colors.white,
        title: const Text("My Cart"),
      ),

      body: widget.cartItems.isEmpty
          ? const Center(
        child: Text(
          "Keranjang masih kosong ☕",
          style: TextStyle(fontSize: 18),
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    leading: Image.asset(
                      item.image,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),

                    title: Text(item.name),

                    subtitle: Text(
                      "Rp${item.price}",
                    ),

                    trailing: TextButton(
                      onPressed: () {
                        setState(() {
                          widget.cartItems.removeAt(index);
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "${item.name} dihapus dari keranjang",
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },

                      child: const Text(
                        "Delete",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                Text(
                  "Total: Rp$totalPrice",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xFF4A6FA5),
                      foregroundColor: Colors.white,
                    ),

                    onPressed: () {
                      int totalPrice = widget.cartItems.fold(
                        0,
                            (sum, item) => sum + item.price,
                      );

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentPage(
                            totalPrice: totalPrice,
                            cartItems: widget.cartItems,
                          ),
                        ),
                      );
                    },

                    child: const Text(
                      "Checkout",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}