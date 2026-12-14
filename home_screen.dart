
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> furniture = const [
    {
      'name': 'Modern Sofa',
      'price': '\$450',
      'image': 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=500'
    },
    {
      'name': 'Wooden Chair',
      'price': '\$120',
      'image': 'https://images.unsplash.com/photo-1503602642458-232111445657?w=500'
    },
    {
      'name': 'Modern Table',
      'price': '\$250',
      'image': 'https://images.unsplash.com/photo-1499933374294-4584851497cc?w=500'
    },
    {
      'name': 'Comfortable Bed',
      'price': '\$600',
      'image': 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=500'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Furniture'),
        leading: const Icon(Icons.chair),
        actions: const [
          Icon(Icons.favorite_border),
          SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find Your Perfect Furniture',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Recommended furniture for your home'),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: furniture.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final item = furniture[index];

                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.network(
                            item['image']!,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stack) =>
                                const Icon(Icons.chair, size: 60),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name']!,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(item['price']!),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
