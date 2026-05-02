import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  final Map product;

  ProductDetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("الاسم: ${product["name"]}"),
            Text("الوصف: ${product["description"]}"),
            Text("السعر: ${product["price"]} \$"),

            SizedBox(height: 20),

            ElevatedButton(
              child: Text("رجوع مع تأكيد"),
              onPressed: () {
                Navigator.pop(context, "تم الرجوع بنجاح ✅");
              },
            ),
          ],
        ),
      ),
    );
  }
}
