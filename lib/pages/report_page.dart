import 'package:flutter/material.dart';
import '../models/product.dart';

class ReportPage extends StatelessWidget {
  final List<Product> cartItems;

  const ReportPage({
    super.key,
    required this.cartItems,
  });

  @override
  Widget build(BuildContext context) {
    int total =
    cartItems.fold(0, (sum, item) => sum + item.price);

    double average =
    cartItems.isEmpty ? 0 : total / cartItems.length;

    Product maxItem = cartItems.reduce(
          (a, b) => a.price > b.price ? a : b,
    );

    Product minItem = cartItems.reduce(
          (a, b) => a.price < b.price ? a : b,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF5E6CA),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5C3D2E),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text("Shopping Report"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Coffee Shopping Analysis",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5C3D2E),
              ),
            ),

            const SizedBox(height: 25),

            buildCard(
              "Total Belanja",
              "Rp$total",
            ),

            buildCard(
              "Rata-rata Harga",
              "Rp${average.toStringAsFixed(0)}",
            ),

            buildCard(
              "Produk Termahal",
              maxItem.name,
            ),

            buildCard(
              "Produk Termurah",
              minItem.name,
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black12,
                  ),
                ],
              ),

              child: Text(
                "☕ Anda membeli ${cartItems.length} produk dengan total Rp$total.\n\nProduk termahal adalah ${maxItem.name}, sedangkan produk termurah adalah ${minItem.name}.",
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
      String title,
      String value,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4A6FA5),
            ),
          ),
        ],
      ),
    );
  }
}