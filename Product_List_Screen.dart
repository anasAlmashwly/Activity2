import 'package:aaa2/Product_Detail_Screen.dart';
import 'package:flutter/material.dart';
//import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      "name": "لابتوب",
      "description": "Lenvo ThinkPad, Core i7, RAM 16GB, SSD 512GB",
      "price": 1000
    },
    {
      "name": "جوال",
      "description": "Samsung Galaxy S21, 128GB, 8GB RAM, Camera 64MP",
      "price": 500
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("المنتجات")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];

          return ListTile(
            title: Text(product["name"]),
            subtitle: Text("${product["price"]} \$"),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProductDetailScreen(product: product),
                ),
              );

              if (result != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(result)),
                );
              }
            },
          );
        },
      ),
    );
  }
}