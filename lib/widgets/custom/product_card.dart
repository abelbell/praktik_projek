import 'package:flutter/material.dart';
import '../../models/product_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: product.imageUrl != null ? Image.network(product.imageUrl!) : const Icon(Icons.image),
        title: Text(product.name),
        subtitle: Text('\$${product.price}'),
        onTap: () {
          // Navigate to the product detail screen
          Navigator.pushNamed(context, '/product-detail', arguments: product);
        },
      ),
    );
  }
}
