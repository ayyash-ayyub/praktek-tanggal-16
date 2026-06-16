import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';


class DetailProduk extends StatelessWidget {

  final Map produk;




  const DetailProduk({
    super.key,
    required this.produk,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(produk['title']),
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                produk['image'],
                height: 200,
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(
              produk['title'],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),


            Text(
              "Harga: \$${produk['price']}",
              style: const TextStyle(
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              produk['description'],
            ),
          ],
        ),
      ),
    );
  }
}
