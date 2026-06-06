import 'package:flutter/material.dart';
import '../models/product.dart';

class CustomProductPage extends StatefulWidget {
  const CustomProductPage({super.key});

  @override
  State<CustomProductPage> createState() => _CustomProductPageState();
}

class _CustomProductPageState extends State<CustomProductPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController priceController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E6CA),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5C3D2E),
        foregroundColor: Colors.white,
        title: const Text("Custom Coffee"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: nameController,

                decoration: const InputDecoration(
                  labelText: "Coffee Name",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nama kopi wajib diisi";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Price",
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Harga wajib diisi";
                  }

                  if (int.tryParse(value) == null) {
                    return "Masukkan angka yang valid";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xFF4A6FA5),
                    foregroundColor: Colors.white,
                  ),

                  onPressed: () {
                    if (_formKey.currentState!.validate()) {

                      Product newProduct = Product(
                        name: nameController.text,
                        price: int.parse(
                          priceController.text,
                        ),
                        image:
                        "assets/images/latte.png",
                      );

                      Navigator.pop(
                        context,
                        newProduct,
                      );
                    }
                  },

                  child: const Text(
                    "Save Coffee",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}