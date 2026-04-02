import 'package:api_test_app/model/prodects/prodect_model.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;

  const ProductCard({required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(product.thumbnail, width: 60),
        title: Text(product.title),
        subtitle: Text("₹${product.price} ⭐${product.rating}"),
        onTap: onTap,
      ),
    );
  }
}