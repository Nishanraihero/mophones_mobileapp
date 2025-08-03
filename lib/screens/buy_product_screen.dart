import 'package:flutter/material.dart';

class BuyProductScreen extends StatelessWidget {
  final List<Map<String, dynamic>> dummyProducts = [
    {
      'model': 'iPhone 13',
      'price': 'Rs. 95,000',
      'description': 'Excellent condition, 128GB, Midnight color'
    },
    {
      'model': 'iPhone 12 Pro',
      'price': 'Rs. 85,000',
      'description': 'Lightly used, 256GB, Pacific Blue'
    },
    {
      'model': 'iPhone 11',
      'price': 'Rs. 55,000',
      'description': 'Good condition, 64GB, White'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buy iPhones'),
      ),
      body: ListView.builder(
        itemCount: dummyProducts.length,
        itemBuilder: (context, index) {
          final product = dummyProducts[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(product['model'],
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 4),
                  Text(product['price'],
                      style: TextStyle(color: Colors.pinkAccent)),
                  SizedBox(height: 4),
                  Text(product['description']),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
