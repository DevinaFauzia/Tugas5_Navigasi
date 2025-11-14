import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(
        name: 'MacBook',
        description: 'MacBook Air M1 13-inch Space Grey 256GB dengan performa cepat dan efisiensi daya.',
        imagePath: 'assets/img/macbook.jpg',
      ),

      Product(
        name: 'Apple Watch',
        description: 'Apple Watch Series 9 dengan Sport Band, fitur kesehatan lengkap dan performa lebih cepat.',
        imagePath: 'assets/img/applewatch9.jpeg',
      ),

      Product(
        name: 'AirPods Max',
        description: 'AirPods Max dengan kualitas suara premium, noise cancellation, dan kenyamanan maksimal.',
        imagePath: 'assets/img/headphone.png',
      ),

      Product(
        name: 'iPhone',
        description: 'iPhone 15 dengan chip A16 Bionic, kamera lebih baik, dan desain modern.',
        imagePath: 'assets/img/ip15.jpg',
      ),

    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            leading: Image.asset(
              product.imagePath,
              width: 45,
              height: 45,
              fit: BoxFit.cover,
            ),
            title: Text(product.name),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
