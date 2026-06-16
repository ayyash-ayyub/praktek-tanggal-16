import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'detail_product.dart';


class ListProduct extends StatefulWidget {
  const ListProduct({super.key});

  @override
  State<ListProduct> createState() => _ListProductState();
}

class _ListProductState extends State<ListProduct> {

  Future<List<dynamic>> getProduct() async {
    final response = await http.get(
      Uri.parse(
        'https://fakestoreapi.com/products',
      ),

    );

    if (response.statusCode ==200) {
      return jsonDecode(response.body);
    }

    throw Exception("gagal memuat data");


  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("List Product"),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: getProduct(),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
          ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );


          }

          final items = snapshot.data!;


          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {

              final produk = items[index];


              return ListTile(
                leading: Image.network(
                  produk['image'],
                  width: 50,
                ),

                title: Text(
                  produk['title'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                subtitle: Text(
                  "\$${produk['price']}",
                ),

                trailing: const Icon(
                  Icons.chevron_right,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DetailProduk(
                              produk: produk
                          ),
                      ),
                    );


                },
              );

            }
          );

        }
      ),
    );
  }
}
