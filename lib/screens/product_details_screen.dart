import 'package:flutter/material.dart';
import 'package:oneshop/screens/cart_screen.dart';
import 'package:oneshop/widgets/cart_badge.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;

    final cart = Provider.of<CartProvider>(context);

    final imageWidget = Container(
      height: 700,
      width: double.infinity,
      color: Colors.white,
      child: Image.network(
        product.imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );

    final detailsWidget = Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            '₹${product.price.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.teal,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            product.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.teal)),
              onPressed: () {
                cart.addItem(
                  product.id,
                  product.title,
                  product.price,
                  product.imageUrl,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Added to cart'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: const Text(
                'Add to Cart',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        centerTitle: true,
        actions: [
          CartBadge(count: cart.itemCount, onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()))),
        ],
      ),
      body: isLandscape
          ? Row(
              children: [
                Expanded(child: imageWidget),
                Expanded(
                  child: SingleChildScrollView(
                    child: detailsWidget,
                  ),
                ),
              ],
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 300,
                    child: imageWidget,
                  ),
                  detailsWidget,
                ],
              ),
            ),
    );
  }
}
