import 'package:flutter/material.dart';
import '../models/product.dart';
import 'cart_page.dart';
import 'custom_product_page.dart';
import 'profile_page.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  bool isLoading = true;

  List<Product> cartItems = [];

  final List<Product> products = [
    Product(
      name: "Espresso",
      price: 18000,
      image: "assets/images/espresso.png",
    ),
    Product(
      name: "Latte",
      price: 28000,
      image: "assets/images/latte.png",
    ),
    Product(
      name: "Cappuccino",
      price: 25000,
      image: "assets/images/cappucino.png",
    ),
    Product(
      name: "Americano",
      price: 22000,
      image: "assets/images/americano.png",
    ),
  ];

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EFE5),

      appBar: AppBar(
        backgroundColor: const Color(0xFF5C3D2E),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "SmartCoffee",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfilePage(),
                ),
              );
            },
          ),

          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CartPage(
                      cartItems: cartItems,
                    ),
                  ),
                );
              },
              child: Center(
                child: Text(
                  "🛒 ${cartItems.length}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF4A6FA5),
        child: const Icon(Icons.add),

        onPressed: () async {
          final Product? newProduct = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CustomProductPage(),
            ),
          );

          if (newProduct != null) {
            setState(() {
              products.add(newProduct);
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "${newProduct.name} berhasil ditambahkan",
                ),
              ),
            );
          }
        },
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                width: double.infinity,
                height: 180,

                decoration: BoxDecoration(
                  color: const Color(0xFF5C3D2E),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Row(
                    children: [

                      const Expanded(
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [

                            Text(
                              "SPECIAL OFFER",
                              style: TextStyle(
                                color: Colors.white70,
                                letterSpacing: 2,
                              ),
                            ),

                            SizedBox(height: 10),

                            Text(
                              "Buy 2 Get 1\nFree Coffee",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Image.asset(
                        "assets/images/latte.png",
                        width: 110,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Popular Coffee",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5C3D2E),
                ),
              ),

              const SizedBox(height: 15),

              GridView.builder(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),

                itemCount: products.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  mainAxisExtent: 280,
                ),

                itemBuilder: (context, index) {
                  final product = products[index];

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: 0.08,
                          ),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(10),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          ClipRRect(
                            borderRadius:
                            BorderRadius.circular(15),

                            child: Image.asset(
                              product.image,
                              height: 110,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            product.name,
                            style: const TextStyle(
                              fontWeight:
                              FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            "Rp${product.price}",
                            style: const TextStyle(
                              color:
                              Color(0xFF5C3D2E),
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const Spacer(),

                          SizedBox(
                            width: double.infinity,

                            child: ElevatedButton(
                              style: ElevatedButton
                                  .styleFrom(
                                backgroundColor:
                                const Color(
                                    0xFF4A6FA5),
                                foregroundColor:
                                Colors.white,
                              ),

                              onPressed: () {
                                setState(() {
                                  cartItems.add(
                                      product);
                                });

                                ScaffoldMessenger.of(
                                    context)
                                    .showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "${product.name} ditambahkan ke keranjang",
                                    ),
                                  ),
                                );
                              },

                              child: const Text(
                                "Add",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}