import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: MarketplaceScreen()));

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop All'),
        actions: [
          IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. HORIZONTAL LISTVIEW (Categories) ---
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) => Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[50],
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.deepPurple),
                  ),
                  child: Center(child: Text('Category ${index + 1}')),
                ),
              ),
            ),

            // --- 2. VERTICAL GRIDVIEW (Products) ---
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'All Products',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shrinkWrap: true, // Crucial: lets GridView take only needed space
              physics:
                  const NeverScrollableScrollPhysics(), // Let SingleChildScrollView handle scrolling
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.75,
              ),
              itemCount: 6,
              itemBuilder: (context, index) => _buildProductItem(index),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductItem(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Icon(Icons.image, color: Colors.grey)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Product Item #$index',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const Text('\$29.99', style: TextStyle(color: Colors.deepPurple)),
      ],
    );
  }
}
