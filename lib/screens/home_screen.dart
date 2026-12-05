import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_api_service.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();

    _productsFuture = ProductApiService.getAllProducts();
  }

  void _retryLoading() {
    setState(() {
      _productsFuture = ProductApiService.getAllProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home'), centerTitle: false),

      body: FutureBuilder<List<Product>>(
        future: _productsFuture,

        builder: (context, snapshot) {
          // Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error State
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wifi_off, size: 55, color: Colors.grey),

                    const SizedBox(height: 16),

                    const Text(
                      'Something went wrong!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Please check your internet connection and try again.',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: _retryLoading,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          // Success State
          final products = snapshot.data ?? [];

          if (products.isEmpty) {
            return const Center(child: Text('No products available.'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),

            itemCount: products.length,

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 270,
            ),

            itemBuilder: (context, index) {
              final product = products[index];

              return ProductCard(
                product: product,

                onTap: () {
                  Navigator.pushNamed(context, '/details', arguments: product);
                },
              );
            },
          );
        },
      ),
    );
  }
}
