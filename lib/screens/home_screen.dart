import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/cart_badge.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<Product> sampleProducts = [
    Product(
      id: 'p1',
      title: 'Wireless Headphones',
      description: 'Noise-cancelling wireless headphones with deep bass.',
      price: 3999,
      imageUrl: 'https://images.unsplash.com/photo-1579065560489-989b0cc394ce?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fGhlYWRzZXR8ZW58MHx8MHx8fDA%3D',
      rating: 4.5,
    ),
    Product(
      id: 'p2',
      title: 'Men Casual Shirt',
      description: 'Comfortable cotton casual shirt for daily wear.',
      price: 1299,
      imageUrl: 'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8U2hpcnR8ZW58MHx8MHx8fDA%3D',
      rating: 4.4,
    ),
    Product(
      id: 'p3',
      title: 'Organic Honey',
      description: 'Pure organic honey sourced from natural farms.',
      price: 599,
      imageUrl: 'https://images.unsplash.com/photo-1629240830845-e4a550a6bbde?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NDB8fEhvbmV5fGVufDB8fDB8fHww',
      rating: 4.2,
    ),
    Product(
      id: 'p4',
      title: 'Power Bank 20000mAh',
      description: 'High-capacity power bank with fast charging.',
      price: 1999,
      imageUrl: 'https://images.unsplash.com/photo-1706275399494-fb26bbc5da63?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8UG93ZXIlMjBCYW5rfGVufDB8fDB8fHww',
      rating: 4.5,
    ),
    Product(
      id: 'p5',
      title: 'Women Handbag',
      description: 'Stylish handbag with spacious compartments.',
      price: 1799,
      imageUrl: 'https://plus.unsplash.com/premium_photo-1664392147011-2a720f214e01?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8V29tZW4lMjBIYW5kYmFnfGVufDB8fDB8fHww',
      rating: 4.6,
    ),
    Product(
      id: 'p6',
      title: 'USB-C Fast Charger',
      description: 'Fast charging USB-C adapter with safety protection.',
      price: 799,
      imageUrl: 'https://images.unsplash.com/photo-1583863788434-e58a36330cf0?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8Q2hhcmdlcnxlbnwwfHwwfHx8MA%3D%3D',
      rating: 4.3,
    ),
    Product(
      id: 'p7',
      title: 'Kitchen Storage Set',
      description: 'Airtight kitchen containers for food storage.',
      price: 1499,
      imageUrl: 'https://images.unsplash.com/photo-1740402065396-aa6f2bcd4b7d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MzB8fEtpdGNoZW4lMjBTdG9yYWdlJTIwU2V0fGVufDB8fDB8fHww',
      rating: 4.4,
    ),
    Product(
      id: 'p8',
      title: 'Running Shoes',
      description: 'Lightweight running shoes with cushioned sole.',
      price: 2499,
      imageUrl: 'https://images.unsplash.com/photo-1709258228137-19a8c193be39?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fHJ1bm5pbmclMjBzaG9lc3xlbnwwfHwwfHx8MA%3D%3D',
      rating: 4.6,
    ),
    Product(
      id: 'p9',
      title: 'Bluetooth Speaker',
      description: 'Portable Bluetooth speaker with powerful sound.',
      price: 2999,
      imageUrl: 'https://images.unsplash.com/photo-1589003077984-894e133dabab?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8Qmx1ZXRvb3RoJTIwU3BlYWtlcnxlbnwwfHwwfHx8MA%3D%3D',
      rating: 4.5,
    ),
    Product(
      id: 'p10',
      title: 'Smart LED Bulb',
      description: 'WiFi-enabled smart bulb with voice control.',
      price: 999,
      imageUrl: 'https://images.unsplash.com/photo-1597837375884-66855c7a65ce?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mjd8fFNtYXJ0JTIwTEVEJTIwQnVsYnxlbnwwfHwwfHx8MA%3D%3D',
      rating: 4.7,
    ),
    Product(
      id: 'p11',
      title: 'Men Wrist Watch',
      description: 'Classic analog wrist watch with leather strap.',
      price: 2999,
      imageUrl: 'https://images.unsplash.com/photo-1639006570490-79c0c53f1080?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fHdhdGNofGVufDB8fDB8fHww',
      rating: 4.6,
    ),
    Product(
      id: 'p12',
      title: 'Laptop Backpack',
      description: 'Water-resistant backpack with laptop compartment.',
      price: 1899,
      imageUrl: 'https://images.unsplash.com/photo-1667411424771-cadd97150827?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8TGFwdG9wJTIwQmFja3BhY2t8ZW58MHx8MHx8fDA%3D',
      rating: 4.7,
    ),
  ];

  int _columnsForWidth(double w) {
    if (w < 600) return 2;
    if (w < 900) return 3;
    return 4;
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final size = MediaQuery.of(context).size;
    final columns = _columnsForWidth(size.width);

    return Scaffold(
      appBar: AppBar(
        title: const Text('OneShop'),
        centerTitle: true,
        actions: [
          CartBadge(count: cart.itemCount, onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()))),
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 0.60,
          ),
          itemCount: sampleProducts.length,
          itemBuilder: (ctx, i) => ProductCard(product: sampleProducts[i]),
        ),
      ),
    );
  }
}
