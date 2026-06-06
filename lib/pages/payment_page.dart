import 'package:flutter/material.dart';
import '../models/product.dart';
import 'report_page.dart';

class PaymentPage extends StatelessWidget {
  final int totalPrice;
  final List<Product> cartItems;

  const PaymentPage({
    super.key,
    required this.totalPrice,
    required this.cartItems,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFE5),

      appBar: AppBar(
        title: const Text("Payment"),
        backgroundColor: const Color(0xFF5C3D2E),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Payment Method",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Card(
              child: ListTile(
                leading: Icon(Icons.account_balance),
                title: Text("Bank Transfer"),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.qr_code),
                title: Text("QRIS"),
              ),
            ),

            const Card(
              child: ListTile(
                leading: Icon(Icons.payments),
                title: Text("Cash"),
              ),
            ),

            const Spacer(),

            Text(
              "Total Payment: Rp$totalPrice",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4A6FA5),
                  foregroundColor: Colors.white,
                ),

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReportPage(
                        cartItems: cartItems,
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Pay Now",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}