import 'package:flutter/material.dart';

// ==========================================
// PRODUCT DETAIL SCREEN
// ==========================================
class ProductDetailScreen extends StatelessWidget {
  final dynamic item;
  const ProductDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Safely extract values
    final title = item['title']?.toString() ?? 'No Title';
    final price = '₹${item['price']?.toString() ?? '0'}';
    final description = item['description']?.toString() ?? 'No description available for this item.';
    final imageUrl = item['imageUrl']?.toString();
    final sellerName = item['seller']?['name']?.toString() ?? 'Unknown Seller';

    return Scaffold(
      appBar: AppBar(actions: [IconButton(icon: const Icon(Icons.share), onPressed: () {})]),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                image: imageUrl != null && imageUrl.isNotEmpty
                    ? DecorationImage(
                        image: NetworkImage(imageUrl),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: imageUrl != null && imageUrl.isNotEmpty
                  ? null
                  : const Icon(Icons.image, size: 100, color: Colors.grey),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(price, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal)),
                  const SizedBox(height: 8),
                  Text(title, style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.person_outline, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('Seller: $sellerName', style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const Divider(height: 32),
                  const Text('Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(description, style: const TextStyle(color: Colors.grey, height: 1.5)),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.orange[50], borderRadius: BorderRadius.circular(8)),
                    child: const Row(
                      children: [
                        Icon(Icons.security, color: Colors.orange),
                        SizedBox(width: 12),
                        Expanded(child: Text('Safety Tip: Always meet your classmates in public campus areas.')),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                onPressed: () {}, 
                child: const Text('Chat with Seller'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
